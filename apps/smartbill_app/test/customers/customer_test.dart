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
import 'package:smartbill_app/features/customers/data/customer_repository.dart';
import 'package:smartbill_app/features/customers/domain/customer.dart';
import 'package:smartbill_app/features/customers/presentation/customer_controller.dart';
import 'package:smartbill_app/features/customers/presentation/customer_list_screen.dart';
import '../auth/auth_controller_test.dart';

class FakeCustomerApiClient extends ApiClient {
  FakeCustomerApiClient({
    required super.config,
    required super.tokenStorage,
  });

  bool offline = false;
  final List<Map<String, dynamic>> records = [
    {
      'id': 'cust-1',
      'business_id': 'biz-uuid-1',
      'customer_type': 'business',
      'name': 'Apex Traders',
      'company_name': 'Apex Co.',
      'phone': '+919876543210',
      'alternate_phone': null,
      'email': 'accounts@example.com',
      'gstin': '24AABCA1234A1Z5',
      'billing_address': 'Plot 9',
      'shipping_address': null,
      'city': 'Ahmedabad',
      'state': 'Gujarat',
      'pin_code': '380015',
      'country': 'India',
      'notes': null,
      'is_active': true,
      'created_at': '2026-12-11T05:00:00Z',
      'updated_at': '2026-12-11T05:00:00Z',
    },
    {
      'id': 'cust-2',
      'business_id': 'biz-uuid-1',
      'customer_type': 'individual',
      'name': 'Kiran Shah',
      'company_name': null,
      'phone': '+919876500001',
      'alternate_phone': null,
      'email': null,
      'gstin': null,
      'billing_address': null,
      'shipping_address': null,
      'city': 'Surat',
      'state': 'Gujarat',
      'pin_code': null,
      'country': 'India',
      'notes': null,
      'is_active': false,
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
    if (path == '/api/v1/customers') {
      final search = (queryParameters?['search'] as String?)?.toLowerCase();
      final type = queryParameters?['customer_type'] as String?;
      final active = queryParameters?['is_active'] as bool?;

      final filtered = records.where((r) {
        if (type != null && r['customer_type'] != type) return false;
        if (active != null && r['is_active'] != active) return false;
        if (search != null && search.isNotEmpty) {
          final match = (r['name'] as String).toLowerCase().contains(search) ||
              ((r['phone'] as String?)?.toLowerCase().contains(search) ??
                  false) ||
              ((r['gstin'] as String?)?.toLowerCase().contains(search) ??
                  false);
          if (!match) return false;
        }
        return true;
      }).toList();

      return Response<T>(
        requestOptions: RequestOptions(path: path),
        statusCode: 200,
        data: {
          'items': filtered,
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
      'id': 'cust-${records.length + 1}',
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

  test('CustomerController creates, edits, searches, filters, and caches in Drift',
      () async {
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    final api = FakeCustomerApiClient(
      config: config,
      tokenStorage: InMemoryTokenStorage(),
    );
    final repo = CustomerRepository(apiClient: api, database: db);
    final controller = CustomerController(repo, businessId: 'biz-uuid-1');

    await controller.loadCustomers();
    expect(controller.state.items.length, 2);

    final created = await controller.createCustomer(
      const CustomerInput(
        customerType: CustomerType.individual,
        name: 'Meera Joshi',
        phone: '+919900112233',
      ),
    );
    expect(created?.name, 'Meera Joshi');
    expect(controller.state.items.length, 3);

    final updated = await controller.updateCustomer(
      created!.id,
      const CustomerInput(
        customerType: CustomerType.individual,
        name: 'Meera R. Joshi',
        phone: '+919900112233',
      ),
    );
    expect(updated?.id, created.id);
    expect(updated?.name, 'Meera R. Joshi');

    await controller.setSearch('Apex');
    expect(controller.state.items.length, 1);

    await controller.setSearch('');
    await controller.setTypeFilter(CustomerType.business);
    expect(controller.state.items.length, 1);

    // Deactivate & reactivate customer
    final deact =
        await controller.toggleCustomerStatus(created.id, isActive: false);
    expect(deact?.isActive, isFalse);

    // Offline cache fallback works
    await controller.setTypeFilter(null);
    api.offline = true;
    await controller.loadCustomers();
    expect(controller.state.isFromCache, isTrue);
    expect(controller.state.items.length, 3);
  });

  testWidgets('CustomerListScreen renders customers and search bar',
      (tester) async {
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    final storage = InMemoryTokenStorage();
    final api = FakeCustomerApiClient(config: config, tokenStorage: storage);
    final repo = CustomerRepository(apiClient: api, database: db);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          tokenStorageProvider.overrideWithValue(storage),
          apiClientProvider.overrideWithValue(api),
          customerControllerProvider.overrideWith(
            (_) => CustomerController(repo, businessId: 'biz-uuid-1'),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.lightTheme,
          home: const Scaffold(body: CustomerListScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Apex Traders'), findsOneWidget);
    expect(find.text('Kiran Shah'), findsOneWidget);
    expect(find.text('Add Customer'), findsOneWidget);
  });
}
