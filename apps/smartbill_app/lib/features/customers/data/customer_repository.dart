import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartbill_app/core/database/app_database.dart';
import 'package:smartbill_app/core/database/database_provider.dart';
import 'package:smartbill_app/core/errors/app_exception.dart';
import 'package:smartbill_app/core/network/api_client.dart';
import 'package:smartbill_app/features/customers/domain/customer.dart';

class CustomerRepository {
  CustomerRepository({
    required ApiClient apiClient,
    required AppDatabase database,
  })  : _apiClient = apiClient,
        _database = database;

  final ApiClient _apiClient;
  final AppDatabase _database;

  Future<CustomerPageResult> listCustomers({
    required String businessId,
    String? search,
    CustomerType? customerType,
    bool? isActive,
    int page = 1,
    int pageSize = 25,
  }) async {
    try {
      final response = await _apiClient.get<Map<String, dynamic>>(
        '/api/v1/customers',
        queryParameters: {
          if (search != null && search.trim().isNotEmpty)
            'search': search.trim(),
          if (customerType != null) 'customer_type': customerType.apiValue,
          if (isActive != null) 'is_active': isActive,
          'page': page,
          'page_size': pageSize,
        },
      );
      final data = response.data!;
      final rawItems = (data['items'] as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .map(Customer.fromJson)
          .toList();

      // Update local Drift cache when browsing unfiltered page 1, or upsert fetched rows.
      final isUnfilteredFirstPage =
          (search == null || search.trim().isEmpty) &&
              customerType == null &&
              isActive == null &&
              page == 1;
      if (isUnfilteredFirstPage) {
        await _database.replaceCustomersForBusiness(
          businessId,
          rawItems.map(_toCompanion).toList(),
        );
      } else {
        for (final item in rawItems) {
          await _database.upsertCustomer(_toCompanion(item));
        }
      }

      return CustomerPageResult(
        items: rawItems,
        total: data['total'] as int,
        page: data['page'] as int,
        pageSize: data['page_size'] as int,
        totalPages: data['total_pages'] as int,
        fromCache: false,
      );
    } on NetworkException {
      final cachedRows = await _database.getCustomersForBusiness(businessId);
      final filtered = cachedRows.map(_fromRow).where((c) {
        if (customerType != null && c.customerType != customerType) {
          return false;
        }
        if (isActive != null && c.isActive != isActive) {
          return false;
        }
        if (search != null && search.trim().isNotEmpty) {
          final q = search.trim().toLowerCase();
          final matches = c.name.toLowerCase().contains(q) ||
              (c.companyName?.toLowerCase().contains(q) ?? false) ||
              (c.phone?.toLowerCase().contains(q) ?? false) ||
              (c.gstin?.toLowerCase().contains(q) ?? false);
          if (!matches) return false;
        }
        return true;
      }).toList();

      return CustomerPageResult(
        items: filtered,
        total: filtered.length,
        page: 1,
        pageSize: filtered.isEmpty ? pageSize : filtered.length,
        totalPages: 1,
        fromCache: true,
      );
    }
  }

  Future<Customer> getCustomer(String customerId) async {
    try {
      final response = await _apiClient.get<Map<String, dynamic>>(
        '/api/v1/customers/$customerId',
      );
      final customer = Customer.fromJson(response.data!);
      await _database.upsertCustomer(_toCompanion(customer));
      return customer;
    } on NetworkException {
      final cached = await _database.getCustomerById(customerId);
      if (cached != null) return _fromRow(cached);
      rethrow;
    }
  }

  Future<Customer> createCustomer(CustomerInput input) async {
    final response = await _apiClient.post<Map<String, dynamic>>(
      '/api/v1/customers',
      data: input.toJson(),
    );
    final created = Customer.fromJson(response.data!);
    await _database.upsertCustomer(_toCompanion(created));
    return created;
  }

  Future<Customer> updateCustomer(
    String customerId,
    CustomerInput input,
  ) async {
    final response = await _apiClient.put<Map<String, dynamic>>(
      '/api/v1/customers/$customerId',
      data: input.toJson(),
    );
    final updated = Customer.fromJson(response.data!);
    await _database.upsertCustomer(_toCompanion(updated));
    return updated;
  }

  Future<Customer> updateCustomerStatus(
    String customerId, {
    required bool isActive,
  }) async {
    final response = await _apiClient.patch<Map<String, dynamic>>(
      '/api/v1/customers/$customerId/status',
      data: {'is_active': isActive},
    );
    final updated = Customer.fromJson(response.data!);
    await _database.upsertCustomer(_toCompanion(updated));
    return updated;
  }

  static LocalCustomersCompanion _toCompanion(Customer c) {
    return LocalCustomersCompanion.insert(
      id: c.id,
      businessId: c.businessId,
      customerType: c.customerType.apiValue,
      name: c.name,
      companyName: Value(c.companyName),
      phone: Value(c.phone),
      alternatePhone: Value(c.alternatePhone),
      email: Value(c.email),
      gstin: Value(c.gstin),
      billingAddress: Value(c.billingAddress),
      shippingAddress: Value(c.shippingAddress),
      city: Value(c.city),
      state: Value(c.state),
      pinCode: Value(c.pinCode),
      country: Value(c.country),
      notes: Value(c.notes),
      isActive: Value(c.isActive),
      createdAt: c.createdAt,
      updatedAt: c.updatedAt,
    );
  }

  static Customer _fromRow(LocalCustomer row) {
    return Customer(
      id: row.id,
      businessId: row.businessId,
      customerType: CustomerType.fromApi(row.customerType),
      name: row.name,
      companyName: row.companyName,
      phone: row.phone,
      alternatePhone: row.alternatePhone,
      email: row.email,
      gstin: row.gstin,
      billingAddress: row.billingAddress,
      shippingAddress: row.shippingAddress,
      city: row.city,
      state: row.state,
      pinCode: row.pinCode,
      country: row.country,
      notes: row.notes,
      isActive: row.isActive,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }
}

final customerRepositoryProvider = Provider<CustomerRepository>((ref) {
  return CustomerRepository(
    apiClient: ref.watch(apiClientProvider),
    database: ref.watch(appDatabaseProvider),
  );
});
