abstract final class AppConstants {
  static const String appName = 'SmartBill';
  static const String appTagline = 'Offline-First Billing & Receipt Management';

  // Responsive layout breakpoints (logical pixels)
  static const double compactBreakpoint = 600;
  static const double expandedBreakpoint = 840;
  static const double maxContentWidth = 1240;

  // Preference keys stored in local Drift app_preferences table
  static const String prefThemeMode = 'theme_mode';
  static const String prefLastSyncedAt = 'last_synced_at';

  // Secure storage keys
  static const String keyAccessToken = 'smartbill_access_token';
  static const String keyRefreshToken = 'smartbill_refresh_token';
  static const String keyOwnerUserId = 'smartbill_owner_user_id';
}
