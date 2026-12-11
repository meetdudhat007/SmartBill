import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:smartbill_app/core/errors/app_exception.dart';
import 'package:smartbill_app/core/theme/app_theme.dart';
import 'package:smartbill_app/core/theme/app_tokens.dart';
import 'package:smartbill_app/core/widgets/status_badge.dart';
import 'package:smartbill_app/features/catalog/data/catalog_repository.dart';
import 'package:smartbill_app/features/catalog/domain/catalog_item.dart';
import 'package:smartbill_app/features/catalog/presentation/catalog_controller.dart';

class CatalogDetailScreen extends ConsumerStatefulWidget {
  const CatalogDetailScreen({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<CatalogDetailScreen> createState() =>
      _CatalogDetailScreenState();
}

class _CatalogDetailScreenState extends ConsumerState<CatalogDetailScreen> {
  CatalogItem? _item;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final fetched =
          await ref.read(catalogRepositoryProvider).getItem(widget.itemId);
      if (!mounted) return;
      setState(() {
        _item = fetched;
        _isLoading = false;
      });
    } on AppException catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.message;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Unable to load item: $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _toggleStatus(CatalogItem item) async {
    final targetActive = !item.isActive;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(targetActive ? 'Activate Item' : 'Deactivate Item'),
        content: Text(
          targetActive
              ? 'Reactivate ${item.name} in the catalog?'
              : 'Deactivate ${item.name}? Existing records remain intact.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(targetActive ? 'Activate' : 'Deactivate'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final updated = await ref
        .read(catalogControllerProvider.notifier)
        .toggleItemStatus(item.id, isActive: targetActive);
    if (!mounted) return;

    if (updated != null) {
      setState(() => _item = updated);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            updated.isActive ? 'Item activated.' : 'Item deactivated.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.sbColors;
    final textTheme = Theme.of(context).textTheme;

    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null || _item == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _errorMessage ?? 'Item not found.',
                    style: textTheme.bodyLarge?.copyWith(color: colors.error),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  OutlinedButton(
                    onPressed: () => context.go('/catalog'),
                    child: const Text('Back to Catalog'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final item = _item!;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.sm,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () => context.go('/catalog'),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.name, style: textTheme.headlineSmall),
                      Text(
                        '${item.itemType.label} • ${item.sellingPrice.formatRupees()} / ${CatalogUnits.displayLabel(item.unit)}',
                        style: textTheme.bodyMedium,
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
                    label: item.isActive ? 'Active' : 'Inactive',
                    tone: item.isActive ? StatusTone.success : StatusTone.error,
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _toggleStatus(item),
                    icon: Icon(
                      item.isActive
                          ? Icons.block_outlined
                          : Icons.check_circle_outline,
                      size: 18,
                    ),
                    label: Text(item.isActive ? 'Deactivate' : 'Activate'),
                  ),
                  FilledButton.icon(
                    onPressed: () => context.go('/catalog/${item.id}/edit'),
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    label: const Text('Edit Item'),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Catalog Item Details', style: textTheme.titleLarge),
                  const SizedBox(height: AppSpacing.md),
                  _InfoRow('Item Type', item.itemType.label),
                  _InfoRow('Item Name', item.name),
                  _InfoRow('SKU / Item Code', item.sku),
                  _InfoRow('Category', item.category),
                  _InfoRow('Unit', CatalogUnits.displayLabel(item.unit)),
                  _InfoRow('Selling Price', item.sellingPrice.formatRupees()),
                  _InfoRow('HSN Code', item.hsnCode),
                  _InfoRow('SAC Code', item.sacCode),
                  _InfoRow('Description', item.description),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.label, this.value);

  final String label;
  final String? value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final display =
        (value == null || value!.trim().isEmpty) ? 'Not provided' : value!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxs + 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 170,
            child: Text(label, style: textTheme.bodyMedium),
          ),
          Expanded(
            child: Text(
              display,
              style: display == 'Not provided'
                  ? textTheme.bodyMedium
                  : textTheme.bodyLarge?.copyWith(
                      fontWeight: AppTypography.medium,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
