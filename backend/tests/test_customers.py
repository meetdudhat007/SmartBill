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


def test_customer_crud_search_filter_pagination_and_deactivation(client: TestClient) -> None:
    headers = _setup_owner_with_business(client)

    # Create Business customer with GSTIN
    c1_res = client.post(
        "/api/v1/customers",
        headers=headers,
        json={
            "customer_type": "business",
            "name": "Apex Traders",
            "company_name": "Apex Trading Co.",
            "phone": "+919876500001",
            "email": "accounts@example.com",
            "gstin": "24aabca1234a1z5",
            "billing_address": "Plot 9, GIDC",
            "city": "Ahmedabad",
            "state": "Gujarat",
            "pin_code": "380015",
        },
    )
    assert c1_res.status_code == 201
    c1 = c1_res.json()
    assert c1["gstin"] == "24AABCA1234A1Z5"
    assert c1["is_active"] is True

    # Create Individual customer sharing the SAME phone number (must be allowed!)
    c2_res = client.post(
        "/api/v1/customers",
        headers=headers,
        json={
            "customer_type": "individual",
            "name": "Kiran Shah",
            "phone": "+919876500001",
            "city": "Surat",
        },
    )
    assert c2_res.status_code == 201
    c2 = c2_res.json()

    # Duplicate GSTIN within the same business is rejected
    dup_gstin = client.post(
        "/api/v1/customers",
        headers=headers,
        json={
            "customer_type": "business",
            "name": "Duplicate GSTIN Customer",
            "gstin": "24AABCA1234A1Z5",
        },
    )
    assert dup_gstin.status_code == 409
    assert dup_gstin.json()["error"]["code"] == "DUPLICATE_CUSTOMER_GSTIN"

    # Update customer preserves UUID
    upd_res = client.put(
        f"/api/v1/customers/{c2['id']}",
        headers=headers,
        json={
            "customer_type": "individual",
            "name": "Kiran M. Shah",
            "phone": "+919876500001",
            "city": "Vadodara",
            "notes": "Preferred cash customer",
        },
    )
    assert upd_res.status_code == 200
    assert upd_res.json()["id"] == c2["id"]
    assert upd_res.json()["name"] == "Kiran M. Shah"

    # Search by GSTIN & name
    assert client.get("/api/v1/customers?search=24AABCA1234A1Z5", headers=headers).json()["total"] == 1
    assert client.get("/api/v1/customers?search=Kiran", headers=headers).json()["total"] == 1

    # Filter by customer_type
    biz_only = client.get("/api/v1/customers?customer_type=business", headers=headers).json()
    assert biz_only["total"] == 1
    assert biz_only["items"][0]["id"] == c1["id"]

    # Pagination
    page1 = client.get("/api/v1/customers?page=1&page_size=1", headers=headers).json()
    assert page1["total"] == 2
    assert page1["total_pages"] == 2
    assert len(page1["items"]) == 1

    # Soft deactivate & reactivate
    deact = client.patch(
        f"/api/v1/customers/{c1['id']}/status",
        headers=headers,
        json={"is_active": False},
    )
    assert deact.status_code == 200
    assert deact.json()["is_active"] is False

    active_only = client.get("/api/v1/customers?is_active=true", headers=headers).json()
    assert active_only["total"] == 1

    react = client.patch(
        f"/api/v1/customers/{c1['id']}/status",
        headers=headers,
        json={"is_active": True},
    )
    assert react.status_code == 200
    assert react.json()["is_active"] is True


def test_customer_validation_rejects_invalid_inputs(client: TestClient) -> None:
    headers = _setup_owner_with_business(client)

    assert client.post("/api/v1/customers", headers=headers, json={"name": " "}).status_code == 422
    assert (
        client.post(
            "/api/v1/customers",
            headers=headers,
            json={"name": "Valid Name", "email": "not-an-email"},
        ).status_code
        == 422
    )
    assert (
        client.post(
            "/api/v1/customers",
            headers=headers,
            json={"name": "Valid Name", "gstin": "BADGSTIN"},
        ).status_code
        == 422
    )
    assert (
        client.post(
            "/api/v1/customers",
            headers=headers,
            json={"name": "Valid Name", "pin_code": "012345", "country": "India"},
        ).status_code
        == 422
    )


def test_customer_cross_business_isolation(
    client: TestClient,
    test_settings: Settings,
) -> None:
    original_max = test_settings.max_owner_accounts
    try:
        test_settings.max_owner_accounts = 2
        headers_a = _setup_owner_with_business(client, email="owner_a@example.com", business_name="Biz A")
        headers_b = _setup_owner_with_business(client, email="owner_b@example.com", business_name="Biz B")

        created = client.post(
            "/api/v1/customers",
            headers=headers_a,
            json={"name": "Secret Customer A", "gstin": "24AABCA1234A1Z5"},
        )
        assert created.status_code == 201
        cid = created.json()["id"]

        # Business B cannot list, read, edit, or deactivate Business A's customer
        assert client.get("/api/v1/customers", headers=headers_b).json()["total"] == 0
        assert client.get(f"/api/v1/customers/{cid}", headers=headers_b).status_code == 404
        assert (
            client.put(f"/api/v1/customers/{cid}", headers=headers_b, json={"name": "Hacked"}).status_code
            == 404
        )
        assert (
            client.patch(
                f"/api/v1/customers/{cid}/status",
                headers=headers_b,
                json={"is_active": False},
            ).status_code
            == 404
        )

        # Business B CAN use the same customer GSTIN in its own business directory
        b_same_gstin = client.post(
            "/api/v1/customers",
            headers=headers_b,
            json={"name": "Shared Vendor in Biz B", "gstin": "24AABCA1234A1Z5"},
        )
        assert b_same_gstin.status_code == 201
    finally:
        test_settings.max_owner_accounts = original_max
