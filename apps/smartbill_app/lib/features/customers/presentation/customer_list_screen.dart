import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:smartbill_app/core/theme/app_theme.dart';
import 'package:smartbill_app/core/theme/app_tokens.dart';
import 'package:smartbill_app/core/widgets/status_badge.dart';
import 'package:smartbill_app/features/business_profile/presentation/business_controller.dart';
import 'package:smartbill_app/features/customers/domain/customer.dart';
import 'package:smartbill_app/features/customers/presentation/customer_controller.dart';

class CustomerListScreen extends ConsumerStatefulWidget {
  const CustomerListScreen({super.key});

  @override
  ConsumerState<CustomerListScreen> createState() => _CustomerListScreenState();
}

class _CustomerListScreenState extends ConsumerState<CustomerListScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final state = ref.read(customerControllerProvider);
      _searchController.text = state.search;
      ref.read(customerControllerProvider.notifier).loadCustomers(page: 1);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<BusinessState>(businessControllerProvider, (prev, next) {
      if (prev?.profile?.id != next.profile?.id && next.profile != null) {
        ref.read(customerControllerProvider.notifier).loadCustomers(page: 1);
      }
    });
    final state = ref.watch(customerControllerProvider);
    final colors = context.sbColors;
    final textTheme = Theme.of(context).textTheme;

    return RefreshIndicator(
      onRefresh: () => ref
          .read(customerControllerProvider.notifier)
          .loadCustomers(page: state.page),
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.sm,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Customers', style: textTheme.headlineSmall),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    'Manage individual and business customers for billing.',
                    style: textTheme.bodyMedium,
                  ),
                ],
              ),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: [
                  IconButton(
                    tooltip: 'Refresh',
                    onPressed: state.isLoading
                        ? null
                        : () => ref
                            .read(customerControllerProvider.notifier)
                            .loadCustomers(page: state.page),
                    icon: const Icon(Icons.refresh_rounded),
                  ),
                  FilledButton.icon(
                    onPressed: () => context.go('/customers/new'),
                    icon: const Icon(Icons.person_add_alt_1_outlined, size: 18),
                    label: const Text('Add Customer'),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: _searchController,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (value) => ref
                        .read(customerControllerProvider.notifier)
                        .setSearch(value),
                    decoration: InputDecoration(
                      labelText: 'Search by name, phone, or GSTIN',
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                _searchController.clear();
                                ref
                                    .read(customerControllerProvider.notifier)
                                    .setSearch('');
                                setState(() {});
                              },
                              icon: const Icon(Icons.clear_rounded),
                            )
                          : IconButton(
                              onPressed: () => ref
                                  .read(customerControllerProvider.notifier)
                                  .setSearch(_searchController.text),
                              icon: const Icon(Icons.arrow_forward_rounded),
                            ),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.xs,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      DropdownButton<CustomerType?>(
                        value: state.typeFilter,
                        hint: const Text('All Types'),
                        items: const [
                          DropdownMenuItem<CustomerType?>(
                            value: null,
                            child: Text('All Types'),
                          ),
                          DropdownMenuItem<CustomerType?>(
                            value: CustomerType.individual,
                            child: Text('Individual'),
                          ),
                          DropdownMenuItem<CustomerType?>(
                            value: CustomerType.business,
                            child: Text('Business'),
                          ),
                        ],
                        onChanged: (value) => ref
                            .read(customerControllerProvider.notifier)
                            .setTypeFilter(value),
                      ),
                      DropdownButton<bool?>(
                        value: state.activeFilter,
                        hint: const Text('All Statuses'),
                        items: const [
                          DropdownMenuItem<bool?>(
                            value: null,
                            child: Text('All Statuses'),
                          ),
                          DropdownMenuItem<bool?>(
                            value: true,
                            child: Text('Active Only'),
                          ),
                          DropdownMenuItem<bool?>(
                            value: false,
                            child: Text('Inactive Only'),
                          ),
                        ],
                        onChanged: (value) => ref
                            .read(customerControllerProvider.notifier)
                            .setActiveFilter(value),
                      ),
                      if (state.isFromCache)
                        const StatusBadge(
                          label: 'Offline Cached Data',
                          tone: StatusTone.warning,
                          icon: Icons.cloud_off_rounded,
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (state.errorMessage != null) ...[
            const SizedBox(height: AppSpacing.md),
            Container(
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: colors.errorContainer,
                borderRadius: BorderRadius.circular(AppRadii.sm),
              ),
              child: Text(
                state.errorMessage!,
                style: textTheme.bodySmall?.copyWith(color: colors.error),
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          if (state.isLoading && state.items.isEmpty)
            const Padding(
              padding: EdgeInsets.all(AppSpacing.xxl),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (state.items.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Column(
                  children: [
                    Icon(
                      Icons.people_outline_rounded,
                      size: 48,
                      color: colors.secondaryText,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text('No customers found', style: textTheme.titleLarge),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      state.search.isNotEmpty ||
                              state.typeFilter != null ||
                              state.activeFilter != null
                          ? 'Try adjusting your search or filters.'
                          : 'Add your first customer to prepare for billing.',
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    FilledButton.icon(
                      onPressed: () => context.go('/customers/new'),
                      icon: const Icon(Icons.add),
                      label: const Text('Add Customer'),
                    ),
                  ],
                ),
              ),
            )
          else ...[
            ...state.items.map(
              (customer) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: _CustomerListTile(customer: customer),
              ),
            ),
            if (state.totalPages > 1)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.sm),
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      'Page ${state.page} of ${state.totalPages} (${state.total} total)',
                      style: textTheme.bodySmall,
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        OutlinedButton(
                          onPressed: state.page > 1 && !state.isLoading
                              ? () => ref
                                  .read(customerControllerProvider.notifier)
                                  .loadCustomers(page: state.page - 1)
                              : null,
                          child: const Text('Previous'),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        OutlinedButton(
                          onPressed:
                              state.page < state.totalPages && !state.isLoading
                                  ? () => ref
                                      .read(customerControllerProvider.notifier)
                                      .loadCustomers(page: state.page + 1)
                                  : null,
                          child: const Text('Next'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _CustomerListTile extends StatelessWidget {
  const _CustomerListTile({required this.customer});

  final Customer customer;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadii.md),
        onTap: () => context.go('/customers/${customer.id}'),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.sm,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    customer.name,
                    style: textTheme.titleMedium,
                  ),
                  if (customer.companyName != null)
                    Text(customer.companyName!, style: textTheme.bodyMedium),
                  const SizedBox(height: AppSpacing.xxs),
                  Wrap(
                    spacing: AppSpacing.md,
                    runSpacing: AppSpacing.xxs,
                    children: [
                      if (customer.phone != null)
                        Text(
                          customer.phone!,
                          style: textTheme.bodySmall,
                        ),
                      if (customer.email != null)
                        Text(
                          customer.email!,
                          style: textTheme.bodySmall,
                        ),
                      if (customer.gstin != null)
                        Text(
                          'GSTIN: ${customer.gstin}',
                          style: textTheme.bodySmall,
                        ),
                    ],
                  ),
                ],
              ),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: [
                  StatusBadge(
                    label: customer.customerType.label,
                    tone: StatusTone.info,
                  ),
                  StatusBadge(
                    label: customer.isGstRegistered ? 'GST' : 'Non-GST',
                    tone: customer.isGstRegistered
                        ? StatusTone.success
                        : StatusTone.warning,
                  ),
                  StatusBadge(
                    label: customer.isActive ? 'Active' : 'Inactive',
                    tone: customer.isActive
                        ? StatusTone.success
                        : StatusTone.error,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
