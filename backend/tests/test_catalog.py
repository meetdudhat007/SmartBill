from fastapi.testclient import TestClient

from app.core.config import Settings


def _setup_owner_with_business(
    client: TestClient,
    *,
    email: str = "owner@example.com",
    business_name: str = "Patel Electronics",
) -> dict[str, str]:
    reg = client.post(
        "/api/v1/auth/register",
        json={
            "email": email,
            "password": "StrongPass#2026",
            "full_name": "Ramesh Patel",
        },
    )
    assert reg.status_code == 201
    headers = {"Authorization": f"Bearer {reg.json()['access_token']}"}
    biz = client.put(
        "/api/v1/business/profile",
        headers=headers,
        json={
            "business_name": business_name,
            "owner_name": "Ramesh Patel",
            "phone": "+919876543210",
            "email": email,
            "address": "12 MG Road, Ahmedabad",
        },
    )
    assert biz.status_code == 200
    return headers


def test_catalog_product_and_service_crud_search_filter_sort_and_status(
    client: TestClient,
) -> None:
    headers = _setup_owner_with_business(client)

    # Create Product with decimal price string (no float!)
    p_res = client.post(
        "/api/v1/catalog",
        headers=headers,
        json={
            "item_type": "product",
            "name": "LED Monitor 24-inch",
            "description": "Full HD IPS display",
            "sku": "mon-24-ips",
            "category": "Displays",
            "unit": "piece",
            "selling_price": "12499.50",
            "hsn_code": "85285200",
        },
    )
    assert p_res.status_code == 201
    product = p_res.json()
    assert product["sku"] == "MON-24-IPS"
    assert product["selling_price"] == "12499.50"
    assert product["is_active"] is True

    # Create Service
    s_res = client.post(
        "/api/v1/catalog",
        headers=headers,
        json={
            "item_type": "service",
            "name": "On-site Installation",
            "sku": "srv-install",
            "category": "Services",
            "unit": "hour",
            "selling_price": "499.00",
            "sac_code": "998719",
        },
    )
    assert s_res.status_code == 201
    service = s_res.json()
    assert service["selling_price"] == "499.00"

    # Duplicate SKU within same business rejected (case-insensitive)
    dup_sku = client.post(
        "/api/v1/catalog",
        headers=headers,
        json={
            "item_type": "product",
            "name": "Another Monitor",
            "sku": "MON-24-IPS",
            "unit": "piece",
            "selling_price": "9999.00",
        },
    )
    assert dup_sku.status_code == 409
    assert dup_sku.json()["error"]["code"] == "DUPLICATE_CATALOG_SKU"

    # Update item preserving UUID
    upd_res = client.put(
        f"/api/v1/catalog/{service['id']}",
        headers=headers,
        json={
            "item_type": "service",
            "name": "On-site Installation & Setup",
            "sku": "SRV-INSTALL",
            "category": "Services",
            "unit": "hour",
            "selling_price": "599.25",
            "sac_code": "998719",
        },
    )
    assert upd_res.status_code == 200
    assert upd_res.json()["id"] == service["id"]
    assert upd_res.json()["selling_price"] == "599.25"

    # Search by SKU & name
    assert client.get("/api/v1/catalog?search=MON-24", headers=headers).json()["total"] == 1
    assert client.get("/api/v1/catalog?search=Installation", headers=headers).json()["total"] == 1

    # Filter by item_type and category
    cat_list = client.get(
        "/api/v1/catalog?item_type=product&category=Displays",
        headers=headers,
    ).json()
    assert cat_list["total"] == 1
    assert set(cat_list["categories"]) == {"Displays", "Services"}

    # Sort by price desc
    sorted_desc = client.get(
        "/api/v1/catalog?sort_by=price&sort_order=desc",
        headers=headers,
    ).json()
    assert sorted_desc["items"][0]["id"] == product["id"]

    # Pagination
    page1 = client.get("/api/v1/catalog?page=1&page_size=1", headers=headers).json()
    assert page1["total"] == 2
    assert page1["total_pages"] == 2

    # Soft deactivate & reactivate
    deact = client.patch(
        f"/api/v1/catalog/{product['id']}/status",
        headers=headers,
        json={"is_active": False},
    )
    assert deact.status_code == 200
    assert deact.json()["is_active"] is False
    assert client.get("/api/v1/catalog?is_active=true", headers=headers).json()["total"] == 1


def test_catalog_price_and_code_validations(client: TestClient) -> None:
    headers = _setup_owner_with_business(client)

    # Negative price rejected
    assert (
        client.post(
            "/api/v1/catalog",
            headers=headers,
            json={"name": "Bad Price", "unit": "piece", "selling_price": "-10.00"},
        ).status_code
        == 422
    )
    # >2 decimal places rejected
    assert (
        client.post(
            "/api/v1/catalog",
            headers=headers,
            json={"name": "Bad Precision", "unit": "piece", "selling_price": "10.123"},
        ).status_code
        == 422
    )
    # Invalid HSN / SAC rejected
    assert (
        client.post(
            "/api/v1/catalog",
            headers=headers,
            json={"name": "Bad HSN", "unit": "piece", "selling_price": "10.00", "hsn_code": "12"},
        ).status_code
        == 422
    )
    assert (
        client.post(
            "/api/v1/catalog",
            headers=headers,
            json={
                "item_type": "service",
                "name": "Bad SAC",
                "unit": "service",
                "selling_price": "10.00",
                "sac_code": "AB12",
            },
        ).status_code
        == 422
    )


def test_catalog_cross_business_isolation(
    client: TestClient,
    test_settings: Settings,
) -> None:
    original_max = test_settings.max_owner_accounts
    try:
        test_settings.max_owner_accounts = 2
        headers_a = _setup_owner_with_business(client, email="owner_a@example.com", business_name="Biz A")
        headers_b = _setup_owner_with_business(client, email="owner_b@example.com", business_name="Biz B")

        created = client.post(
            "/api/v1/catalog",
            headers=headers_a,
            json={
                "name": "Secret Item A",
                "sku": "SHARED-SKU-01",
                "unit": "piece",
                "selling_price": "150.00",
            },
        )
        assert created.status_code == 201
        item_id = created.json()["id"]

        assert client.get("/api/v1/catalog", headers=headers_b).json()["total"] == 0
        assert client.get(f"/api/v1/catalog/{item_id}", headers=headers_b).status_code == 404
        assert (
            client.put(
                f"/api/v1/catalog/{item_id}",
                headers=headers_b,
                json={"name": "Hacked", "unit": "piece", "selling_price": "1.00"},
            ).status_code
            == 404
        )
        assert (
            client.patch(
                f"/api/v1/catalog/{item_id}/status",
                headers=headers_b,
                json={"is_active": False},
            ).status_code
            == 404
        )

        # Business B CAN reuse the same SKU in its own catalog
        b_item = client.post(
            "/api/v1/catalog",
            headers=headers_b,
            json={
                "name": "Biz B Item",
                "sku": "SHARED-SKU-01",
                "unit": "piece",
                "selling_price": "200.00",
            },
        )
        assert b_item.status_code == 201
    finally:
        test_settings.max_owner_accounts = original_max
