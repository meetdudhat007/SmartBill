import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:smartbill_app/core/theme/app_tokens.dart';
import 'package:smartbill_app/core/widgets/status_badge.dart';

class PlaceholderModuleScreen extends StatelessWidget {
  const PlaceholderModuleScreen({
    super.key,
    required this.moduleKey,
  });

  final String moduleKey;

  @override
  Widget build(BuildContext context) {
    final (title, phaseLabel, description, icon) = switch (moduleKey) {
      'bills' => (
          'Bills & GST Invoicing',
          'Planned for Phase 2 / Phase 4',
          'Invoice numbering, GST calculations, receipt generation, PDF export, and A4/thermal printing will be built on top of this Phase 1 shell.',
          Icons.receipt_long_outlined,
        ),
      'customers' => (
          'Customer Management',
          'Planned for Phase 2',
          'Customer directory, GSTIN details, billing history, and offline sync records belong to Phase 2.',
          Icons.people_outline_rounded,
        ),
      'catalog' => (
          'Product & Service Catalog',
          'Planned for Phase 2',
          'Items, HSN/SAC codes, pricing, and tax slabs will be implemented in Phase 2.',
          Icons.inventory_2_outlined,
        ),
      'payments' => (
          'Payment Tracking',
          'Planned for Phase 3',
          'Partial/full payment recording, settlement status, and outstanding receivables tracking belong to Phase 3.',
          Icons.payments_outlined,
        ),
      'reports' => (
          'Business Reports',
          'Planned for Phase 3+',
          'Sales summaries, GST tax reports, and exportable analytics will be added after billing & payments.',
          Icons.bar_chart_rounded,
        ),
      _ => (
          'Upcoming Module',
          'Future Phase',
          'This module is intentionally deferred beyond Phase 1.',
          Icons.extension_outlined,
        ),
    };

    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon,
                    size: 48,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  StatusBadge(label: phaseLabel, tone: StatusTone.info),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    title,
                    style: textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    description,
                    style: textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  OutlinedButton.icon(
                    onPressed: () => context.go('/dashboard'),
                    icon: const Icon(Icons.arrow_back_rounded),
                    label: const Text('Back to Dashboard'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
