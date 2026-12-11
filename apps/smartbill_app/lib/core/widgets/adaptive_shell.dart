import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:smartbill_app/core/constants/app_constants.dart';
import 'package:smartbill_app/core/theme/app_theme.dart';
import 'package:smartbill_app/core/theme/app_tokens.dart';
import 'package:smartbill_app/core/widgets/smartbill_logo.dart';

class NavDestinationItem {
  const NavDestinationItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.route,
    this.isPlaceholder = false,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final String route;
  final bool isPlaceholder;
}

const List<NavDestinationItem> primaryNavDestinations = [
  NavDestinationItem(
    label: 'Dashboard',
    icon: Icons.dashboard_outlined,
    selectedIcon: Icons.dashboard_rounded,
    route: '/dashboard',
  ),
  NavDestinationItem(
    label: 'Bills',
    icon: Icons.receipt_outlined,
    selectedIcon: Icons.receipt_rounded,
    route: '/modules/bills',
    isPlaceholder: true,
  ),
  NavDestinationItem(
    label: 'Customers',
    icon: Icons.people_outline_rounded,
    selectedIcon: Icons.people_rounded,
    route: '/customers',
  ),
  NavDestinationItem(
    label: 'Catalog',
    icon: Icons.inventory_2_outlined,
    selectedIcon: Icons.inventory_2_rounded,
    route: '/catalog',
  ),
  NavDestinationItem(
    label: 'Settings',
    icon: Icons.settings_outlined,
    selectedIcon: Icons.settings_rounded,
    route: '/settings',
  ),
];

class AdaptiveShell extends StatelessWidget {
  const AdaptiveShell({
    super.key,
    required this.currentLocation,
    required this.child,
    this.businessName,
  });

  final String currentLocation;
  final Widget child;
  final String? businessName;

  int get _selectedIndex {
    final index = primaryNavDestinations.indexWhere(
      (item) => currentLocation.startsWith(item.route),
    );
    return index >= 0 ? index : 0;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isExpanded =
            constraints.maxWidth >= AppConstants.expandedBreakpoint;
        if (isExpanded) {
          return _DesktopShell(
            selectedIndex: _selectedIndex,
            businessName: businessName,
            child: child,
          );
        }
        return _MobileShell(
          selectedIndex: _selectedIndex,
          currentLocation: currentLocation,
          businessName: businessName,
          child: child,
        );
      },
    );
  }
}

class _DesktopShell extends StatelessWidget {
  const _DesktopShell({
    required this.selectedIndex,
    required this.child,
    this.businessName,
  });

  final int selectedIndex;
  final Widget child;
  final String? businessName;

  @override
  Widget build(BuildContext context) {
    final colors = context.sbColors;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: Row(
        children: [
          Container(
            width: AppDimensions.sidebarWidth,
            decoration: BoxDecoration(
              color: colors.surface,
              border: Border(
                right: BorderSide(
                  color: colors.border,
                  width: AppDimensions.cardBorderWidth,
                ),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Padding(
                  padding: EdgeInsets.all(AppSpacing.lg),
                  child: SmartBillLogo(),
                ),
                if (businessName != null && businessName!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.md,
                      0,
                      AppSpacing.md,
                      AppSpacing.md,
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(AppRadii.sm),
                      onTap: () => context.go('/business-profile'),
                      child: Container(
                        padding: const EdgeInsets.all(AppSpacing.sm),
                        decoration: BoxDecoration(
                          color: colors.elevatedSurface,
                          borderRadius: BorderRadius.circular(AppRadii.sm),
                          border: Border.all(color: colors.border),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.storefront_outlined,
                              size: 18,
                              color: colorScheme.primary,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Expanded(
                              child: Text(
                                businessName!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.bodyLarge?.copyWith(
                                  fontWeight: AppTypography.semiBold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                const Divider(),
                const SizedBox(height: AppSpacing.sm),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                    ),
                    itemCount: primaryNavDestinations.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(height: AppSpacing.xxs),
                    itemBuilder: (context, index) {
                      final item = primaryNavDestinations[index];
                      final isSelected = index == selectedIndex;
                      return Material(
                        color: isSelected
                            ? colorScheme.primary.withValues(alpha: 0.12)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(AppRadii.sm),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(AppRadii.sm),
                          onTap: () => context.go(item.route),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                              vertical: AppSpacing.sm,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  isSelected ? item.selectedIcon : item.icon,
                                  size: 20,
                                  color: isSelected
                                      ? colorScheme.primary
                                      : colors.secondaryText,
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: Text(
                                    item.label,
                                    style: textTheme.bodyLarge?.copyWith(
                                      color: isSelected
                                          ? colorScheme.primary
                                          : colors.primaryText,
                                      fontWeight: isSelected
                                          ? AppTypography.semiBold
                                          : AppTypography.medium,
                                    ),
                                  ),
                                ),
                                if (item.isPlaceholder)
                                  Text(
                                    'Soon',
                                    style: textTheme.bodySmall?.copyWith(
                                      fontSize: 11,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const Divider(),
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Text(
                    'Phase 1 Foundation',
                    style: textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppConstants.maxContentWidth,
                ),
                child: child,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MobileShell extends StatelessWidget {
  const _MobileShell({
    required this.selectedIndex,
    required this.currentLocation,
    required this.child,
    this.businessName,
  });

  final int selectedIndex;
  final String currentLocation;
  final Widget child;
  final String? businessName;

  String get _currentPageTitle {
    if (currentLocation == '/business-profile') return 'Business Profile';
    if (currentLocation.startsWith('/customers')) return 'Customers';
    if (currentLocation.startsWith('/catalog')) return 'Products & Services';
    if (currentLocation == '/modules/payments') return 'Payments';
    if (currentLocation == '/modules/reports') return 'Reports';
    return primaryNavDestinations[selectedIndex].label;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const SmartBillLogo(compact: true, iconSize: 24),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _currentPageTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  if (businessName != null && businessName!.isNotEmpty)
                    Text(
                      businessName!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          context.go(primaryNavDestinations[index].route);
        },
        destinations: primaryNavDestinations
            .map(
              (item) => NavigationDestination(
                icon: Icon(item.icon),
                selectedIcon: Icon(item.selectedIcon),
                label: item.label,
              ),
            )
            .toList(),
      ),
    );
  }
}
