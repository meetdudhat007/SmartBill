import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartbill_app/core/errors/app_exception.dart';
import 'package:smartbill_app/features/business_profile/presentation/business_controller.dart';
import 'package:smartbill_app/features/customers/data/customer_repository.dart';
import 'package:smartbill_app/features/customers/domain/customer.dart';

class CustomerListState extends Equatable {
  const CustomerListState({
    this.items = const [],
    this.total = 0,
    this.page = 1,
    this.totalPages = 1,
    this.search = '',
    this.typeFilter,
    this.activeFilter,
    this.isLoading = false,
    this.isSubmitting = false,
    this.isFromCache = false,
    this.errorMessage,
  });

  final List<Customer> items;
  final int total;
  final int page;
  final int totalPages;
  final String search;
  final CustomerType? typeFilter;
  final bool? activeFilter;
  final bool isLoading;
  final bool isSubmitting;
  final bool isFromCache;
  final String? errorMessage;

  CustomerListState copyWith({
    List<Customer>? items,
    int? total,
    int? page,
    int? totalPages,
    String? search,
    CustomerType? typeFilter,
    bool clearTypeFilter = false,
    bool? activeFilter,
    bool clearActiveFilter = false,
    bool? isLoading,
    bool? isSubmitting,
    bool? isFromCache,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CustomerListState(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      totalPages: totalPages ?? this.totalPages,
      search: search ?? this.search,
      typeFilter: clearTypeFilter ? null : (typeFilter ?? this.typeFilter),
      activeFilter:
          clearActiveFilter ? null : (activeFilter ?? this.activeFilter),
      isLoading: isLoading ?? this.isLoading,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isFromCache: isFromCache ?? this.isFromCache,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        items,
        total,
        page,
        totalPages,
        search,
        typeFilter,
        activeFilter,
        isLoading,
        isSubmitting,
        isFromCache,
        errorMessage,
      ];
}

final customerControllerProvider =
    StateNotifierProvider<CustomerController, CustomerListState>((ref) {
  final repository = ref.watch(customerRepositoryProvider);
  final businessId = ref.watch(businessControllerProvider).profile?.id;
  return CustomerController(repository, businessId: businessId);
});

class CustomerController extends StateNotifier<CustomerListState> {
  CustomerController(this._repository, {required String? businessId})
      : _businessId = businessId,
        super(const CustomerListState());

  final CustomerRepository _repository;
  final String? _businessId;

  Future<void> loadCustomers({int page = 1}) async {
    final businessId = _businessId;
    if (businessId == null) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Set up your Business Profile before managing customers.',
      );
      return;
    }

    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final result = await _repository.listCustomers(
        businessId: businessId,
        search: state.search,
        customerType: state.typeFilter,
        isActive: state.activeFilter,
        page: page,
      );
      state = state.copyWith(
        items: result.items,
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
        errorMessage: 'Unable to load customers: $e',
      );
    }
  }

  Future<void> setSearch(String query) async {
    state = state.copyWith(search: query);
    await loadCustomers(page: 1);
  }

  Future<void> setTypeFilter(CustomerType? type) async {
    state = state.copyWith(
      typeFilter: type,
      clearTypeFilter: type == null,
    );
    await loadCustomers(page: 1);
  }

  Future<void> setActiveFilter(bool? isActive) async {
    state = state.copyWith(
      activeFilter: isActive,
      clearActiveFilter: isActive == null,
    );
    await loadCustomers(page: 1);
  }

  Future<Customer?> createCustomer(CustomerInput input) async {
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final created = await _repository.createCustomer(input);
      state = state.copyWith(isSubmitting: false);
      await loadCustomers(page: 1);
      return created;
    } on AppException catch (e) {
      state = state.copyWith(isSubmitting: false, errorMessage: e.message);
      return null;
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: 'Failed to create customer: $e',
      );
      return null;
    }
  }

  Future<Customer?> updateCustomer(
    String customerId,
    CustomerInput input,
  ) async {
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final updated = await _repository.updateCustomer(customerId, input);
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
        errorMessage: 'Failed to update customer: $e',
      );
      return null;
    }
  }

  Future<Customer?> toggleCustomerStatus(
    String customerId, {
    required bool isActive,
  }) async {
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final updated = await _repository.updateCustomerStatus(
        customerId,
        isActive: isActive,
      );
      state = state.copyWith(isSubmitting: false);
      await loadCustomers(page: state.page);
      return updated;
    } on AppException catch (e) {
      state = state.copyWith(isSubmitting: false, errorMessage: e.message);
      return null;
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: 'Failed to update customer status: $e',
      );
      return null;
    }
  }
}
