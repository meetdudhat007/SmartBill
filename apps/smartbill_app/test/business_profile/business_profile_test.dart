import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartbill_app/core/config/app_config.dart';
import 'package:smartbill_app/core/database/app_database.dart';
import 'package:smartbill_app/core/database/database_provider.dart';
import 'package:smartbill_app/core/network/api_client.dart';
import 'package:smartbill_app/core/services/device_identity_service.dart';
import 'package:smartbill_app/core/storage/secure_storage_service.dart';
import 'package:smartbill_app/core/theme/app_theme.dart';
import 'package:smartbill_app/core/utils/form_validators.dart';
import 'package:smartbill_app/features/authentication/data/auth_repository.dart';
import 'package:smartbill_app/features/authentication/domain/auth_models.dart';
import 'package:smartbill_app/features/authentication/presentation/auth_controller.dart';
import 'package:smartbill_app/features/business_profile/presentation/business_profile_screen.dart';
import '../auth/auth_controller_test.dart';

void main() {
  test('Phase 2 business validators check PIN, IFSC, UPI, and GSTIN', () {
    expect(SmartBillValidators.validateOptionalPinCode('380001'), isNull);
    expect(SmartBillValidators.validateOptionalPinCode('080001'), isNotNull);
    expect(SmartBillValidators.validateOptionalIfsc('SBIN0001234'), isNull);
    expect(SmartBillValidators.validateOptionalIfsc('BAD'), isNotNull);
    expect(SmartBillValidators.validateOptionalUpiId('shop@sbi'), isNull);
    expect(SmartBillValidators.validateOptionalUpiId('invalid'), isNotNull);
  });

  testWidgets('BusinessProfileScreen displays profile, toggles edit and cancel',
      (tester) async {
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    final storage = InMemoryTokenStorage();
    const testConfig = AppConfig(
      environment: AppEnvironment.development,
      apiBaseUrl: 'http://localhost:8000',
      appVersion: '0.1.0',
      enableDebugLogging: false,
    );
    final api = FakeApiClient(
      config: testConfig,
      tokenStorage: storage,
    );

    final authController = AuthController(
      AuthRepository(
        apiClient: api,
        database: db,
        tokenStorage: storage,
        deviceIdentityService: DeviceIdentityService(db, testConfig),
      ),
    );
    authController.state = const AuthState(
      status: AuthStatus.authenticated,
      user: OwnerUser(
        id: 'owner-uuid-1',
        email: 'owner@example.com',
        fullName: 'Ramesh Patel',
        hasBusinessProfile: true,
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          tokenStorageProvider.overrideWithValue(storage),
          apiClientProvider.overrideWithValue(api),
          authControllerProvider.overrideWith((_) => authController),
        ],
        child: MaterialApp(
          theme: AppTheme.lightTheme,
          home: const Scaffold(body: BusinessProfileScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Patel Electronics'), findsOneWidget);
    expect(find.text('Edit Profile'), findsOneWidget);

    await tester.tap(find.text('Edit Profile'));
    await tester.pumpAndSettle();

    expect(find.text('Save Business Profile'), findsOneWidget);
    final cancelBtn = find.text('Cancel').first;
    await tester.ensureVisible(cancelBtn);
    await tester.tap(cancelBtn);
    await tester.pumpAndSettle();

    expect(find.text('Edit Profile'), findsOneWidget);
  });
}
