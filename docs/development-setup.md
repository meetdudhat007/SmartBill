# SmartBill — Windows Development Setup Guide

## 1. Install Prerequisites

1. **Docker Desktop for Windows** (with WSL 2 backend enabled)
2. **Git for Windows**
3. **Python 3.12+** (optional if running backend solely via Docker)
4. **Flutter SDK (>= 3.24.0) & Dart SDK (>= 3.5.0)**:
   - Download the official Flutter Windows SDK archive from https://docs.flutter.dev/get-started/install/windows/desktop (or install via VS Code Flutter extension).
   - Extract to `C:\src\flutter` (avoid `C:\Program Files\` or OneDrive-synced folders).
   - Add `C:\src\flutter\bin` to your User `PATH` environment variable, open a new PowerShell window, and run:
     ```powershell
     flutter --version
     dart --version
     flutter doctor -v
     ```
5. **Windows Desktop Build Tools & Developer Mode**:
   - Enable **Windows Developer Mode** (`System -> For developers -> Developer Mode`, required for Flutter plugin symlinks).
   - Install **Visual Studio 2022 Community** (or Visual Studio Build Tools 2022) from https://visualstudio.microsoft.com/downloads/.
   - Select the **Desktop development with C++** workload and verify these components are checked:
     - MSVC v143 - VS 2022 C++ x64/x86 build tools
     - Windows 10 or Windows 11 SDK
     - C++ CMake tools for Windows
     - **C++ ATL for latest v143 build tools (x86 & x64)** (`Microsoft.VisualStudio.Component.VC.ATL`, required by `flutter_secure_storage_windows`)
6. **Android Build Tools**:
   - Install **Android Studio** from https://developer.android.com/studio (includes bundled OpenJDK).
   - Install Android SDK components (`platform-tools`, `platforms;android-36`, `build-tools;36.0.0`, `ndk;28.2.13676358`, `cmdline-tools;latest`) into `%LOCALAPPDATA%\Android\Sdk`.
   - Set `ANDROID_HOME` and `ANDROID_SDK_ROOT` to `%LOCALAPPDATA%\Android\Sdk` and add `platform-tools` + `cmdline-tools\latest\bin` to User `PATH`.
   - Configure JDK path if needed (`flutter config --jdk-dir="C:\Program Files\Android\Android Studio\jbr"`).
   - Accept Android licenses:
     ```powershell
     flutter doctor --android-licenses
     ```

---

## 2. Configure Environment

From the repository root:

```powershell
Copy-Item .env.example backend/.env
```

Edit `backend/.env` to set local values for `POSTGRES_PASSWORD` and `JWT_SECRET_KEY`.

---

## 3. Start Backend & PostgreSQL

```powershell
docker compose --env-file backend/.env -f infrastructure/docker-compose.yml up -d --build
```

Verify health:

```powershell
Invoke-RestMethod http://localhost:8000/health
Invoke-RestMethod http://localhost:8000/api/v1/health
```

Run backend tests (against isolated `smartbill_test` database):

```powershell
docker compose -f infrastructure/docker-compose.yml exec -T backend python -m pytest -v
```

---

## 4. Prepare & Run Flutter App

```powershell
cd apps/smartbill_app
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
```

### Run on Windows Desktop
```powershell
flutter run -d windows --dart-define=SMARTBILL_API_BASE_URL=http://localhost:8000
```

### Run on Android Emulator
```powershell
flutter run -d android --dart-define=SMARTBILL_API_BASE_URL=http://10.0.2.2:8000
```

---

## 5. Common Troubleshooting

- **Android emulator cannot reach `localhost:8000`**: Use `http://10.0.2.2:8000` (special Android emulator alias to host loopback) or your PC's LAN IP for physical devices.
- **Physical Android device over LAN**: Pass `--dart-define=SMARTBILL_API_BASE_URL=http://<YOUR_PC_IP>:8000` and ensure Windows Firewall allows inbound TCP `8000` (or use HTTPS in staging/production).
- **Drift missing `.g.dart` error**: Run `dart run build_runner build --delete-conflicting-outputs` inside `apps/smartbill_app`.
- **Port 5432 already in use**: Set `POSTGRES_PORT=5433` in `.env` and update `LOCAL_DATABASE_URL` / `TEST_DATABASE_URL` accordingly.
