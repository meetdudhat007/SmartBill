import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartbill_app/core/errors/app_exception.dart';
import 'package:smartbill_app/features/business_profile/presentation/business_controller.dart';
import 'package:smartbill_app/features/catalog/data/catalog_repository.dart';
import 'package:smartbill_app/features/catalog/domain/catalog_item.dart';

class CatalogListState extends Equatable {
  const CatalogListState({
    this.items = const [],
    this.categories = const [],
    this.total = 0,
    this.page = 1,
    this.totalPages = 1,
    this.search = '',
    this.typeFilter,
    this.categoryFilter,
    this.activeFilter,
    this.sortBy = 'name',
    this.sortOrder = 'asc',
    this.isLoading = false,
    this.isSubmitting = false,
    this.isFromCache = false,
    this.errorMessage,
  });

  final List<CatalogItem> items;
  final List<String> categories;
  final int total;
  final int page;
  final int totalPages;
  final String search;
  final CatalogItemType? typeFilter;
  final String? categoryFilter;
  final bool? activeFilter;
  final String sortBy;
  final String sortOrder;
  final bool isLoading;
  final bool isSubmitting;
  final bool isFromCache;
  final String? errorMessage;

  CatalogListState copyWith({
    List<CatalogItem>? items,
    List<String>? categories,
    int? total,
    int? page,
    int? totalPages,
    String? search,
    CatalogItemType? typeFilter,
    bool clearTypeFilter = false,
    String? categoryFilter,
    bool clearCategoryFilter = false,
    bool? activeFilter,
    bool clearActiveFilter = false,
    String? sortBy,
    String? sortOrder,
    bool? isLoading,
    bool? isSubmitting,
    bool? isFromCache,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CatalogListState(
      items: items ?? this.items,
      categories: categories ?? this.categories,
      total: total ?? this.total,
      page: page ?? this.page,
      totalPages: totalPages ?? this.totalPages,
      search: search ?? this.search,
      typeFilter: clearTypeFilter ? null : (typeFilter ?? this.typeFilter),
      categoryFilter:
          clearCategoryFilter ? null : (categoryFilter ?? this.categoryFilter),
      activeFilter:
          clearActiveFilter ? null : (activeFilter ?? this.activeFilter),
      sortBy: sortBy ?? this.sortBy,
      sortOrder: sortOrder ?? this.sortOrder,
      isLoading: isLoading ?? this.isLoading,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isFromCache: isFromCache ?? this.isFromCache,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        items,
        categories,
        total,
        page,
        totalPages,
        search,
        typeFilter,
        categoryFilter,
        activeFilter,
        sortBy,
        sortOrder,
        isLoading,
        isSubmitting,
        isFromCache,
        errorMessage,
      ];
}

final catalogControllerProvider =
    StateNotifierProvider<CatalogController, CatalogListState>((ref) {
  final repository = ref.watch(catalogRepositoryProvider);
  final businessId = ref.watch(businessControllerProvider).profile?.id;
  return CatalogController(repository, businessId: businessId);
});

class CatalogController extends StateNotifier<CatalogListState> {
  CatalogController(this._repository, {required String? businessId})
      : _businessId = businessId,
        super(const CatalogListState());

  final CatalogRepository _repository;
  final String? _businessId;

  Future<void> loadItems({int page = 1}) async {
    final businessId = _businessId;
    if (businessId == null) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Set up your Business Profile before managing the catalog.',
      );
      return;
    }

    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final result = await _repository.listItems(
        businessId: businessId,
        search: state.search,
        itemType: state.typeFilter,
        category: state.categoryFilter,
        isActive: state.activeFilter,
        sortBy: state.sortBy,
        sortOrder: state.sortOrder,
        page: page,
      );
      state = state.copyWith(
        items: result.items,
        categories: result.categories,
        total: result.total,
        page: result.page,
        totalPages: result.totalPages,
        isFromCache: result.fromCache,
        isLoading: false,
      );
    } on AppException catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.message);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Unable to load catalog: $e',
      );
    }
  }

  Future<void> setSearch(String query) async {
    state = state.copyWith(search: query);
    await loadItems(page: 1);
  }

  Future<void> setTypeFilter(CatalogItemType? type) async {
    state = state.copyWith(typeFilter: type, clearTypeFilter: type == null);
    await loadItems(page: 1);
  }

  Future<void> setCategoryFilter(String? category) async {
    state = state.copyWith(
      categoryFilter: category,
      clearCategoryFilter: category == null || category.isEmpty,
    );
    await loadItems(page: 1);
  }

  Future<void> setActiveFilter(bool? isActive) async {
    state = state.copyWith(
      activeFilter: isActive,
      clearActiveFilter: isActive == null,
    );
    await loadItems(page: 1);
  }

  Future<void> setSort(String sortBy, String sortOrder) async {
    state = state.copyWith(sortBy: sortBy, sortOrder: sortOrder);
    await loadItems(page: 1);
  }

  Future<CatalogItem?> createItem(CatalogItemInput input) async {
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final created = await _repository.createItem(input);
      state = state.copyWith(isSubmitting: false);
      await loadItems(page: 1);
      return created;
    } on AppException catch (e) {
      state = state.copyWith(isSubmitting: false, errorMessage: e.message);
      return null;
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: 'Failed to create catalog item: $e',
      );
      return null;
    }
  }

  Future<CatalogItem?> updateItem(
    String itemId,
    CatalogItemInput input,
  ) async {
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final updated = await _repository.updateItem(itemId, input);
      state = state.copyWith(
        isSubmitting: false,
        items: state.items
            .map((item) => item.id == updated.id ? updated : item)
            .toList(),
      );
      return updated;
    } on AppException catch (e) {
      state = state.copyWith(isSubmitting: false, errorMessage: e.message);
      return null;
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: 'Failed to update catalog item: $e',
      );
      return null;
    }
  }

  Future<CatalogItem?> toggleItemStatus(
    String itemId, {
    required bool isActive,
  }) async {
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final updated = await _repository.updateItemStatus(
        itemId,
        isActive: isActive,
      );
      state = state.copyWith(isSubmitting: false);
      await loadItems(page: state.page);
      return updated;
    } on AppException catch (e) {
      state = state.copyWith(isSubmitting: false, errorMessage: e.message);
      return null;
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: 'Failed to update item status: $e',
      );
      return null;
    }
  }
}
