import 'config/app_config.dart';
import 'data/api_client.dart';
import 'data/key_value_store.dart';
import 'features/error_handling/analytics.dart';
import 'features/settings/settings_store.dart';

class AppServices {
  const AppServices({
    required this.config,
    required this.store,
    required this.api,
    required this.settings,
    required this.analytics,
  });

  static Future<AppServices> create() async {
    final config = AppConfig.fromEnvironment();
    final PreferencesKeyValueStore store =
        await PreferencesKeyValueStore.open();
    return AppServices(
      config: config,
      store: store,
      api: ApiClient(baseUrl: config.apiBaseUrl, cache: store),
      settings: SettingsStore(store),
      analytics: LogAnalytics(),
    );
  }

  final AppConfig config;
  final KeyValueStore store;
  final ApiClient api;
  final SettingsStore settings;
  final Analytics analytics;
}
