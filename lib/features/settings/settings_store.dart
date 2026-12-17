import 'package:material_ui/material_ui.dart';

import '../../data/key_value_store.dart';

class SettingsStore extends ChangeNotifier {
  SettingsStore(this._store)
    : _themeMode = ThemeMode.values.firstWhere(
        (mode) => mode.name == _store.getString(_themeKey),
        orElse: () => ThemeMode.system,
      ),
      _locale = _readLocale(_store);

  static const _themeKey = "settings_theme_mode";
  static const _localeKey = "settings_locale";

  final KeyValueStore _store;
  ThemeMode _themeMode;
  Locale? _locale;

  ThemeMode get themeMode => _themeMode;

  /// Null means follow the system language.
  Locale? get locale => _locale;

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();
    await _store.setString(_themeKey, mode.name);
  }

  Future<void> setLocale(Locale? locale) async {
    _locale = locale;
    notifyListeners();
    if (locale == null) {
      await _store.remove(_localeKey);
    } else {
      await _store.setString(_localeKey, locale.languageCode);
    }
  }

  static Locale? _readLocale(KeyValueStore store) {
    final String? code = store.getString(_localeKey);
    return code == null ? null : Locale(code);
  }
}
