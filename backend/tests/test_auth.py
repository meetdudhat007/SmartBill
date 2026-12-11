from datetime import datetime, timedelta, timezone
import uuid

from fastapi.testclient import TestClient
import jwt
import pytest
from sqlalchemy import select
from sqlalchemy.orm import Session

from app.core.config import Settings
from app.core.security import hash_password, verify_password
from app.models.user import User


def _register_payload(
    email: str = "owner@example.com",
    password: str = "StrongPass#2026",
    full_name: str = "Ramesh Patel",
) -> dict:
    return {
        "email": email,
        "password": password,
        "full_name": full_name,
        "phone": "+919876543210",
        "device": {
            "device_uuid": str(uuid.uuid4()),
            "device_name": "Office Windows PC",
            "platform": "windows",
            "app_version": "0.1.0",
        },
    }


def test_password_hashing_never_stores_plaintext() -> None:
    raw = "MySecretOwnerPassword!123"
    hashed = hash_password(raw)
    assert hashed != raw
    assert hashed.startswith("$argon2")
    assert verify_password(raw, hashed) is True
    assert verify_password("wrong-password", hashed) is False


def test_register_validation_rejects_short_password(client: TestClient) -> None:
    payload = _register_payload(password="short")
    response = client.post("/api/v1/auth/register", json=payload)
    assert response.status_code == 422
    assert response.json()["error"]["code"] == "VALIDATION_ERROR"


def test_register_login_me_refresh_and_logout_flow(
    client: TestClient,
    db_session: Session,
) -> None:
    payload = _register_payload()
    register_res = client.post("/api/v1/auth/register", json=payload)
    assert register_res.status_code == 201
    register_body = register_res.json()

    assert register_body["token_type"] == "bearer"
    assert "access_token" in register_body
    assert "refresh_token" in register_body
    assert register_body["user"]["email"] == "owner@example.com"
    assert "password_hash" not in register_body["user"]
    assert "password" not in register_body["user"]

    # Confirm password is stored hashed in PostgreSQL
    db_user = db_session.execute(
        select(User).where(User.email == "owner@example.com")
    ).scalar_one()
    assert db_user.password_hash != payload["password"]
    assert verify_password(payload["password"], db_user.password_hash)

    # Second owner registration blocked by single-owner policy
    second_res = client.post(
        "/api/v1/auth/register",
        json=_register_payload(email="other@example.com"),
    )
    assert second_res.status_code == 403
    assert second_res.json()["error"]["code"] == "OWNER_ALREADY_PROVISIONED"

    # Login with valid credentials on a second device (e.g., Android phone)
    login_res = client.post(
        "/api/v1/auth/login",
        json={
            "email": "OWNER@example.com",
            "password": payload["password"],
            "device": {
                "device_uuid": str(uuid.uuid4()),
                "device_name": "Owner Android Phone",
                "platform": "android",
                "app_version": "0.1.0",
            },
        },
    )
    assert login_res.status_code == 200
    login_body = login_res.json()
    access_token = login_body["access_token"]
    refresh_token = login_body["refresh_token"]

    # Protected /me endpoint works with valid token
    me_res = client.get(
        "/api/v1/auth/me",
        headers={"Authorization": f"Bearer {access_token}"},
    )
    assert me_res.status_code == 200
    assert me_res.json()["email"] == "owner@example.com"

    # Devices list shows both Windows and Android devices
    devices_res = client.get(
        "/api/v1/auth/devices",
        headers={"Authorization": f"Bearer {access_token}"},
    )
    assert devices_res.status_code == 200
    assert len(devices_res.json()) == 2

    # Refresh token rotation works and invalidates old refresh token
    refresh_res = client.post(
        "/api/v1/auth/refresh",
        json={"refresh_token": refresh_token},
    )
    assert refresh_res.status_code == 200
    rotated_refresh = refresh_res.json()["refresh_token"]
    assert rotated_refresh != refresh_token

    reused_old_refresh = client.post(
        "/api/v1/auth/refresh",
        json={"refresh_token": refresh_token},
    )
    assert reused_old_refresh.status_code == 401

    # Logout revokes current refresh token
    logout_res = client.post(
        "/api/v1/auth/logout",
        json={"refresh_token": rotated_refresh},
        headers={"Authorization": f"Bearer {access_token}"},
    )
    assert logout_res.status_code == 200

    revoked_refresh_res = client.post(
        "/api/v1/auth/refresh",
        json={"refresh_token": rotated_refresh},
    )
    assert revoked_refresh_res.status_code == 401


def test_login_rejects_invalid_credentials(client: TestClient) -> None:
    client.post("/api/v1/auth/register", json=_register_payload())
    res = client.post(
        "/api/v1/auth/login",
        json={"email": "owner@example.com", "password": "WrongPassword!"},
    )
    assert res.status_code == 401
    assert res.json()["error"]["code"] == "INVALID_CREDENTIALS"


def test_protected_endpoint_rejects_missing_and_invalid_tokens(client: TestClient) -> None:
    missing_res = client.get("/api/v1/auth/me")
    assert missing_res.status_code == 401
    assert missing_res.json()["error"]["code"] == "MISSING_CREDENTIALS"

    invalid_res = client.get(
        "/api/v1/auth/me",
        headers={"Authorization": "Bearer not-a-valid-jwt"},
    )
    assert invalid_res.status_code == 401
    assert invalid_res.json()["error"]["code"] == "INVALID_ACCESS_TOKEN"


def test_expired_access_token_is_rejected(
    client: TestClient,
    test_settings: Settings,
) -> None:
    reg_res = client.post("/api/v1/auth/register", json=_register_payload())
    user_id = reg_res.json()["user"]["id"]
    past = datetime.now(timezone.utc) - timedelta(minutes=10)
    expired_token = jwt.encode(
        {
            "sub": user_id,
            "type": "access",
            "jti": str(uuid.uuid4()),
            "iat": int((past - timedelta(minutes=30)).timestamp()),
            "exp": int(past.timestamp()),
        },
        test_settings.jwt_secret_key,
        algorithm=test_settings.jwt_algorithm,
    )
    res = client.get(
        "/api/v1/auth/me",
        headers={"Authorization": f"Bearer {expired_token}"},
    )
    assert res.status_code == 401
    assert res.json()["error"]["code"] == "INVALID_ACCESS_TOKEN"


def test_register_validation_rejects_invalid_email(client: TestClient) -> None:
    payload = _register_payload(email="not-an-email")
    res = client.post("/api/v1/auth/register", json=payload)
    assert res.status_code == 422
    assert res.json()["error"]["code"] == "VALIDATION_ERROR"


def test_duplicate_email_and_disabled_registration_and_revoke_all_logout(
    client: TestClient,
    test_settings: Settings,
) -> None:
    # Empty body logout works when authenticated
    reg_res = client.post("/api/v1/auth/register", json=_register_payload())
    access_token = reg_res.json()["access_token"]
    refresh_1 = reg_res.json()["refresh_token"]

    # Login second device to get second active refresh session
    login_2 = client.post(
        "/api/v1/auth/login",
        json={"email": "owner@example.com", "password": "StrongPass#2026"},
    )
    refresh_2 = login_2.json()["refresh_token"]

    empty_logout = client.post(
        "/api/v1/auth/logout",
        headers={"Authorization": f"Bearer {access_token}"},
    )
    assert empty_logout.status_code == 200

    # Revoke all devices invalidates both refresh tokens
    revoke_all = client.post(
        "/api/v1/auth/logout",
        json={"revoke_all_devices": True},
        headers={"Authorization": f"Bearer {access_token}"},
    )
    assert revoke_all.status_code == 200
    assert client.post("/api/v1/auth/refresh", json={"refresh_token": refresh_1}).status_code == 401
    assert client.post("/api/v1/auth/refresh", json={"refresh_token": refresh_2}).status_code == 401

    # Duplicate email returns 409 when max_owner_accounts permits >1 user
    original_max = test_settings.max_owner_accounts
    original_allow = test_settings.allow_self_registration
    try:
        test_settings.max_owner_accounts = 2
        dup_res = client.post("/api/v1/auth/register", json=_register_payload())
        assert dup_res.status_code == 409
        assert dup_res.json()["error"]["code"] == "EMAIL_ALREADY_EXISTS"

        test_settings.allow_self_registration = False
        disabled_res = client.post(
            "/api/v1/auth/register",
            json=_register_payload(email="another@example.com"),
        )
        assert disabled_res.status_code == 403
        assert disabled_res.json()["error"]["code"] == "REGISTRATION_DISABLED"
    finally:
        test_settings.max_owner_accounts = original_max
        test_settings.allow_self_registration = original_allow


def test_production_settings_rejects_default_jwt_secret() -> None:
    with pytest.raises(ValueError, match="JWT_SECRET_KEY"):
        Settings(
            app_env="production",
            jwt_secret_key="dev-only-insecure-secret-replace-in-env-min-32-chars",
        )
