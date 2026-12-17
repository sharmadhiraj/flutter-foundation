import 'package:material_ui/material_ui.dart';

class AppTheme {
  const AppTheme._();

  static const Color seedColor = Colors.teal;

  static ThemeData light() => _build(Brightness.light);

  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: seedColor,
        brightness: brightness,
      ),
      useMaterial3: true,
      listTileTheme: const ListTileThemeData(minVerticalPadding: 8),
    );
  }
}
