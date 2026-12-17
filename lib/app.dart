import 'package:material_ui/material_ui.dart';

import 'app_services.dart';
import 'app_theme.dart';
import 'home_screen.dart';
import 'l10n/app_localizations.dart';

class App extends StatelessWidget {
  const App({required this.services, super.key});

  final AppServices services;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: services.settings,
      builder: (context, _) => MaterialApp(
        onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: services.settings.themeMode,
        locale: services.settings.locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        home: HomeScreen(services: services),
      ),
    );
  }
}
