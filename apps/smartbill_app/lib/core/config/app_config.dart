enum AppEnvironment {
  development,
  production;

  static AppEnvironment fromString(String value) {
    return switch (value.toLowerCase().trim()) {
      'production' || 'prod' => AppEnvironment.production,
      _ => AppEnvironment.development,
    };
  }
}

class AppConfig {
  const AppConfig({
    required this.environment,
    required this.apiBaseUrl,
    required this.appVersion,
    required this.enableDebugLogging,
  });

  final AppEnvironment environment;
  final String apiBaseUrl;
  final String appVersion;
  final bool enableDebugLogging;

  bool get isDevelopment => environment == AppEnvironment.development;
  bool get isProduction => environment == AppEnvironment.production;

  factory AppConfig.fromEnvironment() {
    const envName = String.fromEnvironment(
      'SMARTBILL_ENV',
      defaultValue: 'development',
    );
    const baseUrl = String.fromEnvironment(
      'SMARTBILL_API_BASE_URL',
      defaultValue: 'http://localhost:8000',
    );
    const version = String.fromEnvironment(
      'SMARTBILL_APP_VERSION',
      defaultValue: '0.1.0',
    );
    const debugLog = bool.fromEnvironment(
      'SMARTBILL_DEBUG_LOGGING',
      defaultValue: true,
    );

    final parsedEnv = AppEnvironment.fromString(envName);
    return AppConfig(
      environment: parsedEnv,
      apiBaseUrl: baseUrl,
      appVersion: version,
      enableDebugLogging: parsedEnv == AppEnvironment.development ? debugLog : false,
    );
  }
}
