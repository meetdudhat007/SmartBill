import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:smartbill_app/core/widgets/adaptive_shell.dart';
import 'package:smartbill_app/features/authentication/domain/auth_models.dart';
import 'package:smartbill_app/features/authentication/presentation/auth_controller.dart';
import 'package:smartbill_app/features/authentication/presentation/login_screen.dart';
import 'package:smartbill_app/features/authentication/presentation/register_screen.dart';
import 'package:smartbill_app/features/business_profile/presentation/business_controller.dart';
import 'package:smartbill_app/features/business_profile/presentation/business_profile_screen.dart';
import 'package:smartbill_app/features/business_profile/presentation/business_setup_screen.dart';
import 'package:smartbill_app/features/catalog/presentation/catalog_detail_screen.dart';
import 'package:smartbill_app/features/catalog/presentation/catalog_form_screen.dart';
import 'package:smartbill_app/features/catalog/presentation/catalog_list_screen.dart';
import 'package:smartbill_app/features/customers/presentation/customer_detail_screen.dart';
import 'package:smartbill_app/features/customers/presentation/customer_form_screen.dart';
import 'package:smartbill_app/features/customers/presentation/customer_list_screen.dart';
import 'package:smartbill_app/features/dashboard/presentation/dashboard_screen.dart';
import 'package:smartbill_app/features/dashboard/presentation/placeholder_module_screen.dart';
import 'package:smartbill_app/features/settings/presentation/settings_screen.dart';
import 'package:smartbill_app/features/splash/presentation/splash_screen.dart';

class RouterRefreshNotifier extends ChangeNotifier {
  RouterRefreshNotifier(Ref ref) {
    ref.listen<AuthState>(
      authControllerProvider,
      (_, __) => notifyListeners(),
    );
    ref.listen<BusinessState>(
      businessControllerProvider,
      (_, __) => notifyListeners(),
    );
  }
}

final routerProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = RouterRefreshNotifier(ref);
  ref.onDispose(refreshNotifier.dispose);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final authState = ref.read(authControllerProvider);
      final location = state.matchedLocation;

      if (location == '/splash') {
        return null;
      }

      if (authState.status == AuthStatus.initializing) {
        return '/splash';
      }

      final isAuthPage = location == '/login' || location == '/register';
      if (!authState.isAuthenticated) {
        return isAuthPage ? null : '/login';
      }

      if (isAuthPage) {
        final hasBusiness = ref.read(businessControllerProvider).hasProfile ||
            (authState.user?.hasBusinessProfile ?? false);
        return hasBusiness ? '/dashboard' : '/business-setup';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/business-setup',
        builder: (context, state) => const BusinessSetupScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          final businessName =
              ref.watch(businessControllerProvider).profile?.businessName;
          return AdaptiveShell(
            currentLocation: state.matchedLocation,
            businessName: businessName,
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: '/business-profile',
            builder: (context, state) => const BusinessProfileScreen(),
          ),
          GoRoute(
            path: '/customers',
            builder: (context, state) => const CustomerListScreen(),
          ),
          GoRoute(
            path: '/customers/new',
            builder: (context, state) => const CustomerFormScreen(),
          ),
          GoRoute(
            path: '/customers/:customerId',
            builder: (context, state) => CustomerDetailScreen(
              customerId: state.pathParameters['customerId']!,
            ),
          ),
          GoRoute(
            path: '/customers/:customerId/edit',
            builder: (context, state) => CustomerFormScreen(
              customerId: state.pathParameters['customerId'],
            ),
          ),
          GoRoute(
            path: '/catalog',
            builder: (context, state) => const CatalogListScreen(),
          ),
          GoRoute(
            path: '/catalog/new',
            builder: (context, state) => const CatalogFormScreen(),
          ),
          GoRoute(
            path: '/catalog/:itemId',
            builder: (context, state) => CatalogDetailScreen(
              itemId: state.pathParameters['itemId']!,
            ),
          ),
          GoRoute(
            path: '/catalog/:itemId/edit',
            builder: (context, state) => CatalogFormScreen(
              itemId: state.pathParameters['itemId'],
            ),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
          GoRoute(
            path: '/modules/:moduleKey',
            builder: (context, state) {
              final moduleKey = state.pathParameters['moduleKey'] ?? 'unknown';
              return PlaceholderModuleScreen(moduleKey: moduleKey);
            },
          ),
        ],
      ),
    ],
  );
});
