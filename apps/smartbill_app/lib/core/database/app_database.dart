import 'package:drift/drift.dart';
import 'package:drift/native.dart';

part 'app_database.g.dart';

/// Local business profile cached on the device for offline-first access.
class LocalBusinessProfiles extends Table {
  TextColumn get id => text()();
  TextColumn get ownerId => text()();
  // Basic Information
  TextColumn get businessName => text()();
  TextColumn get legalName => text().nullable()();
  TextColumn get ownerName => text()();
  TextColumn get phone => text()();
  TextColumn get alternatePhone => text().nullable()();
  TextColumn get email => text()();
  TextColumn get businessType => text().nullable()();
  TextColumn get description => text().nullable()();
  TextColumn get logoPath => text().nullable()();

  // Address Information
  TextColumn get address => text()();
  TextColumn get addressLine1 => text().nullable()();
  TextColumn get addressLine2 => text().nullable()();
  TextColumn get city => text().nullable()();
  TextColumn get state => text().nullable()();
  TextColumn get pinCode => text().nullable()();
  TextColumn get country => text().withDefault(const Constant('India'))();

  // GST Information
  BoolColumn get isGstRegistered =>
      boolean().withDefault(const Constant(false))();
  TextColumn get gstin => text().nullable()();
  TextColumn get gstRegistrationType => text().nullable()();

  // Bank Information
  TextColumn get bankName => text().nullable()();
  TextColumn get bankAccountHolder => text().nullable()();
  TextColumn get bankAccountNumber => text().nullable()();
  TextColumn get bankIfscCode => text().nullable()();
  TextColumn get bankBranchName => text().nullable()();

  // UPI Information
  TextColumn get upiId => text().nullable()();
  TextColumn get upiDisplayName => text().nullable()();

  // Invoice Information
  TextColumn get invoiceFooterText => text().nullable()();
  TextColumn get signaturePath => text().nullable()();
  TextColumn get additionalNotes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get isPendingSync => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Persistent identity for this physical Android or Windows device.
class LocalDeviceInfos extends Table {
  TextColumn get id => text()();
  TextColumn get deviceUuid => text()();
  TextColumn get deviceName => text()();
  TextColumn get platform => text()();
  TextColumn get appVersion => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get lastSeenAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Non-secret owner session metadata (tokens themselves live in SecureStorage).
class LocalAuthSessions extends Table {
  TextColumn get userId => text()();
  TextColumn get email => text()();
  TextColumn get fullName => text()();
  TextColumn get phone => text().nullable()();
  BoolColumn get hasBusinessProfile =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {userId};
}

/// Local device preferences such as theme mode.
class AppPreferences extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

/// Local business-scoped customer directory cache.
class LocalCustomers extends Table {
  TextColumn get id => text()();
  TextColumn get businessId => text()();
  TextColumn get customerType => text()();
  TextColumn get name => text()();
  TextColumn get companyName => text().nullable()();
  TextColumn get phone => text().nullable()();
  TextColumn get alternatePhone => text().nullable()();
  TextColumn get email => text().nullable()();
  TextColumn get gstin => text().nullable()();
  TextColumn get billingAddress => text().nullable()();
  TextColumn get shippingAddress => text().nullable()();
  TextColumn get city => text().nullable()();
  TextColumn get state => text().nullable()();
  TextColumn get pinCode => text().nullable()();
  TextColumn get country => text().withDefault(const Constant('India'))();
  TextColumn get notes => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Local business-scoped product & service catalog cache (prices in integer minor units).
class LocalCatalogItems extends Table {
  TextColumn get id => text()();
  TextColumn get businessId => text()();
  TextColumn get itemType => text()();
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  TextColumn get sku => text().nullable()();
  TextColumn get category => text().nullable()();
  TextColumn get unit => text().withDefault(const Constant('piece'))();
  IntColumn get sellingPricePaise => integer()();
  TextColumn get hsnCode => text().nullable()();
  TextColumn get sacCode => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Explicit schema migration audit trail.
class SchemaRecords extends Table {
  IntColumn get version => integer()();
  TextColumn get description => text()();
  DateTimeColumn get appliedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {version};
}

@DriftDatabase(
  tables: [
    LocalBusinessProfiles,
    LocalCustomers,
    LocalCatalogItems,
    LocalDeviceInfos,
    LocalAuthSessions,
    AppPreferences,
    SchemaRecords,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  /// Ephemeral in-memory SQLite database for automated tests.
  factory AppDatabase.inMemory() => AppDatabase(NativeDatabase.memory());

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
          await into(schemaRecords).insert(
            SchemaRecordsCompanion.insert(
              version: const Value(4),
              description:
                  'Phase 2 schema with business profile, customers, and catalog',
              appliedAt: DateTime.now().toUtc(),
            ),
          );
        },
        onUpgrade: (Migrator m, int from, int to) async {
          if (from < 2) {
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.legalName,
            );
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.alternatePhone,
            );
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.description,
            );
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.logoPath,
            );
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.addressLine1,
            );
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.addressLine2,
            );
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.city,
            );
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.state,
            );
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.pinCode,
            );
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.country,
            );
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.isGstRegistered,
            );
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.gstRegistrationType,
            );
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.bankName,
            );
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.bankAccountHolder,
            );
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.bankAccountNumber,
            );
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.bankIfscCode,
            );
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.bankBranchName,
            );
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.upiId,
            );
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.upiDisplayName,
            );
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.invoiceFooterText,
            );
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.signaturePath,
            );
            await m.addColumn(
              localBusinessProfiles,
              localBusinessProfiles.additionalNotes,
            );
            await into(schemaRecords).insertOnConflictUpdate(
              SchemaRecordsCompanion.insert(
                version: const Value(2),
                description: 'Phase 2 schema upgrade: expanded business profile',
                appliedAt: DateTime.now().toUtc(),
              ),
            );
          }
          if (from < 3) {
            await m.createTable(localCustomers);
            await into(schemaRecords).insertOnConflictUpdate(
              SchemaRecordsCompanion.insert(
                version: const Value(3),
                description: 'Phase 2 schema upgrade: local customers cache',
                appliedAt: DateTime.now().toUtc(),
              ),
            );
          }
          if (from < 4) {
            await m.createTable(localCatalogItems);
            await into(schemaRecords).insertOnConflictUpdate(
              SchemaRecordsCompanion.insert(
                version: const Value(4),
                description:
                    'Phase 2 schema upgrade: local catalog items cache',
                appliedAt: DateTime.now().toUtc(),
              ),
            );
          }
        },
        beforeOpen: (OpeningDetails details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  Future<String?> getPreference(String key) async {
    final query = select(appPreferences)..where((tbl) => tbl.key.equals(key));
    final row = await query.getSingleOrNull();
    return row?.value;
  }

  Future<void> setPreference(String key, String value) async {
    await into(appPreferences).insertOnConflictUpdate(
      AppPreferencesCompanion.insert(
        key: key,
        value: value,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<LocalDeviceInfo?> getDeviceInfo() async {
    final rows = await select(localDeviceInfos).get();
    if (rows.isEmpty) return null;
    return rows.first;
  }

  Future<void> saveDeviceInfo(LocalDeviceInfosCompanion companion) async {
    await into(localDeviceInfos).insertOnConflictUpdate(companion);
  }

  Future<LocalAuthSession?> getAuthSession() async {
    final rows = await select(localAuthSessions).get();
    if (rows.isEmpty) return null;
    return rows.first;
  }

  Future<void> saveAuthSession(LocalAuthSessionsCompanion companion) async {
    await transaction(() async {
      await delete(localAuthSessions).go();
      await into(localAuthSessions).insert(companion);
    });
  }

  Future<void> clearAuthSession() async {
    await delete(localAuthSessions).go();
  }

  Future<LocalBusinessProfile?> getBusinessProfile() async {
    final rows = await select(localBusinessProfiles).get();
    if (rows.isEmpty) return null;
    return rows.first;
  }

  Future<void> saveBusinessProfile(
    LocalBusinessProfilesCompanion companion,
  ) async {
    await transaction(() async {
      await delete(localBusinessProfiles).go();
      await into(localBusinessProfiles).insert(companion);
    });
  }

  Future<void> clearBusinessProfile() async {
    await delete(localBusinessProfiles).go();
  }

  Future<int> getRecordedSchemaVersion() async {
    final rows = await (select(schemaRecords)
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.version)]))
        .get();
    if (rows.isEmpty) return 0;
    return rows.first.version;
  }

  Future<List<LocalCustomer>> getCustomersForBusiness(
    String businessId,
  ) async {
    return (select(localCustomers)
          ..where((tbl) => tbl.businessId.equals(businessId))
          ..orderBy([
            (tbl) => OrderingTerm.desc(tbl.isActive),
            (tbl) => OrderingTerm.desc(tbl.updatedAt),
            (tbl) => OrderingTerm.asc(tbl.name),
          ]))
        .get();
  }

  Future<LocalCustomer?> getCustomerById(String id) async {
    return (select(localCustomers)..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
  }

  Future<void> replaceCustomersForBusiness(
    String businessId,
    List<LocalCustomersCompanion> items,
  ) async {
    await transaction(() async {
      await (delete(localCustomers)
            ..where((tbl) => tbl.businessId.equals(businessId)))
          .go();
      for (final item in items) {
        await into(localCustomers).insertOnConflictUpdate(item);
      }
    });
  }

  Future<void> upsertCustomer(LocalCustomersCompanion companion) async {
    await into(localCustomers).insertOnConflictUpdate(companion);
  }

  Future<List<LocalCatalogItem>> getCatalogItemsForBusiness(
    String businessId,
  ) async {
    return (select(localCatalogItems)
          ..where((tbl) => tbl.businessId.equals(businessId))
          ..orderBy([
            (tbl) => OrderingTerm.asc(tbl.name),
          ]))
        .get();
  }

  Future<LocalCatalogItem?> getCatalogItemById(String id) async {
    return (select(localCatalogItems)..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
  }

  Future<void> replaceCatalogItemsForBusiness(
    String businessId,
    List<LocalCatalogItemsCompanion> items,
  ) async {
    await transaction(() async {
      await (delete(localCatalogItems)
            ..where((tbl) => tbl.businessId.equals(businessId)))
          .go();
      for (final item in items) {
        await into(localCatalogItems).insertOnConflictUpdate(item);
      }
    });
  }

  Future<void> upsertCatalogItem(LocalCatalogItemsCompanion companion) async {
    await into(localCatalogItems).insertOnConflictUpdate(companion);
  }
}
