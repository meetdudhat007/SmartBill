from fastapi.testclient import TestClient

from app.core.config import Settings


def _auth_headers(client: TestClient, email: str = "owner@example.com") -> dict[str, str]:
    res = client.post(
        "/api/v1/auth/register",
        json={
            "email": email,
            "password": "StrongPass#2026",
            "full_name": "Ramesh Patel",
        },
    )
    assert res.status_code == 201
    token = res.json()["access_token"]
    return {"Authorization": f"Bearer {token}"}


def test_business_profile_create_and_fetch_full_phase2_fields(client: TestClient) -> None:
    headers = _auth_headers(client)

    initial_get = client.get("/api/v1/business/profile", headers=headers)
    assert initial_get.status_code == 404
    assert initial_get.json()["error"]["code"] == "BUSINESS_NOT_FOUND"

    upsert_res = client.put(
        "/api/v1/business/profile",
        headers=headers,
        json={
            "business_name": "Patel Electronics",
            "legal_name": "Patel Electronics Pvt Ltd",
            "owner_name": "Ramesh Patel",
            "phone": "+919876543210",
            "alternate_phone": "+919811112222",
            "email": "billing@example.com",
            "business_type": "Retail",
            "description": "Consumer electronics & repairs",
            "address_line_1": "12 MG Road",
            "address_line_2": "Navrangpura",
            "city": "Ahmedabad",
            "state": "Gujarat",
            "pin_code": "380001",
            "country": "India",
            "is_gst_registered": True,
            "gstin": "24aabcp1234a1z5",
            "gst_registration_type": "Regular",
            "bank_name": "State Bank of India",
            "bank_account_holder": "Patel Electronics",
            "bank_account_number": "123456789012",
            "bank_ifsc_code": "sbin0001234",
            "bank_branch_name": "MG Road Branch",
            "upi_id": "patelelectronics@sbi",
            "upi_display_name": "Patel Electronics",
            "invoice_footer_text": "Thank you for your business!",
            "additional_notes": "Subject to Ahmedabad jurisdiction",
        },
    )
    assert upsert_res.status_code == 200
    body = upsert_res.json()
    assert body["business_name"] == "Patel Electronics"
    assert body["legal_name"] == "Patel Electronics Pvt Ltd"
    assert body["gstin"] == "24AABCP1234A1Z5"
    assert body["is_gst_registered"] is True
    assert body["bank_ifsc_code"] == "SBIN0001234"
    assert body["upi_id"] == "patelelectronics@sbi"
    assert body["pin_code"] == "380001"
    assert "Ahmedabad" in body["address"]

    # Legacy /api/v1/business remains compatible
    legacy_get = client.get("/api/v1/business", headers=headers)
    assert legacy_get.status_code == 200
    assert legacy_get.json()["id"] == body["id"]

    me_res = client.get("/api/v1/auth/me", headers=headers)
    assert me_res.status_code == 200
    assert me_res.json()["has_business_profile"] is True


def test_non_gst_business_can_save_without_gstin(client: TestClient) -> None:
    headers = _auth_headers(client)
    res = client.put(
        "/api/v1/business/profile",
        headers=headers,
        json={
            "business_name": "Local Kirana Store",
            "owner_name": "Ramesh Patel",
            "phone": "9876543210",
            "email": "kirana@example.com",
            "address_line_1": "Shop 4, Main Bazaar",
            "city": "Surat",
            "state": "Gujarat",
            "pin_code": "395003",
            "is_gst_registered": False,
        },
    )
    assert res.status_code == 200
    body = res.json()
    assert body["is_gst_registered"] is False
    assert body["gstin"] is None


def test_business_profile_validations(client: TestClient) -> None:
    headers = _auth_headers(client)
    base_payload = {
        "business_name": "Patel Electronics",
        "owner_name": "Ramesh Patel",
        "phone": "+919876543210",
        "email": "billing@example.com",
        "address": "12 MG Road, Ahmedabad",
    }

    # Invalid GSTIN
    res_gstin = client.put(
        "/api/v1/business/profile",
        headers=headers,
        json={**base_payload, "gstin": "INVALID_GSTIN"},
    )
    assert res_gstin.status_code == 422

    # GST enabled without GSTIN
    res_gst_missing = client.put(
        "/api/v1/business/profile",
        headers=headers,
        json={**base_payload, "is_gst_registered": True},
    )
    assert res_gst_missing.status_code == 422

    # Invalid PIN code for India
    res_pin = client.put(
        "/api/v1/business/profile",
        headers=headers,
        json={**base_payload, "pin_code": "01234", "country": "India"},
    )
    assert res_pin.status_code == 422

    # Invalid IFSC
    res_ifsc = client.put(
        "/api/v1/business/profile",
        headers=headers,
        json={**base_payload, "bank_ifsc_code": "BADIFSC"},
    )
    assert res_ifsc.status_code == 422

    # Invalid UPI
    res_upi = client.put(
        "/api/v1/business/profile",
        headers=headers,
        json={**base_payload, "upi_id": "not-a-upi-id"},
    )
    assert res_upi.status_code == 422


def test_business_profile_requires_auth_and_isolates_users(
    client: TestClient,
    test_settings: Settings,
) -> None:
    assert client.get("/api/v1/business/profile").status_code == 401

    original_max = test_settings.max_owner_accounts
    try:
        test_settings.max_owner_accounts = 2
        headers_a = _auth_headers(client, email="owner_a@example.com")
        headers_b = _auth_headers(client, email="owner_b@example.com")

        create_a = client.put(
            "/api/v1/business/profile",
            headers=headers_a,
            json={
                "business_name": "Business A",
                "owner_name": "Owner A",
                "phone": "+919876543210",
                "email": "a@example.com",
                "address": "12 MG Road, Ahmedabad",
            },
        )
        assert create_a.status_code == 200

        # User B cannot see User A's business
        get_b = client.get("/api/v1/business/profile", headers=headers_b)
        assert get_b.status_code == 404

        # User B creates their own business without modifying User A
        create_b = client.put(
            "/api/v1/business/profile",
            headers=headers_b,
            json={
                "business_name": "Business B",
                "owner_name": "Owner B",
                "phone": "+919876543211",
                "email": "b@example.com",
                "address": "99 Ring Road, Surat",
            },
        )
        assert create_b.status_code == 200

        assert client.get("/api/v1/business/profile", headers=headers_a).json()["business_name"] == "Business A"
        assert client.get("/api/v1/business/profile", headers=headers_b).json()["business_name"] == "Business B"
    finally:
        test_settings.max_owner_accounts = original_max
