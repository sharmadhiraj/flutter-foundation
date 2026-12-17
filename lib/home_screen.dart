import 'package:material_ui/material_ui.dart';

import 'app_services.dart';
import 'features/catalog.dart';
import 'features/feature_entry.dart';
import 'widgets/centered_content.dart';
import 'widgets/credit_footer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({required this.services, super.key});

  final AppServices services;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Flutter Foundation")),
      body: CenteredContent(
        child: CustomScrollView(
          slivers: [
            SliverList.list(
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Text(
                    "Pick a feature to see it working. Each one is a folder you can copy.",
                  ),
                ),
                for (final entry in featureCatalog) _buildTile(context, entry),
              ],
            ),
            const SliverFillRemaining(
              hasScrollBody: false,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: CreditFooter(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTile(BuildContext context, FeatureEntry entry) {
    return Semantics(
      button: true,
      label: "Open ${entry.title}",
      excludeSemantics: true,
      child: ListTile(
        leading: Icon(entry.icon),
        title: Text(entry.title),
        subtitle: Text(entry.description),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute<void>(builder: (_) => entry.builder(services)),
        ),
      ),
    );
  }
}
