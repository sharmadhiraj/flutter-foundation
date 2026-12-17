import 'package:material_ui/material_ui.dart';

import '../../config/app_config.dart';
import '../../data/api_client.dart';
import '../../data/api_exception.dart';
import '../../data/key_value_store.dart';
import '../../widgets/centered_content.dart';
import 'token_session.dart';
import 'token_store.dart';

class AuthTokensScreen extends StatefulWidget {
  const AuthTokensScreen({
    required this.config,
    required this.store,
    super.key,
  });

  final AppConfig config;
  final KeyValueStore store;

  @override
  State<AuthTokensScreen> createState() => _AuthTokensScreenState();
}

class _AuthTokensScreenState extends State<AuthTokensScreen> {
  late final TokenStore _tokens = TokenStore(widget.store);
  late final ApiClient _publicApi = ApiClient(
    baseUrl: widget.config.apiBaseUrl,
  );
  late final ApiClient _api = ApiClient(
    baseUrl: widget.config.apiBaseUrl,
    auth: TokenSession(tokens: _tokens, refreshCall: _refreshTokens),
  );
  String _status = "Signed out";

  Future<({String access, String refresh})> _refreshTokens(String token) async {
    final dynamic json = await _publicApi.postJson(
      "/auth/refresh",
      body: {"refreshToken": token},
    );
    final map = json as Map<String, dynamic>;
    return (
      access: map["accessToken"] as String,
      refresh: map["refreshToken"] as String,
    );
  }

  Future<void> _signIn() => _run(() async {
    final dynamic json = await _publicApi.postJson(
      "/auth/login",
      body: {"username": "emilys", "password": "emilyspass"},
    );
    final map = json as Map<String, dynamic>;
    await _tokens.save(
      access: map["accessToken"] as String,
      refresh: map["refreshToken"] as String,
    );
    return "Signed in as ${map["firstName"]}";
  });

  Future<void> _loadProfile() => _run(() async {
    final json = await _api.getJson("/auth/me") as Map<String, dynamic>;
    return "Profile: ${json["firstName"]} ${json["lastName"]} (${json["email"]})";
  });

  Future<void> _expireAccessToken() async {
    await _tokens.save(access: "expired", refresh: _tokens.refreshToken ?? "");
    setState(
      () => _status =
          "Access token expired. Load the profile to see a silent refresh.",
    );
  }

  Future<void> _signOut() async {
    await _tokens.clear();
    setState(() => _status = "Signed out");
  }

  Future<void> _run(Future<String> Function() action) async {
    try {
      final String status = await action();
      if (mounted) setState(() => _status = status);
    } on ApiException catch (error) {
      if (mounted) setState(() => _status = error.userMessage);
    }
  }

  @override
  void dispose() {
    _api.close();
    _publicApi.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Auth tokens")),
      body: CenteredContent(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(_status),
            const SizedBox(height: 16),
            _buildActions(),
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
        _action("Sign in", _signIn),
        _action("Load profile", _loadProfile),
        _action("Expire access token", _expireAccessToken),
        _action("Sign out", _signOut),
      ],
    );
  }

  Widget _action(String label, VoidCallback onPressed) {
    return Semantics(
      button: true,
      label: label,
      child: FilledButton.tonal(onPressed: onPressed, child: Text(label)),
    );
  }
}
