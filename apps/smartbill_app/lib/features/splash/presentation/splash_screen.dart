import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:smartbill_app/core/database/database_provider.dart';
import 'package:smartbill_app/core/services/device_identity_service.dart';
import 'package:smartbill_app/core/theme/app_theme.dart';
import 'package:smartbill_app/core/theme/app_tokens.dart';
import 'package:smartbill_app/core/theme/theme_provider.dart';
import 'package:smartbill_app/core/widgets/smartbill_logo.dart';
import 'package:smartbill_app/features/authentication/domain/auth_models.dart';
import 'package:smartbill_app/features/authentication/presentation/auth_controller.dart';
import 'package:smartbill_app/features/business_profile/presentation/business_controller.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  String? _initError;
  String _statusMessage = 'Initializing SmartBill...';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeApp();
    });
  }

  Future<void> _initializeApp() async {
    setState(() {
      _initError = null;
      _statusMessage = 'Loading preferences & local database...';
    });

    try {
      await ref.read(themeModeProvider.notifier).loadSavedThemeMode();
      await ref.read(appDatabaseProvider).getRecordedSchemaVersion();
      await ref.read(deviceIdentityServiceProvider).getOrCreateIdentity();

      if (!mounted) return;
      setState(() {
        _statusMessage = 'Checking owner session...';
      });

      await ref.read(authControllerProvider.notifier).checkSession();
      if (!mounted) return;

      final authState = ref.read(authControllerProvider);
      if (authState.status == AuthStatus.error) {
        setState(() {
          _initError = authState.errorMessage ?? 'Initialization failed.';
        });
        return;
      }

      if (!authState.isAuthenticated) {
        context.go('/login');
        return;
      }

      setState(() {
        _statusMessage = 'Loading business profile...';
      });
      await ref
          .read(businessControllerProvider.notifier)
          .loadBusinessProfile(syncFromServer: !authState.isOfflineMode);
      if (!mounted) return;

      final hasBusiness = ref.read(businessControllerProvider).hasProfile;
      context.go(hasBusiness ? '/dashboard' : '/business-setup');
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _initError = 'Startup failed: $error';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(appConfigProvider);
    final colors = context.sbColors;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SmartBillLogo(iconSize: 44),
                const SizedBox(height: AppSpacing.lg),
                if (_initError == null) ...[
                  const SizedBox(
                    width: 28,
                    height: 28,
                    child: CircularProgressIndicator(strokeWidth: 2.5),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    _statusMessage,
                    textAlign: TextAlign.center,
                    style: textTheme.bodyMedium,
                  ),
                ] else ...[
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: colors.errorContainer,
                      borderRadius: BorderRadius.circular(AppRadii.sm),
                      border: Border.all(color: colors.error),
                    ),
                    child: Text(
                      _initError!,
                      textAlign: TextAlign.center,
                      style: textTheme.bodySmall?.copyWith(color: colors.error),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  FilledButton.icon(
                    onPressed: _initializeApp,
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Retry Initialization'),
                  ),
                ],
                const SizedBox(height: AppSpacing.xl),
                Text(
                  'v${config.appVersion} • ${config.environment.name}',
                  style: textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
