# SmartBill

SmartBill is a professional, offline-first billing and receipt management application built for a single business owner operating across **Android mobile** and **Windows desktop** using one shared Flutter codebase and a FastAPI + PostgreSQL backend.

> **Current Status:** Phase 2 — Business Profile Management, Customer Management, and Product & Service Catalog. See [PHASE_2_FINAL_VERIFICATION_REPORT.md](file:///c:/Users/itzme/OneDrive/Desktop/Projects/SmartBill/docs/PHASE_2_FINAL_VERIFICATION_REPORT.md).

---

## Technology Stack

### Frontend (`apps/smartbill_app`)
- **Flutter** & **Dart** (Material 3 customized to SmartBill design tokens, bundled `Inter` variable font)
- **Riverpod** (`flutter_riverpod`) for state management and dependency injection
- **GoRouter** (`go_router`) for declarative adaptive navigation
- **Dio** (`dio`) for HTTP client and structured network error mapping
- **Drift** (`drift` + `sqlite3_flutter_libs`) for local SQLite storage and schema migrations
- **Flutter Secure Storage** (`flutter_secure_storage`) for encrypted token storage

### Backend (`backend`)
- **Python 3.12** & **FastAPI**
- **Pydantic v2** & **pydantic-settings**
- **SQLAlchemy 2.x** & **Alembic**
- **PostgreSQL 16** (`psycopg` v3 driver)
- **Argon2id** (`argon2-cffi`) password hashing & **PyJWT** access tokens + rotated opaque refresh tokens

### Infrastructure (`infrastructure`)
- **Docker** & **Docker Compose** (PostgreSQL 16 Alpine + FastAPI backend with health checks and persistent volume)

---

## Repository Structure

```text
SmartBill/
├── apps/
│   └── smartbill_app/
│       ├── android/
│       ├── assets/fonts/
│       ├── lib/
│       │   ├── app/
│       │   ├── core/
│       │   │   ├── config/
│       │   │   ├── constants/
│       │   │   ├── database/
│       │   │   ├── errors/
│       │   │   ├── network/
│       │   │   ├── router/
│       │   │   ├── services/
│       │   │   ├── storage/
│       │   │   ├── theme/
│       │   │   └── widgets/
│       │   ├── features/
│       │   │   ├── authentication/
│       │   │   ├── business_profile/
│       │   │   ├── dashboard/
│       │   │   ├── settings/
│       │   │   └── splash/
│       │   └── main.dart
│       ├── test/
│       ├── windows/
│       ├── analysis_options.yaml
│       └── pubspec.yaml
├── backend/
│   ├── app/
│   │   ├── api/v1/
│   │   ├── core/
│   │   ├── db/
│   │   ├── models/
│   │   ├── repositories/
│   │   ├── schemas/
│   │   ├── services/
│   │   └── main.py
│   ├── migrations/
│   ├── tests/
│   ├── alembic.ini
│   ├── Dockerfile
│   ├── pytest.ini
│   └── requirements.txt
├── docs/
│   ├── api-documentation.md
│   ├── architecture.md
│   ├── database-design.md
│   ├── development-setup.md
│   └── phase-1-completion-report.md
├── infrastructure/
│   ├── postgres/init-databases.sh
│   └── docker-compose.yml
├── .env.example
├── .gitignore
└── README.md
```

---

## Prerequisites

- **Docker Desktop** (with Docker Compose v2)
- **Python 3.12+** (optional on host if running backend via Docker)
- **Flutter SDK (>= 3.24.0) & Dart SDK (>= 3.5.0)**
- **Windows builds:** Visual Studio 2022 with *Desktop development with C++* workload
- **Android builds:** Android Studio / Android SDK + JDK 17

---

## Environment Configuration

1. Copy `.env.example` to `backend/.env`:
   ```powershell
   Copy-Item .env.example backend/.env
   ```
2. Replace `JWT_SECRET_KEY` and `POSTGRES_PASSWORD` with strong local values. Never commit `.env` files.

---

## Backend Startup (Docker Compose)

```powershell
# Start PostgreSQL and FastAPI backend
docker compose --env-file backend/.env -f infrastructure/docker-compose.yml up -d --build

# View backend logs
docker compose -f infrastructure/docker-compose.yml logs -f backend

# Run Alembic migrations & verify status
docker compose -f infrastructure/docker-compose.yml exec -T backend alembic upgrade head
docker compose -f infrastructure/docker-compose.yml exec -T backend alembic current
docker compose -f infrastructure/docker-compose.yml exec -T backend alembic check

# Run backend tests (isolated smartbill_test database)
docker compose -f infrastructure/docker-compose.yml exec -T backend python -m pytest -v

# Stop services (preserves PostgreSQL data volume)
docker compose -f infrastructure/docker-compose.yml stop
```

API interactive documentation is available once running at:
- Swagger UI: `http://localhost:8000/docs`
- ReDoc: `http://localhost:8000/redoc`
- OpenAPI JSON: `http://localhost:8000/openapi.json`

---

## Flutter Startup & Platform Builds

From `apps/smartbill_app`:

```powershell
# Install dependencies and generate Drift database code
flutter pub get
dart run build_runner build --delete-conflicting-outputs

# Run static analysis and tests
flutter analyze
flutter test

# Run on Windows desktop
flutter run -d windows --dart-define=SMARTBILL_API_BASE_URL=http://localhost:8000

# Build Windows debug executable
flutter build windows --debug

# Run on Android emulator (10.0.2.2 maps to host localhost)
flutter run -d android --dart-define=SMARTBILL_API_BASE_URL=http://10.0.2.2:8000

# Build Android debug APK
flutter build apk --debug
```

For contributing guidelines, troubleshooting, authentication flow, API reference, and verification evidence, see:
- [CONTRIBUTING.md](file:///c:/Users/itzme/OneDrive/Desktop/Projects/SmartBill/CONTRIBUTING.md)
- [development-setup.md](file:///c:/Users/itzme/OneDrive/Desktop/Projects/SmartBill/docs/development-setup.md)
- [architecture.md](file:///c:/Users/itzme/OneDrive/Desktop/Projects/SmartBill/docs/architecture.md)
- [database-design.md](file:///c:/Users/itzme/OneDrive/Desktop/Projects/SmartBill/docs/database-design.md)
- [api-documentation.md](file:///c:/Users/itzme/OneDrive/Desktop/Projects/SmartBill/docs/api-documentation.md)
- [PHASE_2_FINAL_VERIFICATION_REPORT.md](file:///c:/Users/itzme/OneDrive/Desktop/Projects/SmartBill/docs/PHASE_2_FINAL_VERIFICATION_REPORT.md)
- [PHASE_2_TEST_EVIDENCE.md](file:///c:/Users/itzme/OneDrive/Desktop/Projects/SmartBill/docs/PHASE_2_TEST_EVIDENCE.md)
- [PHASE_1_FINAL_VERIFICATION_REPORT.md](file:///c:/Users/itzme/OneDrive/Desktop/Projects/SmartBill/docs/PHASE_1_FINAL_VERIFICATION_REPORT.md)
- [PHASE_1_TEST_EVIDENCE.md](file:///c:/Users/itzme/OneDrive/Desktop/Projects/SmartBill/docs/PHASE_1_TEST_EVIDENCE.md)
