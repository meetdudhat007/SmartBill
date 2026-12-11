# Contributing & Local Development Guide — SmartBill

This guide covers repository setup, environment security, and verified development commands for SmartBill (`Phase 1` & `Phase 2`).

---

## Prerequisites

- **Git**
- **Docker Desktop** (with Docker Compose v2)
- **Python 3.12+** (optional on host when running backend via Docker)
- **Flutter SDK (`3.50.3` / `>= 3.24.0`) & Dart SDK (`3.14.3` / `>= 3.5.0`)**
- **Windows desktop builds:** Windows Developer Mode enabled + Visual Studio 2022 (or Build Tools 2022) with **Desktop development with C++**, Windows 10/11 SDK, CMake, and **C++ ATL for latest v143 build tools**
- **Android builds:** Android Studio + Android SDK (`platform-tools`, `platforms;android-36`, `build-tools;36.0.0`, `ndk;28.2.13676358`, `cmdline-tools;latest`) + accepted SDK licenses

---

## Initial Setup

1. Clone the repository:
   ```powershell
   git clone https://github.com/meetdudhat007/SmartBill.git
   cd SmartBill
   ```
2. Copy `.env.example` to `backend/.env`:
   ```powershell
   Copy-Item .env.example backend/.env
   ```
3. Edit `backend/.env` and replace placeholder credentials:
   - `POSTGRES_PASSWORD`
   - `DATABASE_URL` and `TEST_DATABASE_URL` passwords
   - `JWT_SECRET_KEY` (generate via `python -c "import secrets; print(secrets.token_urlsafe(48))"`)
4. Start PostgreSQL and the FastAPI backend via Docker Compose:
   ```powershell
   docker compose --env-file backend/.env -f infrastructure/docker-compose.yml up -d --build
   ```
5. Verify migrations (also run automatically on container startup):
   ```powershell
   docker compose -f infrastructure/docker-compose.yml exec -T backend alembic current
   docker compose -f infrastructure/docker-compose.yml exec -T backend alembic check
   ```
6. Install Flutter dependencies, generate Drift code, and run the Windows app:
   ```powershell
   cd apps/smartbill_app
   flutter pub get
   dart run build_runner build --delete-conflicting-outputs
   flutter run -d windows --dart-define=SMARTBILL_API_BASE_URL=http://localhost:8000
   ```

---

## Verified Development Commands

### Backend & Docker
- Start services: `docker compose --env-file backend/.env -f infrastructure/docker-compose.yml up -d --build`
- Check status: `docker compose -f infrastructure/docker-compose.yml ps`
- View logs: `docker compose -f infrastructure/docker-compose.yml logs --tail=100 backend`
- Run backend tests (`smartbill_test`): `docker compose -f infrastructure/docker-compose.yml exec -T backend python -m pytest -v`
- Stop services (preserves DB volume): `docker compose -f infrastructure/docker-compose.yml stop`

### Flutter (`apps/smartbill_app`)
- Get packages: `flutter pub get`
- Code generation: `dart run build_runner build --delete-conflicting-outputs`
- Static analysis: `flutter analyze`
- Run tests: `flutter test`
- Run on Windows: `flutter run -d windows --dart-define=SMARTBILL_API_BASE_URL=http://localhost:8000`
- Build Windows debug EXE: `flutter build windows --debug`
- Build Android debug APK: `flutter build apk --debug`

---

## Security Rules

- **Never commit `.env`, `.env.*`, or local credentials** (`.env.example` is the only tracked template).
- **Never commit private keys, certificates, or Android signing keystores** (`*.pem`, `*.key`, `*.jks`, `*.keystore`, `key.properties`).
- **Never place backend secrets or database passwords inside Flutter** (`apps/smartbill_app` uses `--dart-define=SMARTBILL_API_BASE_URL=...` only).
- **Use distinct, randomly generated `JWT_SECRET_KEY` and database credentials for production.**
- **Do not commit generated build outputs, `.dart_tool/`, `.venv/`, or local `.sqlite`/`.db` files.**
