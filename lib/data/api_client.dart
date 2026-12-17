import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_exception.dart';
import 'auth_session.dart';
import 'key_value_store.dart';

class ApiClient {
  ApiClient({
    required this.baseUrl,
    http.Client? httpClient,
    this.timeout = const Duration(seconds: 15),
    this.auth,
    this.cache,
  }) : _http = httpClient ?? http.Client();

  final String baseUrl;
  final Duration timeout;
  final AuthSession? auth;
  final KeyValueStore? cache;
  final http.Client _http;

  /// With [useCache], a successful response is saved and served when offline.
  Future<dynamic> getJson(
    String path, {
    Map<String, String>? query,
    bool useCache = false,
  }) async {
    final Uri uri = _uri(path, query);
    final cacheKey = "api_cache:$uri";
    try {
      final dynamic body = await _sendWithRetry("GET", uri);
      if (useCache) await cache?.setString(cacheKey, jsonEncode(body));
      return body;
    } on ApiException catch (error) {
      final String? cached = useCache && error.isNetworkError
          ? cache?.getString(cacheKey)
          : null;
      if (cached == null) rethrow;
      return jsonDecode(cached);
    }
  }

  Future<dynamic> postJson(String path, {Object? body}) {
    return _send("POST", _uri(path, null), body: body);
  }

  void close() => _http.close();

  Uri _uri(String path, Map<String, String>? query) {
    return Uri.parse("$baseUrl$path").replace(queryParameters: query);
  }

  Future<dynamic> _sendWithRetry(String method, Uri uri) async {
    try {
      return await _send(method, uri);
    } on ApiException catch (error) {
      if (!error.isRetryable) rethrow;
      return _send(method, uri);
    }
  }

  Future<dynamic> _send(
    String method,
    Uri uri, {
    Object? body,
    bool canRefresh = true,
  }) async {
    final http.Response response = await _request(method, uri, body);
    if (response.statusCode == 401 && canRefresh && auth != null) {
      if (await auth!.refresh()) {
        return _send(method, uri, body: body, canRefresh: false);
      }
    }
    return _decode(response);
  }

  Future<http.Response> _request(String method, Uri uri, Object? body) async {
    final String? token = await auth?.accessToken();
    final headers = {
      "Accept": "application/json",
      if (body != null) "Content-Type": "application/json",
      if (token != null) "Authorization": "Bearer $token",
    };
    try {
      final request = http.Request(method, uri)..headers.addAll(headers);
      if (body != null) request.body = jsonEncode(body);
      final http.StreamedResponse streamed = await _http
          .send(request)
          .timeout(timeout);
      return await http.Response.fromStream(streamed);
    } on TimeoutException {
      throw const ApiException(
        message: "Request timed out",
        isNetworkError: true,
      );
    } on http.ClientException catch (error) {
      throw ApiException(message: error.message, isNetworkError: true);
    }
  }

  dynamic _decode(http.Response response) {
    final String text = utf8.decode(response.bodyBytes);
    final dynamic json = text.isEmpty ? null : jsonDecode(text);
    if (response.statusCode >= 400) {
      final String message =
          json is Map<String, dynamic> && json["message"] is String
          ? json["message"] as String
          : response.reasonPhrase ?? "Request failed";
      throw ApiException(message: message, statusCode: response.statusCode);
    }
    return json;
  }
}
