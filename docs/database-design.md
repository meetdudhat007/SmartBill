# SmartBill — Phase 1 Database Design

All identifiers use UUIDs and all stored timestamps use UTC.

---

## 1. Cloud Database (PostgreSQL 16 + Alembic)

Managed via Alembic revisions `20261211_0001` -> `20261211_0004`:
- `20261211_0001`: `users`, `businesses`, `registered_devices`, `refresh_sessions`
- `20261211_0002`: expands `businesses` with structured address, GST registration, bank details, UPI details, and invoice info columns
- `20261211_0003`: creates `customers` with `customer_type` check constraint and partial unique index `(business_id, gstin) WHERE gstin IS NOT NULL`
- `20261211_0004`: creates `catalog_items` with `item_type` & `selling_price >= 0` check constraints, `NUMERIC(12, 2)`, and partial unique index `(business_id, sku) WHERE sku IS NOT NULL`

### `users`
| Column | Type | Constraints | Notes |
| --- | --- | --- | --- |
| `id` | `UUID` | PK | Owner UUID |
| `email` | `VARCHAR(255)` | NOT NULL, UNIQUE INDEX | Normalized lowercase |
| `full_name` | `VARCHAR(150)` | NOT NULL | Owner display name |
| `phone` | `VARCHAR(30)` | NULL | Optional phone |
| `password_hash` | `VARCHAR(255)` | NOT NULL | Argon2id hash |
| `is_active` | `BOOLEAN` | NOT NULL, DEFAULT `true` | Account active flag |
| `created_at` | `TIMESTAMPTZ` | NOT NULL | UTC |
| `updated_at` | `TIMESTAMPTZ` | NOT NULL | UTC |

### `businesses`
| Column | Type | Constraints | Notes |
| --- | --- | --- | --- |
| `id` | `UUID` | PK | Business UUID |
| `owner_id` | `UUID` | FK -> `users.id` (`CASCADE`), UNIQUE INDEX | Single business per owner |
| `business_name` | `VARCHAR(200)` | NOT NULL | Legal/trade name |
| `owner_name` | `VARCHAR(150)` | NOT NULL | Owner name on bills |
| `phone` | `VARCHAR(30)` | NOT NULL | Business phone |
| `email` | `VARCHAR(255)` | NOT NULL | Business email |
| `address` | `TEXT` | NOT NULL | Business address |
| `gstin` | `VARCHAR(15)` | NULL | Optional 15-char GSTIN |
| `business_type` | `VARCHAR(100)` | NULL | Optional category |
| `created_at` | `TIMESTAMPTZ` | NOT NULL | UTC |
| `updated_at` | `TIMESTAMPTZ` | NOT NULL | UTC |

### `registered_devices`
| Column | Type | Constraints | Notes |
| --- | --- | --- | --- |
| `id` | `UUID` | PK | Server record UUID |
| `owner_id` | `UUID` | FK -> `users.id` (`CASCADE`), INDEX | Owner reference |
| `device_uuid` | `UUID` | NOT NULL, INDEX | Client-persisted UUID; unique with `owner_id` |
| `device_name` | `VARCHAR(120)` | NOT NULL | Host/device label |
| `platform` | `VARCHAR(30)` | NOT NULL | `android` / `windows` / `other` |
| `app_version` | `VARCHAR(30)` | NOT NULL | Client app version |
| `last_seen_at` | `TIMESTAMPTZ` | NOT NULL | UTC |
| `created_at` | `TIMESTAMPTZ` | NOT NULL | UTC |
| `updated_at` | `TIMESTAMPTZ` | NOT NULL | UTC |

### `refresh_sessions`
| Column | Type | Constraints | Notes |
| --- | --- | --- | --- |
| `id` | `UUID` | PK | Session UUID |
| `user_id` | `UUID` | FK -> `users.id` (`CASCADE`), INDEX | Owner reference |
| `device_id` | `UUID` | FK -> `registered_devices.id` (`SET NULL`), INDEX | Optional device link |
| `token_hash` | `VARCHAR(64)` | NOT NULL, UNIQUE INDEX | SHA-256 digest of refresh token |
| `expires_at` | `TIMESTAMPTZ` | NOT NULL | UTC |
| `revoked_at` | `TIMESTAMPTZ` | NULL | Set on rotation or logout |
| `created_at` | `TIMESTAMPTZ` | NOT NULL | UTC |

---

## 2. Local Device Database (SQLite via Drift)

Defined in [app_database.dart](file:///c:/Users/itzme/OneDrive/Desktop/Projects/SmartBill/apps/smartbill_app/lib/core/database/app_database.dart) (`schemaVersion = 4`), stored at `<ApplicationSupportDirectory>/smartbill/smartbill_local.sqlite` with `PRAGMA foreign_keys = ON`.

### Local Tables
1. `local_business_profiles`: full business profile fields + `is_pending_sync`.
2. `local_customers`: cached business-scoped customers (`id`, `business_id`, `customer_type`, `name`, `phone`, `gstin`, addresses, `is_active`, UTC timestamps).
3. `local_catalog_items`: cached business-scoped products/services (`id`, `business_id`, `item_type`, `name`, `sku`, `category`, `unit`, `selling_price_paise` integer minor units, `hsn_code`, `sac_code`, `is_active`, UTC timestamps).
4. `local_device_infos`: `id` (PK), `device_uuid`, `device_name`, `platform`, `app_version`, `created_at`, `last_seen_at`.
5. `local_auth_sessions`: `user_id` (PK), `email`, `full_name`, `phone`, `has_business_profile`, `updated_at` (non-secret metadata; tokens are stored in `FlutterSecureStorage`).
6. `app_preferences`: `key` (PK), `value`, `updated_at` (e.g., `theme_mode`).
7. `schema_records`: `version` (PK), `description`, `applied_at`.

### Migration Strategy
- Incremental `onUpgrade` steps (`from < 2`, `from < 3`, `from < 4`) add new `local_business_profiles` columns and create `local_customers` and `local_catalog_items` without dropping existing Phase 1 data.
