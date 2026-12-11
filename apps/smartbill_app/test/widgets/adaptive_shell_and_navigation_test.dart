import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartbill_app/app/app.dart';
import 'package:smartbill_app/core/config/app_config.dart';
import 'package:smartbill_app/core/database/app_database.dart';
import 'package:smartbill_app/core/database/database_provider.dart';
import 'package:smartbill_app/core/network/api_client.dart';
import 'package:smartbill_app/core/storage/secure_storage_service.dart';
import '../auth/auth_controller_test.dart';

ProviderScope buildTestScope({
  required AppDatabase db,
  required InMemoryTokenStorage tokenStorage,
  required FakeApiClient apiClient,
}) {
  return ProviderScope(
    overrides: [
      appConfigProvider.overrideWithValue(
        const AppConfig(
          environment: AppEnvironment.development,
          apiBaseUrl: 'http://localhost:8000',
          appVersion: '0.1.0',
          enableDebugLogging: false,
        ),
      ),
      appDatabaseProvider.overrideWithValue(db),
      tokenStorageProvider.overrideWithValue(tokenStorage),
      apiClientProvider.overrideWithValue(apiClient),
    ],
    child: const SmartBillApp(),
  );
}

void main() {
  testWidgets('app initializes to Login screen when unauthenticated',
      (tester) async {
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    final storage = InMemoryTokenStorage();
    final api = FakeApiClient(
      config: const AppConfig(
        environment: AppEnvironment.development,
        apiBaseUrl: 'http://localhost:8000',
        appVersion: '0.1.0',
        enableDebugLogging: false,
      ),
      tokenStorage: storage,
    );

    await tester.pumpWidget(
      buildTestScope(db: db, tokenStorage: storage, apiClient: api),
    );
    await tester.pumpAndSettle();

    expect(find.text('Owner Sign In'), findsOneWidget);
  });

  testWidgets('responsive shell switches between sidebar and bottom bar',
      (tester) async {
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    final storage = InMemoryTokenStorage();
    await storage.saveTokens(
      accessToken: 'access-123',
      refreshToken: 'refresh-123',
      userId: 'owner-uuid-1',
    );
    final api = FakeApiClient(
      config: const AppConfig(
        environment: AppEnvironment.development,
        apiBaseUrl: 'http://localhost:8000',
        appVersion: '0.1.0',
        enableDebugLogging: false,
      ),
      tokenStorage: storage,
    );

    // Wide desktop viewport -> persistent left sidebar
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      buildTestScope(db: db, tokenStorage: storage, apiClient: api),
    );
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsNothing);
    expect(find.text('Phase 1 Foundation'), findsOneWidget);

    // Compact mobile viewport -> bottom NavigationBar
    tester.view.physicalSize = const Size(400, 800);
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);

    // Navigate to Settings and switch theme to Dark
    await tester.tap(find.text('Settings').last);
    await tester.pumpAndSettle();

    expect(find.text('Appearance'), findsOneWidget);
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();

    expect(await db.getPreference('theme_mode'), 'dark');
  });
}
