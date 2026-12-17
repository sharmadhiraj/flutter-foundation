import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../../widgets/centered_content.dart';

class LocalizationScreen extends StatelessWidget {
  const LocalizationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text("Localization")),
      body: CenteredContent(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(l10n.localizationGreeting("Dhiraj")),
            Text(l10n.localizationItems(0)),
            Text(l10n.localizationItems(1)),
            Text(l10n.localizationItems(7)),
            Text(l10n.localizationToday(DateTime.now())),
            const SizedBox(height: 16),
            const Text(
              "Change the language in Settings. Add a language by "
              "adding lib/l10n/app_<code>.arb.",
            ),
          ],
        ),
      ),
    );
  }
}
