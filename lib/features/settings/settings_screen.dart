import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../../widgets/centered_content.dart';
import 'settings_store.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({required this.settings, super.key});

  final SettingsStore settings;

  static const _languageNames = {"en": "English", "es": "Español"};

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: CenteredContent(
        child: ListenableBuilder(
          listenable: settings,
          builder: (context, _) => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildHeading(context, l10n.themeSection),
              _buildThemePicker(l10n),
              const SizedBox(height: 24),
              _buildHeading(context, l10n.languageSection),
              _buildLanguagePicker(l10n),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeading(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: Theme.of(context).textTheme.titleMedium),
    );
  }

  Widget _buildThemePicker(AppLocalizations l10n) {
    return SegmentedButton<ThemeMode>(
      showSelectedIcon: false,
      segments: [
        ButtonSegment(value: ThemeMode.system, label: Text(l10n.themeSystem)),
        ButtonSegment(value: ThemeMode.light, label: Text(l10n.themeLight)),
        ButtonSegment(value: ThemeMode.dark, label: Text(l10n.themeDark)),
      ],
      selected: {settings.themeMode},
      onSelectionChanged: (selection) => settings.setThemeMode(selection.first),
    );
  }

  Widget _buildLanguagePicker(AppLocalizations l10n) {
    return RadioGroup<Locale?>(
      groupValue: settings.locale,
      onChanged: settings.setLocale,
      child: Column(
        children: [
          RadioListTile<Locale?>(value: null, title: Text(l10n.languageSystem)),
          for (final locale in AppLocalizations.supportedLocales)
            RadioListTile<Locale?>(
              value: locale,
              title: Text(
                _languageNames[locale.languageCode] ?? locale.languageCode,
              ),
            ),
        ],
      ),
    );
  }
}
