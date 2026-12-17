class ApiException implements Exception {
  const ApiException({
    required this.message,
    this.statusCode,
    this.isNetworkError = false,
  });

  final String message;
  final int? statusCode;
  final bool isNetworkError;

  bool get isUnauthorized => statusCode == 401;

  bool get isRetryable =>
      isNetworkError || (statusCode != null && statusCode! >= 500);

  String get userMessage {
    if (isNetworkError) return "No connection. Check your internet and retry.";
    if (isUnauthorized) return "Your session expired. Please sign in again.";
    if (statusCode != null && statusCode! >= 500) {
      return "The server had a problem. Try again in a moment.";
    }
    return message;
  }

  @override
  String toString() => "ApiException($statusCode): $message";
}

String userMessageFor(Object error) {
  return error is ApiException ? error.userMessage : "Something went wrong.";
}
