import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:smartbill_app/core/database/database_provider.dart';
import 'package:smartbill_app/core/services/device_identity_service.dart';
import 'package:smartbill_app/core/theme/app_tokens.dart';
import 'package:smartbill_app/core/theme/theme_provider.dart';
import 'package:smartbill_app/core/widgets/status_badge.dart';
import 'package:smartbill_app/features/authentication/presentation/auth_controller.dart';
import 'package:smartbill_app/features/business_profile/presentation/business_controller.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  DeviceIdentity? _deviceIdentity;

  @override
  void initState() {
    super.initState();
    _loadDevice();
  }

  Future<void> _loadDevice() async {
    final identity =
        await ref.read(deviceIdentityServiceProvider).getOrCreateIdentity();
    if (!mounted) return;
    setState(() {
      _deviceIdentity = identity;
    });
  }

  Future<void> _logout() async {
    await ref.read(authControllerProvider.notifier).logout();
    await ref.read(businessControllerProvider.notifier).clearLocal();
    if (!mounted) return;
    context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final authState = ref.watch(authControllerProvider);
    final business = ref.watch(businessControllerProvider).profile;
    final config = ref.watch(appConfigProvider);
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Settings', style: textTheme.headlineSmall),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            'Manage appearance, account session, and device configuration.',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.lg),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Appearance', style: textTheme.titleLarge),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    'Selected theme persists locally across application restarts.',
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  SegmentedButton<ThemeMode>(
                    segments: const [
                      ButtonSegment(
                        value: ThemeMode.system,
                        label: Text('System'),
                        icon: Icon(Icons.brightness_auto_outlined),
                      ),
                      ButtonSegment(
                        value: ThemeMode.light,
                        label: Text('Light'),
                        icon: Icon(Icons.light_mode_outlined),
                      ),
                      ButtonSegment(
                        value: ThemeMode.dark,
                        label: Text('Dark'),
                        icon: Icon(Icons.dark_mode_outlined),
                      ),
                    ],
                    selected: {themeMode},
                    onSelectionChanged: (selected) {
                      ref
                          .read(themeModeProvider.notifier)
                          .setThemeMode(selected.first);
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.xs,
                    children: [
                      Text('Owner Account', style: textTheme.titleLarge),
                      OutlinedButton.icon(
                        onPressed: () => context.go('/business-profile'),
                        icon: const Icon(Icons.edit_outlined, size: 18),
                        label: const Text('Edit Business'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _InfoRow(
                    label: 'Owner Name',
                    value: authState.user?.fullName ?? '-',
                  ),
                  _InfoRow(
                    label: 'Email',
                    value: authState.user?.email ?? '-',
                  ),
                  _InfoRow(
                    label: 'Business',
                    value: business?.businessName ?? 'Not configured',
                  ),
                  _InfoRow(
                    label: 'GSTIN',
                    value: (business?.gstin?.isNotEmpty ?? false)
                        ? business!.gstin!
                        : 'Not set',
                  ),
                  const SizedBox(height: AppSpacing.md),
                  OutlinedButton.icon(
                    onPressed: authState.isSubmitting ? null : _logout,
                    icon: const Icon(Icons.logout_rounded),
                    label: const Text('Sign Out'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Device & Application', style: textTheme.titleLarge),
                  const SizedBox(height: AppSpacing.md),
                  _InfoRow(
                    label: 'App Version',
                    value: '${config.appVersion} (${config.environment.name})',
                  ),
                  _InfoRow(
                    label: 'Backend URL',
                    value: config.apiBaseUrl,
                  ),
                  _InfoRow(
                    label: 'Device Name',
                    value: _deviceIdentity?.deviceName ?? 'Loading...',
                  ),
                  _InfoRow(
                    label: 'Platform',
                    value: _deviceIdentity?.platform ?? '-',
                  ),
                  _InfoRow(
                    label: 'Device UUID',
                    value: _deviceIdentity?.deviceUuid ?? '-',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.xs,
                    children: [
                      Text('Future Settings', style: textTheme.titleLarge),
                      const StatusBadge(
                        label: 'Planned Phases',
                        tone: StatusTone.info,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.sync_outlined),
                    title: Text('Automatic Sync & Cloud Backup'),
                    subtitle: Text('Offline queue sync & cloud restore (Phase 5)'),
                  ),
                  const Divider(),
                  const ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.print_outlined),
                    title: Text('A4 & Thermal Printer Configuration'),
                    subtitle: Text('Printer pairing & existing receipt template (Phase 4)'),
                  ),
                  const Divider(),
                  const ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.system_update_outlined),
                    title: Text('In-App Application Updates'),
                    subtitle: Text('Version notifications & release channel (Later phase)'),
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

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxs + 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(label, style: textTheme.bodyMedium),
          ),
          Expanded(
            child: Text(
              value,
              style: textTheme.bodyLarge?.copyWith(
                fontWeight: AppTypography.medium,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
