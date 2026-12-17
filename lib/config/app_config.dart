enum AppEnvironment { dev, staging, prod }

class AppConfig {
  const AppConfig({required this.environment, required this.apiBaseUrl});

  factory AppConfig.fromEnvironment() {
    const name = String.fromEnvironment("ENV", defaultValue: "dev");
    const overrideUrl = String.fromEnvironment("API_BASE_URL");
    final AppEnvironment environment = AppEnvironment.values.firstWhere(
      (e) => e.name == name,
      orElse: () => AppEnvironment.dev,
    );
    return AppConfig(
      environment: environment,
      apiBaseUrl: overrideUrl.isEmpty ? _defaultUrl(environment) : overrideUrl,
    );
  }

  final AppEnvironment environment;
  final String apiBaseUrl;

  static String _defaultUrl(AppEnvironment environment) {
    return switch (environment) {
      AppEnvironment.dev => "https://dummyjson.com",
      AppEnvironment.staging => "https://dummyjson.com",
      AppEnvironment.prod => "https://dummyjson.com",
    };
  }
}
