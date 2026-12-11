# SmartBill — Phase 1 API Documentation

Base URL (local development): `http://localhost:8000`

Interactive OpenAPI docs:
- Swagger UI: `http://localhost:8000/docs`
- ReDoc: `http://localhost:8000/redoc`
- OpenAPI JSON: `http://localhost:8000/openapi.json`

## Error Response Format

All error responses use a consistent structure:

```json
{
  "error": {
    "code": "INVALID_CREDENTIALS",
    "message": "Invalid email or password.",
    "details": null
  }
}
```

---

## Endpoints

### 1. Health Check
- `GET /health`
- `GET /api/v1/health`
- **Auth:** None
- **Response (`200 OK`):**
```json
{
  "status": "ok",
  "service": "SmartBill",
  "version": "0.1.0",
  "environment": "development",
  "database": "connected",
  "timestamp": "2026-12-11T05:32:57.494228Z"
}
```

### 2. Register Owner Account
- `POST /api/v1/auth/register`
- **Auth:** None (governed by `ALLOW_SELF_REGISTRATION` and `MAX_OWNER_ACCOUNTS`)
- **Request Body:**
```json
{
  "email": "owner@example.com",
  "password": "StrongPassword#2026",
  "full_name": "Ramesh Patel",
  "phone": "+919876543210",
  "device": {
    "device_uuid": "550e8400-e29b-41d4-a716-446655440000",
    "device_name": "Office Windows PC",
    "platform": "windows",
    "app_version": "0.1.0"
  }
}
```
- **Response (`201 Created`):** `AuthTokenResponse` (`access_token`, `refresh_token`, `token_type`, `expires_in`, `user`).
- **Errors:** `403 REGISTRATION_DISABLED` / `OWNER_ALREADY_PROVISIONED`, `409 EMAIL_ALREADY_EXISTS`, `422 VALIDATION_ERROR`.

### 3. Owner Login
- `POST /api/v1/auth/login`
- **Auth:** None
- **Request Body:** `email`, `password`, optional `device`.
- **Response (`200 OK`):** `AuthTokenResponse`.
- **Errors:** `401 INVALID_CREDENTIALS`, `403 ACCOUNT_INACTIVE`.

### 4. Refresh Access Token
- `POST /api/v1/auth/refresh`
- **Auth:** None (validates `refresh_token` and rotates it)
- **Request Body:** `{ "refresh_token": "..." }`
- **Response (`200 OK`):** `AuthTokenResponse` with a new rotated `refresh_token`.
- **Errors:** `401 INVALID_REFRESH_TOKEN`.

### 5. Get Authenticated Owner
- `GET /api/v1/auth/me`
- **Auth:** `Authorization: Bearer <access_token>`
- **Response (`200 OK`):** `UserResponse` (`id`, `email`, `full_name`, `phone`, `is_active`, `has_business_profile`, `created_at`, `updated_at`).

### 6. List Registered Devices
- `GET /api/v1/auth/devices`
- **Auth:** `Authorization: Bearer <access_token>`
- **Response (`200 OK`):** Array of `RegisteredDeviceResponse`.

### 7. Logout
- `POST /api/v1/auth/logout`
- **Auth:** `Authorization: Bearer <access_token>`
- **Request Body:** `{ "refresh_token": "...", "revoke_all_devices": false }`
- **Response (`200 OK`):** `{ "message": "Logged out successfully." }`

### 8. Get Business Profile
- `GET /api/v1/business/profile` (and backward-compatible `GET /api/v1/business`)
- **Auth:** `Authorization: Bearer <access_token>`
- **Response (`200 OK`):** `BusinessProfileResponse` (basic info, structured address, GST registration, bank details, UPI details, invoice footer/notes, timestamps).
- **Errors:** `404 BUSINESS_NOT_FOUND`.

### 9. Create or Update Business Profile
- `PUT /api/v1/business/profile` (and backward-compatible `PUT /api/v1/business`)
- **Auth:** `Authorization: Bearer <access_token>`
- **Request Body:** `BusinessProfileUpsertRequest` (validates GSTIN, Indian PIN code when country is India, IFSC, UPI ID, phone, email).
- **Response (`200 OK`):** `BusinessProfileResponse`.

---

## Customer Management Endpoints (Phase 2)

All customer endpoints require `Authorization: Bearer <access_token>` and derive `business_id` strictly from the authenticated owner.

- `GET /api/v1/customers` — query params: `search`, `customer_type` (`individual`/`business`), `is_active`, `page`, `page_size`
- `POST /api/v1/customers` (`201 Created`) — creates customer; duplicate phone allowed; duplicate GSTIN per business rejected (`409 DUPLICATE_CUSTOMER_GSTIN`)
- `GET /api/v1/customers/{customer_id}` — returns customer scoped to owner's business (`404` across businesses)
- `PUT /api/v1/customers/{customer_id}` — updates customer preserving UUID
- `PATCH /api/v1/customers/{customer_id}/status` — body `{ "is_active": true | false }` for soft activation/deactivation

---

## Product & Service Catalog Endpoints (Phase 2)

All catalog endpoints require `Authorization: Bearer <access_token>` and derive `business_id` strictly from the authenticated owner. Prices are decimal strings (`"1499.50"`).

- `GET /api/v1/catalog` — query params: `search`, `item_type` (`product`/`service`), `category`, `is_active`, `sort_by` (`name`/`price`/`updated_at`), `sort_order` (`asc`/`desc`), `page`, `page_size`
- `POST /api/v1/catalog` (`201 Created`) — creates product or service; enforces non-negative decimal price and unique SKU per business (`409 DUPLICATE_CATALOG_SKU`)
- `GET /api/v1/catalog/{item_id}` — returns catalog item scoped to owner's business (`404` across businesses)
- `PUT /api/v1/catalog/{item_id}` — updates item preserving UUID
- `PATCH /api/v1/catalog/{item_id}/status` — body `{ "is_active": true | false }` for soft activation/deactivation
