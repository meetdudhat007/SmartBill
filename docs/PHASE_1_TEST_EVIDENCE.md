# SmartBill — Phase 1 Test & Verification Evidence

All commands below were executed on `2026-12-11` from repository root `c:\Users\itzme\OneDrive\Desktop\Projects\SmartBill` unless noted otherwise.

---

## 1. Environment & Toolchain Checks

### 1.1 Git, Flutter, Dart, and Python Version Check
- **Command:** `git status -uall --short; git branch -a; flutter --version 2>&1; dart --version 2>&1; flutter doctor -v 2>&1; python --version 2>&1`
- **Working Directory:** `c:\Users\itzme\OneDrive\Desktop\Projects\SmartBill`
- **Exit Code:** `0` (PowerShell continued after `2>&1` errors)
- **Status:** `PASS` for Git & Python; `BLOCKED` for Flutter/Dart
- **Observed Output Summary:**
  - Branch: `* main` (`remotes/origin/main`)
  - `flutter`: `The term 'flutter' is not recognized...`
  - `dart`: `The term 'dart' is not recognized...`
  - `Python 3.12.10`

### 1.2 Visual Studio, Android SDK, JDK, Build Tools Check
- **Command:** `Test-Path "C:\Program Files (x86)\Microsoft Visual Studio\Installer\vswhere.exe"; Test-Path "$env:LOCALAPPDATA\Android\Sdk"; Get-Command javac, gradle, cmake, ninja -ErrorAction SilentlyContinue | Select-Object Name, Source`
- **Working Directory:** `c:\Users\itzme\OneDrive\Desktop\Projects\SmartBill`
- **Status:** `BLOCKED` (all prerequisites absent)
- **Observed Output:** `False`, `False`, and no `javac`/`gradle`/`cmake`/`ninja` found.

---

## 2. Docker & Container Lifecycle Checks

### 2.1 Restart Containers & Verify Persistence
- **Command:** `docker compose -f infrastructure/docker-compose.yml restart; Start-Sleep -Seconds 6; docker compose -f infrastructure/docker-compose.yml ps`
- **Working Directory:** `c:\Users\itzme\OneDrive\Desktop\Projects\SmartBill`
- **Exit Code:** `0`
- **Status:** `PASS`
- **Observed Output:**
  - `smartbill-backend` -> `Up ... (healthy)` (`0.0.0.0:8000->8000/tcp`)
  - `smartbill-postgres` -> `Up ... (healthy)` (`0.0.0.0:5432->5432/tcp`)

---

## 3. Alembic & PostgreSQL Verification

### 3.1 Alembic Current, History, and Model Parity Check
- **Commands:**
  - `docker compose -f infrastructure/docker-compose.yml exec -T backend alembic current`
  - `docker compose -f infrastructure/docker-compose.yml exec -T backend alembic history`
  - `docker compose -f infrastructure/docker-compose.yml exec -T backend alembic check`
- **Working Directory:** `c:\Users\itzme\OneDrive\Desktop\Projects\SmartBill` (inside container `/app`)
- **Exit Code:** `0`
- **Status:** `PASS`
- **Observed Output:**
  - `20261211_0001 (head)`
  - `<base> -> 20261211_0001 (head), Initial Phase 1 schema: users, businesses, registered_devices, refresh_sessions`
  - `No new upgrade operations detected.`

### 3.2 PostgreSQL Schema Inspection
- **Command:** `docker compose -f infrastructure/docker-compose.yml exec -T postgres psql -U smartbill_user -d smartbill_dev -c "\d users" -c "\d businesses" -c "\d registered_devices" -c "\d refresh_sessions"`
- **Exit Code:** `0`
- **Status:** `PASS`
- **Observed Output:** Confirmed all 4 tables, UUID primary keys, `timestamp with time zone` UTC columns, foreign key constraints, and unique indexes.

---

## 4. Backend Automated Test Suite (Post-Final Edit)

- **Command:** `docker compose -f infrastructure/docker-compose.yml exec -T backend python -m pytest -v`
- **Working Directory:** `/app` inside `smartbill-backend`
- **Exit Code:** `0`
- **Status:** `PASS` (`14 passed, 0 failed, 1 warning in 1.30s`)
- **Observed Output:**
```text
tests/test_auth.py::test_password_hashing_never_stores_plaintext PASSED  [  7%]
tests/test_auth.py::test_register_validation_rejects_short_password PASSED [ 14%]
tests/test_auth.py::test_register_login_me_refresh_and_logout_flow PASSED [ 21%]
tests/test_auth.py::test_login_rejects_invalid_credentials PASSED        [ 28%]
tests/test_auth.py::test_protected_endpoint_rejects_missing_and_invalid_tokens PASSED [ 35%]
tests/test_auth.py::test_expired_access_token_is_rejected PASSED         [ 42%]
tests/test_auth.py::test_register_validation_rejects_invalid_email PASSED [ 50%]
tests/test_auth.py::test_duplicate_email_and_disabled_registration_and_revoke_all_logout PASSED [ 57%]
tests/test_auth.py::test_production_settings_rejects_default_jwt_secret PASSED [ 64%]
tests/test_business.py::test_business_profile_create_and_fetch PASSED    [ 71%]
tests/test_business.py::test_business_profile_rejects_invalid_gstin PASSED [ 78%]
tests/test_business.py::test_business_profile_isolation_between_users PASSED [ 85%]
tests/test_health.py::test_root_health_returns_connected_postgres PASSED [ 92%]
tests/test_health.py::test_v1_health_returns_connected_postgres PASSED   [100%]
======================== 14 passed, 1 warning in 1.30s =========================
```

---

## 5. Live HTTP Endpoint Probes (Post-Final Edit)

- **Commands:**
  - `(Invoke-WebRequest -Uri "http://localhost:8000/health" -UseBasicParsing).StatusCode`
  - `(Invoke-WebRequest -Uri "http://localhost:8000/api/v1/health" -UseBasicParsing).StatusCode`
  - `(Invoke-WebRequest -Uri "http://localhost:8000/docs" -UseBasicParsing).StatusCode`
  - `(Invoke-WebRequest -Uri "http://localhost:8000/openapi.json" -UseBasicParsing).StatusCode`
- **Exit Code:** `0`
- **Status:** `PASS`
- **Observed Output:** `200`, `200`, `200`, `200`.

---

## 6. Secret & TODO Scan

- **Command:** `Get-ChildItem -Path "apps","backend","infrastructure","docs" -Recurse -File | Where-Object { $_.Extension -in ".dart",".py",".yml",".yaml",".env",".example",".md",".gradle",".xml" } | Select-String -Pattern "TODO|FIXME|BEGIN PRIVATE KEY|AKIA" -CaseSensitive:$false`
- **Exit Code:** `0`
- **Status:** `PASS` (no matches found).

---

## 7. Flutter Toolchain, Tests & Platform Builds

| Command | Working Directory | Exit Code | Status | Observed Result |
| --- | --- | --- | --- | --- |
| `flutter --version` & `dart --version` | Root | `0` | `PASS` | `Flutter 3.50.3` (`C:\src\flutter`), `Dart 3.14.3` |
| `flutter doctor -v` | Root | `0` | `PASS` | All checks `[√]` (`No issues found!`): Flutter, Windows 11, Android SDK `36.0.0`, OpenJDK `25.0.4.1`, Visual Studio Build Tools 2022 `17.14.46` |
| `flutter pub get` | `apps/smartbill_app` | `0` | `PASS` | Resolved 117 dependencies |
| `dart run build_runner build --delete-conflicting-outputs` | `apps/smartbill_app` | `0` | `PASS` | Built in 44s; generated `app_database.g.dart` (71 outputs) |
| `flutter analyze` | `apps/smartbill_app` | `0` | `PASS` | 0 errors, 0 warnings (18 Flutter `3.47+` `material.dart` deprecation infos) |
| `flutter test -r expanded` | `apps/smartbill_app` | `0` | `PASS` | **11 passed, 0 failed, 0 skipped** |
| `flutter build windows --debug` | `apps/smartbill_app` | `0` | `PASS` | Built `build\windows\x64\runner\Debug\smartbill_app.exe` (`0.94 MB`, 22.7s) |
| `smartbill_app.exe` smoke launch | `apps/smartbill_app` | `0` | `PASS` | Process launched and stayed alive 3s (`PID 4976`) before clean stop |
| `flutter build apk --debug` | `apps/smartbill_app` | `0` | `PASS` | Built `build\app\outputs\flutter-apk\app-debug.apk` (`158.82 MB`, 605.9s) |
