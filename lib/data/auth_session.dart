abstract interface class AuthSession {
  Future<String?> accessToken();

  /// Returns true when a new access token is ready to use.
  Future<bool> refresh();
}
