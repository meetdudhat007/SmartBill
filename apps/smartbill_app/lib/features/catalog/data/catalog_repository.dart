import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartbill_app/core/database/app_database.dart';
import 'package:smartbill_app/core/database/database_provider.dart';
import 'package:smartbill_app/core/errors/app_exception.dart';
import 'package:smartbill_app/core/network/api_client.dart';
import 'package:smartbill_app/core/utils/money_amount.dart';
import 'package:smartbill_app/features/catalog/domain/catalog_item.dart';

class CatalogRepository {
  CatalogRepository({
    required ApiClient apiClient,
    required AppDatabase database,
  })  : _apiClient = apiClient,
        _database = database;

  final ApiClient _apiClient;
  final AppDatabase _database;

  Future<CatalogPageResult> listItems({
    required String businessId,
    String? search,
    CatalogItemType? itemType,
    String? category,
    bool? isActive,
    String sortBy = 'name',
    String sortOrder = 'asc',
    int page = 1,
    int pageSize = 25,
  }) async {
    try {
      final response = await _apiClient.get<Map<String, dynamic>>(
        '/api/v1/catalog',
        queryParameters: {
          if (search != null && search.trim().isNotEmpty)
            'search': search.trim(),
          if (itemType != null) 'item_type': itemType.apiValue,
          if (category != null && category.trim().isNotEmpty)
            'category': category.trim(),
          if (isActive != null) 'is_active': isActive,
          'sort_by': sortBy,
          'sort_order': sortOrder,
          'page': page,
          'page_size': pageSize,
        },
      );
      final data = response.data!;
      final rawItems = (data['items'] as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .map(CatalogItem.fromJson)
          .toList();
      final categories =
          (data['categories'] as List<dynamic>? ?? const []).cast<String>();

      final isUnfilteredFirstPage =
          (search == null || search.trim().isEmpty) &&
              itemType == null &&
              (category == null || category.trim().isEmpty) &&
              isActive == null &&
              page == 1;
      if (isUnfilteredFirstPage) {
        await _database.replaceCatalogItemsForBusiness(
          businessId,
          rawItems.map(_toCompanion).toList(),
        );
      } else {
        for (final item in rawItems) {
          await _database.upsertCatalogItem(_toCompanion(item));
        }
      }

      return CatalogPageResult(
        items: rawItems,
        categories: categories,
        total: data['total'] as int,
        page: data['page'] as int,
        pageSize: data['page_size'] as int,
        totalPages: data['total_pages'] as int,
        fromCache: false,
      );
    } on NetworkException {
      final cachedRows = await _database.getCatalogItemsForBusiness(businessId);
      final allMapped = cachedRows.map(_fromRow).toList();
      final categories = allMapped
          .map((e) => e.category)
          .whereType<String>()
          .toSet()
          .toList()
        ..sort();

      final filtered = allMapped.where((item) {
        if (itemType != null && item.itemType != itemType) return false;
        if (category != null &&
            category.trim().isNotEmpty &&
            item.category != category.trim()) {
          return false;
        }
        if (isActive != null && item.isActive != isActive) return false;
        if (search != null && search.trim().isNotEmpty) {
          final q = search.trim().toLowerCase();
          final match = item.name.toLowerCase().contains(q) ||
              (item.sku?.toLowerCase().contains(q) ?? false);
          if (!match) return false;
        }
        return true;
      }).toList();

      filtered.sort((a, b) {
        final cmp = sortBy == 'price'
            ? a.sellingPrice.compareTo(b.sellingPrice)
            : a.name.toLowerCase().compareTo(b.name.toLowerCase());
        return sortOrder == 'desc' ? -cmp : cmp;
      });

      return CatalogPageResult(
        items: filtered,
        categories: categories,
        total: filtered.length,
        page: 1,
        pageSize: filtered.isEmpty ? pageSize : filtered.length,
        totalPages: 1,
        fromCache: true,
      );
    }
  }

  Future<CatalogItem> getItem(String itemId) async {
    try {
      final response = await _apiClient.get<Map<String, dynamic>>(
        '/api/v1/catalog/$itemId',
      );
      final item = CatalogItem.fromJson(response.data!);
      await _database.upsertCatalogItem(_toCompanion(item));
      return item;
    } on NetworkException {
      final cached = await _database.getCatalogItemById(itemId);
      if (cached != null) return _fromRow(cached);
      rethrow;
    }
  }

  Future<CatalogItem> createItem(CatalogItemInput input) async {
    final response = await _apiClient.post<Map<String, dynamic>>(
      '/api/v1/catalog',
      data: input.toJson(),
    );
    final created = CatalogItem.fromJson(response.data!);
    await _database.upsertCatalogItem(_toCompanion(created));
    return created;
  }

  Future<CatalogItem> updateItem(String itemId, CatalogItemInput input) async {
    final response = await _apiClient.put<Map<String, dynamic>>(
      '/api/v1/catalog/$itemId',
      data: input.toJson(),
    );
    final updated = CatalogItem.fromJson(response.data!);
    await _database.upsertCatalogItem(_toCompanion(updated));
    return updated;
  }

  Future<CatalogItem> updateItemStatus(
    String itemId, {
    required bool isActive,
  }) async {
    final response = await _apiClient.patch<Map<String, dynamic>>(
      '/api/v1/catalog/$itemId/status',
      data: {'is_active': isActive},
    );
    final updated = CatalogItem.fromJson(response.data!);
    await _database.upsertCatalogItem(_toCompanion(updated));
    return updated;
  }

  static LocalCatalogItemsCompanion _toCompanion(CatalogItem item) {
    return LocalCatalogItemsCompanion.insert(
      id: item.id,
      businessId: item.businessId,
      itemType: item.itemType.apiValue,
      name: item.name,
      description: Value(item.description),
      sku: Value(item.sku),
      category: Value(item.category),
      unit: Value(item.unit),
      sellingPricePaise: item.sellingPrice.minorUnits,
      hsnCode: Value(item.hsnCode),
      sacCode: Value(item.sacCode),
      isActive: Value(item.isActive),
      createdAt: item.createdAt,
      updatedAt: item.updatedAt,
    );
  }

  static CatalogItem _fromRow(LocalCatalogItem row) {
    return CatalogItem(
      id: row.id,
      businessId: row.businessId,
      itemType: CatalogItemType.fromApi(row.itemType),
      name: row.name,
      description: row.description,
      sku: row.sku,
      category: row.category,
      unit: row.unit,
      sellingPrice: MoneyAmount.fromMinorUnits(row.sellingPricePaise),
      hsnCode: row.hsnCode,
      sacCode: row.sacCode,
      isActive: row.isActive,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }
}

final catalogRepositoryProvider = Provider<CatalogRepository>((ref) {
  return CatalogRepository(
    apiClient: ref.watch(apiClientProvider),
    database: ref.watch(appDatabaseProvider),
  );
});
