import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:smartbill_app/core/theme/app_theme.dart';
import 'package:smartbill_app/core/theme/app_tokens.dart';
import 'package:smartbill_app/core/widgets/status_badge.dart';
import 'package:smartbill_app/features/business_profile/presentation/business_controller.dart';
import 'package:smartbill_app/features/catalog/domain/catalog_item.dart';
import 'package:smartbill_app/features/catalog/presentation/catalog_controller.dart';

class CatalogListScreen extends ConsumerStatefulWidget {
  const CatalogListScreen({super.key});

  @override
  ConsumerState<CatalogListScreen> createState() => _CatalogListScreenState();
}

class _CatalogListScreenState extends ConsumerState<CatalogListScreen> {
  final _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _searchCtrl.text = ref.read(catalogControllerProvider).search;
      ref.read(catalogControllerProvider.notifier).loadItems(page: 1);
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<BusinessState>(businessControllerProvider, (prev, next) {
      if (prev?.profile?.id != next.profile?.id && next.profile != null) {
        ref.read(catalogControllerProvider.notifier).loadItems(page: 1);
      }
    });
    final state = ref.watch(catalogControllerProvider);
    final colors = context.sbColors;
    final textTheme = Theme.of(context).textTheme;
    final sortKey = '${state.sortBy}:${state.sortOrder}';

    return RefreshIndicator(
      onRefresh: () =>
          ref.read(catalogControllerProvider.notifier).loadItems(page: state.page),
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
                  Text('Products & Services', style: textTheme.headlineSmall),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    'Maintain your catalog of products and services for billing.',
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
                            .read(catalogControllerProvider.notifier)
                            .loadItems(page: state.page),
                    icon: const Icon(Icons.refresh_rounded),
                  ),
                  FilledButton.icon(
                    onPressed: () => context.go('/catalog/new'),
                    icon: const Icon(Icons.add_box_outlined, size: 18),
                    label: const Text('Add Item'),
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
                    controller: _searchCtrl,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (value) => ref
                        .read(catalogControllerProvider.notifier)
                        .setSearch(value),
                    decoration: InputDecoration(
                      labelText: 'Search by item name or SKU',
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: _searchCtrl.text.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                _searchCtrl.clear();
                                ref
                                    .read(catalogControllerProvider.notifier)
                                    .setSearch('');
                                setState(() {});
                              },
                              icon: const Icon(Icons.clear_rounded),
                            )
                          : IconButton(
                              onPressed: () => ref
                                  .read(catalogControllerProvider.notifier)
                                  .setSearch(_searchCtrl.text),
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
                      DropdownButton<CatalogItemType?>(
                        value: state.typeFilter,
                        hint: const Text('All Types'),
                        items: const [
                          DropdownMenuItem<CatalogItemType?>(
                            value: null,
                            child: Text('All Types'),
                          ),
                          DropdownMenuItem<CatalogItemType?>(
                            value: CatalogItemType.product,
                            child: Text('Products'),
                          ),
                          DropdownMenuItem<CatalogItemType?>(
                            value: CatalogItemType.service,
                            child: Text('Services'),
                          ),
                        ],
                        onChanged: (value) => ref
                            .read(catalogControllerProvider.notifier)
                            .setTypeFilter(value),
                      ),
                      DropdownButton<String?>(
                        value: state.categories.contains(state.categoryFilter)
                            ? state.categoryFilter
                            : null,
                        hint: const Text('All Categories'),
                        items: [
                          const DropdownMenuItem<String?>(
                            value: null,
                            child: Text('All Categories'),
                          ),
                          ...state.categories.map(
                            (cat) => DropdownMenuItem<String?>(
                              value: cat,
                              child: Text(cat),
                            ),
                          ),
                        ],
                        onChanged: (value) => ref
                            .read(catalogControllerProvider.notifier)
                            .setCategoryFilter(value),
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
                            .read(catalogControllerProvider.notifier)
                            .setActiveFilter(value),
                      ),
                      DropdownButton<String>(
                        value: sortKey,
                        items: const [
                          DropdownMenuItem(
                            value: 'name:asc',
                            child: Text('Sort: Name (A-Z)'),
                          ),
                          DropdownMenuItem(
                            value: 'name:desc',
                            child: Text('Sort: Name (Z-A)'),
                          ),
                          DropdownMenuItem(
                            value: 'price:asc',
                            child: Text('Sort: Price (Low-High)'),
                          ),
                          DropdownMenuItem(
                            value: 'price:desc',
                            child: Text('Sort: Price (High-Low)'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value == null) return;
                          final parts = value.split(':');
                          ref
                              .read(catalogControllerProvider.notifier)
                              .setSort(parts[0], parts[1]);
                        },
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
                      Icons.inventory_2_outlined,
                      size: 48,
                      color: colors.secondaryText,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text('No catalog items found', style: textTheme.titleLarge),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      state.search.isNotEmpty ||
                              state.typeFilter != null ||
                              state.categoryFilter != null ||
                              state.activeFilter != null
                          ? 'Try clearing or adjusting your search and filters.'
                          : 'Add your first product or service to get started.',
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    FilledButton.icon(
                      onPressed: () => context.go('/catalog/new'),
                      icon: const Icon(Icons.add),
                      label: const Text('Add Item'),
                    ),
                  ],
                ),
              ),
            )
          else ...[
            ...state.items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: _CatalogItemTile(item: item),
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
                                  .read(catalogControllerProvider.notifier)
                                  .loadItems(page: state.page - 1)
                              : null,
                          child: const Text('Previous'),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        OutlinedButton(
                          onPressed:
                              state.page < state.totalPages && !state.isLoading
                                  ? () => ref
                                      .read(catalogControllerProvider.notifier)
                                      .loadItems(page: state.page + 1)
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

class _CatalogItemTile extends StatelessWidget {
  const _CatalogItemTile({required this.item});

  final CatalogItem item;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadii.md),
        onTap: () => context.go('/catalog/${item.id}'),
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
                  Text(item.name, style: textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.xxs),
                  Wrap(
                    spacing: AppSpacing.md,
                    runSpacing: AppSpacing.xxs,
                    children: [
                      if (item.sku != null)
                        Text('SKU: ${item.sku}', style: textTheme.bodySmall),
                      if (item.category != null)
                        Text(item.category!, style: textTheme.bodySmall),
                      Text(
                        'Unit: ${CatalogUnits.displayLabel(item.unit)}',
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    '${item.sellingPrice.formatRupees()} / ${CatalogUnits.displayLabel(item.unit)}',
                    style: textTheme.titleMedium,
                  ),
                  StatusBadge(
                    label: item.itemType.label,
                    tone: StatusTone.info,
                  ),
                  StatusBadge(
                    label: item.isActive ? 'Active' : 'Inactive',
                    tone: item.isActive ? StatusTone.success : StatusTone.error,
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
