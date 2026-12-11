import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:smartbill_app/core/config/app_config.dart';
import 'package:smartbill_app/core/database/app_database.dart';
import 'package:smartbill_app/core/services/device_identity_service.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.inMemory();
  });

  tearDown(() async {
    await db.close();
  });

  test('local database initializes schema v4 and records migration metadata',
      () async {
    final version = await db.getRecordedSchemaVersion();
    expect(version, 4);
  });

  test('preferences persist and update cleanly', () async {
    expect(await db.getPreference('theme_mode'), isNull);

    await db.setPreference('theme_mode', 'dark');
    expect(await db.getPreference('theme_mode'), 'dark');

    await db.setPreference('theme_mode', 'light');
    expect(await db.getPreference('theme_mode'), 'light');
  });

  test('device identity generates persistent UUID once per device', () async {
    const config = AppConfig(
      environment: AppEnvironment.development,
      apiBaseUrl: 'http://localhost:8000',
      appVersion: '0.1.0',
      enableDebugLogging: true,
    );
    final service = DeviceIdentityService(db, config);

    final first = await service.getOrCreateIdentity();
    final second = await service.getOrCreateIdentity();

    expect(first.deviceUuid, isNotEmpty);
    expect(second.deviceUuid, first.deviceUuid);
  });

  test('business profile and auth session store and clear reliably', () async {
    final now = DateTime.now().toUtc();
    await db.saveAuthSession(
      LocalAuthSessionsCompanion.insert(
        userId: 'user-1',
        email: 'owner@example.com',
        fullName: 'Ramesh Patel',
        hasBusinessProfile: const Value(true),
        updatedAt: now,
      ),
    );
    final session = await db.getAuthSession();
    expect(session?.email, 'owner@example.com');

    await db.saveBusinessProfile(
      LocalBusinessProfilesCompanion.insert(
        id: 'biz-1',
        ownerId: 'user-1',
        businessName: 'Patel Electronics',
        ownerName: 'Ramesh Patel',
        phone: '+919876543210',
        email: 'billing@example.com',
        address: '12 MG Road',
        gstin: const Value('24AABCP1234A1Z5'),
        createdAt: now,
        updatedAt: now,
      ),
    );
    final business = await db.getBusinessProfile();
    expect(business?.businessName, 'Patel Electronics');
    expect(business?.gstin, '24AABCP1234A1Z5');

    await db.clearAuthSession();
    await db.clearBusinessProfile();
    expect(await db.getAuthSession(), isNull);
    expect(await db.getBusinessProfile(), isNull);
  });

  test('local customers and catalog items persist and query by business',
      () async {
    final now = DateTime.now().toUtc();
    await db.upsertCustomer(
      LocalCustomersCompanion.insert(
        id: 'cust-local-1',
        businessId: 'biz-1',
        customerType: 'business',
        name: 'Local Buyer',
        createdAt: now,
        updatedAt: now,
      ),
    );
    await db.upsertCatalogItem(
      LocalCatalogItemsCompanion.insert(
        id: 'item-local-1',
        businessId: 'biz-1',
        itemType: 'product',
        name: 'Thermal Paper Roll',
        sellingPricePaise: 12550,
        createdAt: now,
        updatedAt: now,
      ),
    );

    final customers = await db.getCustomersForBusiness('biz-1');
    final items = await db.getCatalogItemsForBusiness('biz-1');
    expect(customers.length, 1);
    expect(customers.first.name, 'Local Buyer');
    expect(items.length, 1);
    expect(items.first.sellingPricePaise, 12550);
  });
}
