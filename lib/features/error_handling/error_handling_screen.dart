import 'package:material_ui/material_ui.dart';

import '../../widgets/centered_content.dart';
import 'analytics.dart';
import 'app_logger.dart';

class ErrorHandlingScreen extends StatelessWidget {
  const ErrorHandlingScreen({required this.analytics, super.key});

  final Analytics analytics;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Error handling")),
      body: CenteredContent(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildActions(),
            const SizedBox(height: 16),
            Text("Recent log", style: Theme.of(context).textTheme.titleMedium),
            _buildLog(),
          ],
        ),
      ),
    );
  }

  Widget _buildActions() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        Semantics(
          button: true,
          label: "Throw uncaught error",
          child: FilledButton(
            onPressed: () => Future<void>.error(StateError("Demo async error")),
            child: const Text("Throw error"),
          ),
        ),
        Semantics(
          button: true,
          label: "Track analytics event",
          child: OutlinedButton(
            onPressed: () =>
                analytics.track("demo_tapped", {"screen": "errors"}),
            child: const Text("Track event"),
          ),
        ),
      ],
    );
  }

  Widget _buildLog() {
    return ValueListenableBuilder<List<String>>(
      valueListenable: AppLogger.recent,
      builder: (context, lines, _) {
        if (lines.isEmpty) return const Text("Nothing logged yet.");
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [for (final line in lines) Text(line)],
        );
      },
    );
  }
}
