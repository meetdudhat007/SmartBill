# SmartBill — Phase 1 Architecture

## 1. System Overview

SmartBill uses a unified Flutter client application paired with a containerized FastAPI + PostgreSQL backend. Both Android and Windows run the exact same Dart codebase, sharing visual identity, design tokens, local SQLite persistence, and repository abstractions while adapting layout and navigation purely via screen-width breakpoints.

```text
+-----------------------------------+        HTTPS / JSON        +-------------------------------+
|  Flutter App (Android & Windows)  | <------------------------> |   FastAPI Backend (/api/v1)   |
|  - Riverpod + GoRouter            |                            |   - Auth, Devices, Business   |
|  - Drift (SQLite local DB)        |                            |   - SQLAlchemy 2 + Alembic    |
|  - FlutterSecureStorage           |                            +---------------+---------------+
+-----------------------------------+                                            |
                                                                                 v
                                                                 +-------------------------------+
                                                                 |      PostgreSQL 16 (UTC)      |
                                                                 +-------------------------------+
```

---

## 2. Frontend Architecture (`apps/smartbill_app`)

- **Feature-Oriented Structure:** Features (`splash`, `authentication`, `business_profile`, `customers`, `catalog`, `dashboard`, `settings`) are separated from cross-cutting `core/` infrastructure.
- **State Management & DI (`Riverpod`):** `StateNotifierProvider` controllers encapsulate asynchronous state transitions (`AuthController`, `BusinessController`, `CustomerController`, `CatalogController`, `ThemeModeNotifier`), keeping widgets declarative.
- **Decimal-Safe Money (`MoneyAmount`):** Catalog selling prices are parsed and serialized using exact integer minor units (`int paise`) and string decimal arithmetic in [money_amount.dart](file:///c:/Users/itzme/OneDrive/Desktop/Projects/SmartBill/apps/smartbill_app/lib/core/utils/money_amount.dart) — never binary `double` arithmetic.
- **Navigation (`GoRouter`):** Central `routerProvider` handles session redirects (`/splash` -> `/login` / `/business-setup` / `/dashboard`) via `RouterRefreshNotifier` and wraps authenticated primary screens (`/dashboard`, `/business-profile`, `/customers`, `/catalog`, `/settings`) in `AdaptiveShell`.
- **Adaptive Layout:** `AdaptiveShell` uses `LayoutBuilder` against `AppConstants.expandedBreakpoint` (`840` logical px):
  - `>= 840`: Persistent left sidebar (`AppDimensions.sidebarWidth = 256`) + constrained main workspace (`maxWidth = 1240`).
  - `< 840`: Compact `AppBar` + bottom `NavigationBar`.
- **Design System:** All colors, typography (`Inter`), spacing, corner radii, and dimensions are centralized in [app_tokens.dart](file:///c:/Users/itzme/OneDrive/Desktop/Projects/SmartBill/apps/smartbill_app/lib/core/theme/app_tokens.dart) and exposed via `SmartBillThemeColors` (`ThemeExtension`) in [app_theme.dart](file:///c:/Users/itzme/OneDrive/Desktop/Projects/SmartBill/apps/smartbill_app/lib/core/theme/app_theme.dart).

---

## 3. Backend Architecture (`backend`)

Layered FastAPI architecture:
1. **API Layer (`app/api/v1/`):** Request routing, dependency injection (`get_current_user`, `get_db`), OpenAPI metadata.
2. **Schemas (`app/schemas/`):** Strict Pydantic v2 input validation (email normalization, GSTIN regex validation, password length, non-blank strings) and safe response serialization (never returning `password_hash`).
3. **Services (`app/services/`):** Business rules (single-owner registration enforcement, token issuance & rotation, business upsert).
4. **Repositories (`app/repositories/`):** Encapsulated SQLAlchemy 2.x queries.
5. **Models & Migrations (`app/models/`, `migrations/`):** UUID primary keys, UTC timestamps, explicit foreign keys and indexes managed by Alembic.

---

## 4. Authentication & Onboarding Policy

- **Password Hashing:** Argon2id via `argon2-cffi`.
- **Tokens:** Short-lived JWT access tokens (`HS256`, 30 min default) + long-lived opaque refresh tokens (`secrets.token_urlsafe(48)`, 30 days default). Only SHA-256 hashes of refresh tokens are stored in `refresh_sessions`; raw refresh tokens are rotated on `/api/v1/auth/refresh` and revoked on `/api/v1/auth/logout`.
- **Client Token Storage:** Tokens are stored in `FlutterSecureStorage` (Android `EncryptedSharedPreferences`, Windows Credential Locker via `flutter_secure_storage`). Non-secret owner profile metadata lives in Drift `local_auth_sessions`.
- **Initial-Owner Onboarding & Production Policy:** SmartBill serves a single business owner. `ALLOW_SELF_REGISTRATION` and `MAX_OWNER_ACCOUNTS=1` allow initial owner provisioning on a fresh deployment while blocking subsequent public registrations (`403 OWNER_ALREADY_PROVISIONED`). For production hardening after onboarding, set `ALLOW_SELF_REGISTRATION=false` in `.env`.

---

## 5. Device Identity

On first launch, `DeviceIdentityService` generates a random UUID v4 (`device_uuid`), records platform (`android` or `windows`), hostname-based label, and `appVersion` into Drift `local_device_infos`. During `/register` and `/login`, the client sends this device payload so the backend registers/updates `registered_devices` per owner.

---

## 6. Offline-First Preparation & Future Synchronization Architecture

### Phase 1 Foundations
- Local SQLite (Drift) acts as the primary local store for preferences, device identity, cached session metadata, and business profile (`isPendingSync` flag).
- `ApiClient` includes a concurrency-safe (`Completer<bool>`) `401 Unauthorized` refresh-and-retry interceptor and maps connection/timeout failures into `NetworkException(isOffline: true)`.
- Startup session restoration (`AuthRepository.restoreSession`) and business profile reads/writes continue gracefully offline without crashing.

### Planned Phase 5 Synchronization Architecture
1. **UUID-Based Records:** Every entity created offline receives a client-generated UUID v4 primary key so records never collide across Android and Windows.
2. **Local Write-Ahead Operations:** Mutations commit first to local Drift tables inside a SQLite transaction alongside an append-only `pending_sync_queue` entry (`entity_type`, `entity_id`, `operation`, `payload_json`, `idempotency_key`, `created_at_utc`).
3. **Idempotent API Requests:** Sync pushes send `Idempotency-Key` headers / client operation UUIDs so retries after dropped connections never duplicate invoices or payments.
4. **Retry & Backoff:** Background/foreground sync worker retries transient network errors with exponential backoff while keeping local UI responsive.
5. **Conflict Detection:** Version/timestamp (`updated_at`, `revision`) checks detect concurrent edits on mutable entities (customers/products), applying deterministic resolution rules.
6. **Finalized Invoice Protection:** Once an invoice is finalized/issued, it becomes immutable (corrections require credit/debit notes rather than silent overwrites), guaranteeing accounting and GST audit integrity.
