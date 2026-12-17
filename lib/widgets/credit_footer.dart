import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class CreditFooter extends StatelessWidget {
  const CreditFooter({super.key});

  static final Uri _repositoryUrl = Uri.parse(
    "https://github.com/sharmadhiraj/flutter-foundation",
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        children: [
          Text(
            "Made by Dhiraj Sharma",
            style: Theme.of(context).textTheme.bodySmall,
          ),
          Semantics(
            button: true,
            label: "Open the source code on GitHub",
            excludeSemantics: true,
            child: TextButton(
              onPressed: () => launchUrl(_repositoryUrl),
              child: const Text("Source on GitHub"),
            ),
          ),
        ],
      ),
    );
  }
}
