import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartbill_app/core/config/app_config.dart';
import 'package:smartbill_app/core/database/app_database.dart';
import 'package:smartbill_app/core/database/database_provider.dart';
import 'package:smartbill_app/core/errors/app_exception.dart';
import 'package:smartbill_app/core/network/api_client.dart';
import 'package:smartbill_app/core/storage/secure_storage_service.dart';
import 'package:smartbill_app/core/theme/app_theme.dart';
import 'package:smartbill_app/core/utils/money_amount.dart';
import 'package:smartbill_app/features/catalog/data/catalog_repository.dart';
import 'package:smartbill_app/features/catalog/domain/catalog_item.dart';
import 'package:smartbill_app/features/catalog/presentation/catalog_controller.dart';
import 'package:smartbill_app/features/catalog/presentation/catalog_list_screen.dart';
import '../auth/auth_controller_test.dart';

class FakeCatalogApiClient extends ApiClient {
  FakeCatalogApiClient({
    required super.config,
    required super.tokenStorage,
  });

  bool offline = false;
  final List<Map<String, dynamic>> records = [
    {
      'id': 'item-1',
      'business_id': 'biz-uuid-1',
      'item_type': 'product',
      'name': 'LED Monitor 24-inch',
      'description': 'Full HD',
      'sku': 'MON-24',
      'category': 'Displays',
      'unit': 'piece',
      'selling_price': '12499.50',
      'hsn_code': '85285200',
      'sac_code': null,
      'is_active': true,
      'created_at': '2026-12-11T05:00:00Z',
      'updated_at': '2026-12-11T05:00:00Z',
    },
    {
      'id': 'item-2',
      'business_id': 'biz-uuid-1',
      'item_type': 'service',
      'name': 'On-site Installation',
      'description': null,
      'sku': 'SRV-INST',
      'category': 'Services',
      'unit': 'hour',
      'selling_price': '499.00',
      'hsn_code': null,
      'sac_code': '998719',
      'is_active': true,
      'created_at': '2026-12-11T05:00:00Z',
      'updated_at': '2026-12-11T05:00:00Z',
    },
  ];

  @override
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    if (offline) throw const NetworkException('Offline', isOffline: true);
    if (path == '/api/v1/catalog') {
      final search = (queryParameters?['search'] as String?)?.toLowerCase();
      final type = queryParameters?['item_type'] as String?;
      final category = queryParameters?['category'] as String?;
      final active = queryParameters?['is_active'] as bool?;

      final filtered = records.where((r) {
        if (type != null && r['item_type'] != type) return false;
        if (category != null && r['category'] != category) return false;
        if (active != null && r['is_active'] != active) return false;
        if (search != null && search.isNotEmpty) {
          final match = (r['name'] as String).toLowerCase().contains(search) ||
              ((r['sku'] as String?)?.toLowerCase().contains(search) ?? false);
          if (!match) return false;
        }
        return true;
      }).toList();

      return Response<T>(
        requestOptions: RequestOptions(path: path),
        statusCode: 200,
        data: {
          'items': filtered,
          'categories': ['Displays', 'Services'],
          'total': filtered.length,
          'page': 1,
          'page_size': 25,
          'total_pages': 1,
        } as T,
      );
    }
    throw UnimplementedError('Unexpected GET $path');
  }

  @override
  Future<Response<T>> post<T>(String path, {Object? data}) async {
    if (offline) throw const NetworkException('Offline', isOffline: true);
    final payload = Map<String, dynamic>.from(data! as Map);
    final created = {
      'id': 'item-${records.length + 1}',
      'business_id': 'biz-uuid-1',
      ...payload,
      'is_active': true,
      'created_at': '2026-12-11T06:00:00Z',
      'updated_at': '2026-12-11T06:00:00Z',
    };
    records.add(created);
    return Response<T>(
      requestOptions: RequestOptions(path: path),
      statusCode: 201,
      data: created as T,
    );
  }

  @override
  Future<Response<T>> put<T>(String path, {Object? data}) async {
    if (offline) throw const NetworkException('Offline', isOffline: true);
    final id = path.split('/').last;
    final payload = Map<String, dynamic>.from(data! as Map);
    final idx = records.indexWhere((r) => r['id'] == id);
    records[idx] = {
      ...records[idx],
      ...payload,
      'id': id,
      'updated_at': '2026-12-11T06:10:00Z',
    };
    return Response<T>(
      requestOptions: RequestOptions(path: path),
      statusCode: 200,
      data: records[idx] as T,
    );
  }

  @override
  Future<Response<T>> patch<T>(String path, {Object? data}) async {
    if (offline) throw const NetworkException('Offline', isOffline: true);
    final segments = path.split('/');
    final id = segments[segments.length - 2];
    final payload = Map<String, dynamic>.from(data! as Map);
    final idx = records.indexWhere((r) => r['id'] == id);
    records[idx] = {
      ...records[idx],
      'is_active': payload['is_active'],
    };
    return Response<T>(
      requestOptions: RequestOptions(path: path),
      statusCode: 200,
      data: records[idx] as T,
    );
  }
}

void main() {
  const config = AppConfig(
    environment: AppEnvironment.development,
    apiBaseUrl: 'http://localhost:8000',
    appVersion: '0.1.0',
    enableDebugLogging: false,
  );

  test('MoneyAmount parses and formats decimals without float precision issues',
      () {
    expect(MoneyAmount.tryParse('19.99')?.minorUnits, 1999);
    expect(MoneyAmount.tryParse('19.9')?.toDecimalString(), '19.90');
    expect(MoneyAmount.tryParse('500')?.toDecimalString(), '500.00');
    expect(MoneyAmount.validateNonNegativePrice('-1.00'), isNotNull);
    expect(MoneyAmount.validateNonNegativePrice('10.123'), isNotNull);
    expect(MoneyAmount.validateNonNegativePrice('0'), isNull);
  });

  test('CatalogController creates, edits, searches, filters, and caches items',
      () async {
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    final api = FakeCatalogApiClient(
      config: config,
      tokenStorage: InMemoryTokenStorage(),
    );
    final repo = CatalogRepository(apiClient: api, database: db);
    final controller = CatalogController(repo, businessId: 'biz-uuid-1');

    await controller.loadItems();
    expect(controller.state.items.length, 2);

    final created = await controller.createItem(
      CatalogItemInput(
        itemType: CatalogItemType.product,
        name: 'USB-C Cable',
        sku: 'CAB-USBC',
        category: 'Accessories',
        unit: 'piece',
        sellingPrice: MoneyAmount.tryParse('299.50')!,
      ),
    );
    expect(created?.sellingPrice.toDecimalString(), '299.50');
    expect(controller.state.items.length, 3);

    final updated = await controller.updateItem(
      created!.id,
      CatalogItemInput(
        itemType: CatalogItemType.product,
        name: 'Braided USB-C Cable',
        sku: 'CAB-USBC',
        category: 'Accessories',
        unit: 'piece',
        sellingPrice: MoneyAmount.tryParse('349.00')!,
      ),
    );
    expect(updated?.id, created.id);
    expect(updated?.sellingPrice.toDecimalString(), '349.00');

    await controller.setTypeFilter(CatalogItemType.service);
    expect(controller.state.items.length, 1);

    await controller.setTypeFilter(null);
    await controller.toggleItemStatus(created.id, isActive: false);

    api.offline = true;
    await controller.loadItems();
    expect(controller.state.isFromCache, isTrue);
    expect(controller.state.items.length, 3);
  });

  testWidgets('CatalogListScreen renders products, services, and Add Item',
      (tester) async {
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    final storage = InMemoryTokenStorage();
    final api = FakeCatalogApiClient(config: config, tokenStorage: storage);
    final repo = CatalogRepository(apiClient: api, database: db);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          tokenStorageProvider.overrideWithValue(storage),
          apiClientProvider.overrideWithValue(api),
          catalogControllerProvider.overrideWith(
            (_) => CatalogController(repo, businessId: 'biz-uuid-1'),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.lightTheme,
          home: const Scaffold(body: CatalogListScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('LED Monitor 24-inch'), findsOneWidget);
    expect(find.text('On-site Installation'), findsOneWidget);
    expect(find.text('Add Item'), findsOneWidget);
  });
}
