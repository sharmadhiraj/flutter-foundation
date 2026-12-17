import '../../data/key_value_store.dart';

/// Swap the [KeyValueStore] for a secure one (flutter_secure_storage) in production.
class TokenStore {
  const TokenStore(this._store);

  static const _accessKey = "auth_access_token";
  static const _refreshKey = "auth_refresh_token";

  final KeyValueStore _store;

  String? get accessToken => _store.getString(_accessKey);
  String? get refreshToken => _store.getString(_refreshKey);
  bool get isSignedIn => refreshToken != null;

  Future<void> save({required String access, required String refresh}) async {
    await _store.setString(_accessKey, access);
    await _store.setString(_refreshKey, refresh);
  }

  Future<void> clear() async {
    await _store.remove(_accessKey);
    await _store.remove(_refreshKey);
  }
}
