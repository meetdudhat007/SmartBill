import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:smartbill_app/core/theme/app_theme.dart';
import 'package:smartbill_app/core/theme/app_tokens.dart';
import 'package:smartbill_app/core/widgets/status_badge.dart';
import 'package:smartbill_app/features/authentication/presentation/auth_controller.dart';
import 'package:smartbill_app/features/business_profile/presentation/business_controller.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authState = ref.read(authControllerProvider);
      final businessState = ref.read(businessControllerProvider);
      if (authState.isAuthenticated &&
          (authState.user?.hasBusinessProfile ?? false) &&
          businessState.profile == null &&
          !businessState.isLoading) {
        ref.read(businessControllerProvider.notifier).loadBusinessProfile(
              syncFromServer: !authState.isOfflineMode,
            );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final business = ref.watch(businessControllerProvider).profile;
    final colors = context.sbColors;
    final textTheme = Theme.of(context).textTheme;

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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    business?.businessName ?? 'Dashboard',
                    style: textTheme.headlineSmall,
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    'Welcome, ${authState.user?.fullName ?? 'Owner'}. Phase 1 foundation shell.',
                    style: textTheme.bodyMedium,
                  ),
                ],
              ),
              Wrap(
                spacing: AppSpacing.xs,
                children: [
                  StatusBadge(
                    label: authState.isOfflineMode
                        ? 'Offline Mode (Local DB)'
                        : 'Connected',
                    tone: authState.isOfflineMode
                        ? StatusTone.warning
                        : StatusTone.success,
                    icon: authState.isOfflineMode
                        ? Icons.cloud_off_rounded
                        : Icons.cloud_done_rounded,
                  ),
                  const StatusBadge(
                    label: 'Phase 1 Shell',
                    tone: StatusTone.info,
                    icon: Icons.info_outline_rounded,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 960
                  ? 4
                  : constraints.maxWidth >= 560
                      ? 2
                      : 1;
              const spacing = AppSpacing.md;
              final itemWidth =
                  (constraints.maxWidth - (columns - 1) * spacing) / columns;

              const metrics = [
                _PlaceholderMetricData(
                  title: "Today's Sales",
                  value: '--',
                  subtitle: 'Billing engine arrives in Phase 2',
                  icon: Icons.currency_rupee_rounded,
                ),
                _PlaceholderMetricData(
                  title: 'Total Bills',
                  value: '0',
                  subtitle: 'No invoices created yet',
                  icon: Icons.receipt_long_outlined,
                ),
                _PlaceholderMetricData(
                  title: 'Paid Bills',
                  value: '0',
                  subtitle: 'Payment tracking arrives in Phase 3',
                  icon: Icons.check_circle_outline_rounded,
                ),
                _PlaceholderMetricData(
                  title: 'Outstanding Payments',
                  value: '--',
                  subtitle: 'Receivables tracking in Phase 3',
                  icon: Icons.pending_actions_rounded,
                ),
              ];

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: metrics
                    .map(
                      (m) => SizedBox(
                        width: itemWidth,
                        child: _MetricPlaceholderCard(data: m),
                      ),
                    )
                    .toList(),
              );
            },
          ),
          const SizedBox(height: AppSpacing.lg),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      Text('Quick Actions', style: textTheme.titleLarge),
                      const StatusBadge(
                        label: 'Upcoming Phases',
                        tone: StatusTone.info,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    'Navigation targets below open clearly marked Phase 2+ module placeholders.',
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      _QuickActionButton(
                        icon: Icons.add_box_outlined,
                        label: 'New Bill',
                        onPressed: () => context.go('/modules/bills'),
                      ),
                      _QuickActionButton(
                        icon: Icons.person_add_alt_outlined,
                        label: 'Customers',
                        onPressed: () => context.go('/customers'),
                      ),
                      _QuickActionButton(
                        icon: Icons.inventory_2_outlined,
                        label: 'Catalog',
                        onPressed: () => context.go('/catalog'),
                      ),
                      _QuickActionButton(
                        icon: Icons.payments_outlined,
                        label: 'Payments',
                        onPressed: () => context.go('/modules/payments'),
                      ),
                      _QuickActionButton(
                        icon: Icons.bar_chart_rounded,
                        label: 'Reports',
                        onPressed: () => context.go('/modules/reports'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Recent Bills', style: textTheme.titleLarge),
                  const SizedBox(height: AppSpacing.md),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    decoration: BoxDecoration(
                      color: colors.elevatedSurface,
                      borderRadius: BorderRadius.circular(AppRadii.sm),
                      border: Border.all(color: colors.border),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.receipt_long_outlined,
                          size: 40,
                          color: colors.secondaryText,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          'No recent bills to display',
                          style: textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(
                          'Placeholder empty state — invoice creation, GST calculation, and PDF/thermal printing will be implemented in later phases.',
                          textAlign: TextAlign.center,
                          style: textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlaceholderMetricData {
  const _PlaceholderMetricData({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
}

class _MetricPlaceholderCard extends StatelessWidget {
  const _MetricPlaceholderCard({required this.data});

  final _PlaceholderMetricData data;

  @override
  Widget build(BuildContext context) {
    final colors = context.sbColors;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    data.title,
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: AppTypography.medium,
                    ),
                  ),
                ),
                Icon(data.icon, size: 20, color: colors.secondaryText),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(data.value, style: textTheme.displaySmall),
            const SizedBox(height: AppSpacing.xxs),
            Text(data.subtitle, style: textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      label: Text(label),
    );
  }
}
