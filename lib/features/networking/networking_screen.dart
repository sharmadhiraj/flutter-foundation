import 'package:material_ui/material_ui.dart';

import '../../config/app_config.dart';
import '../../data/api_client.dart';
import '../../data/api_exception.dart';
import '../../widgets/centered_content.dart';
import '../../widgets/state_view.dart';
import 'quote.dart';

class NetworkingScreen extends StatefulWidget {
  const NetworkingScreen({required this.api, required this.config, super.key});

  final ApiClient api;
  final AppConfig config;

  @override
  State<NetworkingScreen> createState() => _NetworkingScreenState();
}

class _NetworkingScreenState extends State<NetworkingScreen> {
  late Future<Quote> _quote = _loadQuote();

  Future<Quote> _loadQuote() async {
    final dynamic json = await widget.api.getJson("/quotes/random");
    return Quote.fromJson(json as Map<String, dynamic>);
  }

  void _reload() => setState(() => _quote = _loadQuote());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Networking")),
      body: CenteredContent(
        child: FutureBuilder<Quote>(
          future: _quote,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return StateView.error(
                message: userMessageFor(snapshot.error!),
                onRetry: _reload,
              );
            }
            if (!snapshot.hasData) return const StateView.loading();
            return _buildQuote(snapshot.requireData);
          },
        ),
      ),
    );
  }

  Widget _buildQuote(Quote quote) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(quote.text, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        Text("- ${quote.author}"),
        const SizedBox(height: 24),
        Text("Environment: ${widget.config.environment.name}"),
        Text("Base URL: ${widget.config.apiBaseUrl}"),
        const SizedBox(height: 16),
        Semantics(
          button: true,
          label: "New quote",
          child: FilledButton(
            onPressed: _reload,
            child: const Text("New quote"),
          ),
        ),
      ],
    );
  }
}
