import '../../data/auth_session.dart';
import 'token_store.dart';

typedef TokenRefreshCall =
    Future<({String access, String refresh})> Function(String refreshToken);

/// Refreshes once however many requests get a 401 at the same time.
class TokenSession implements AuthSession {
  TokenSession({required this.tokens, required this.refreshCall});

  final TokenStore tokens;
  final TokenRefreshCall refreshCall;
  Future<bool>? _refreshing;

  @override
  Future<String?> accessToken() async => tokens.accessToken;

  @override
  Future<bool> refresh() =>
      _refreshing ??= _refreshOnce().whenComplete(() => _refreshing = null);

  Future<bool> _refreshOnce() async {
    final String? refreshToken = tokens.refreshToken;
    if (refreshToken == null) return false;
    try {
      final ({String access, String refresh}) pair = await refreshCall(
        refreshToken,
      );
      await tokens.save(access: pair.access, refresh: pair.refresh);
      return true;
    } on Exception {
      await tokens.clear();
      return false;
    }
  }
}
