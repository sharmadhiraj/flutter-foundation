import 'dart:convert';

import 'package:flutter_foundation/data/api_client.dart';
import 'package:flutter_foundation/data/api_exception.dart';
import 'package:flutter_foundation/data/auth_session.dart';
import 'package:flutter_foundation/data/key_value_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

class _FakeSession implements AuthSession {
  String token = "old";
  int refreshCount = 0;

  @override
  Future<String?> accessToken() async => token;

  @override
  Future<bool> refresh() async {
    refreshCount++;
    token = "new";
    return true;
  }
}

http.Response _json(Object body, [int status = 200]) {
  return http.Response(
    jsonEncode(body),
    status,
    headers: {"content-type": "application/json"},
  );
}

void main() {
  test("decodes a JSON response", () async {
    final api = ApiClient(
      baseUrl: "https://x.test",
      httpClient: MockClient((_) async => _json({"a": 1})),
    );
    expect(await api.getJson("/p"), {"a": 1});
  });

  test("retries a GET once on a server error", () async {
    var calls = 0;
    final api = ApiClient(
      baseUrl: "https://x.test",
      httpClient: MockClient(
        (_) async => ++calls == 1
            ? _json({"message": "boom"}, 503)
            : _json({"ok": true}),
      ),
    );
    expect(await api.getJson("/p"), {"ok": true});
    expect(calls, 2);
  });

  test("does not retry a client error and maps the message", () async {
    var calls = 0;
    final api = ApiClient(
      baseUrl: "https://x.test",
      httpClient: MockClient((_) async {
        calls++;
        return _json({"message": "Not found"}, 404);
      }),
    );
    await expectLater(
      api.getJson("/p"),
      throwsA(
        isA<ApiException>().having((e) => e.message, "message", "Not found"),
      ),
    );
    expect(calls, 1);
  });

  test("refreshes the token once on 401 and replays the request", () async {
    final session = _FakeSession();
    final seen = <String?>[];
    final api = ApiClient(
      baseUrl: "https://x.test",
      auth: session,
      httpClient: MockClient((request) async {
        seen.add(request.headers["Authorization"]);
        return request.headers["Authorization"] == "Bearer new"
            ? _json({"ok": 1})
            : _json({}, 401);
      }),
    );
    expect(await api.getJson("/me"), {"ok": 1});
    expect(seen, ["Bearer old", "Bearer new"]);
    expect(session.refreshCount, 1);
  });

  test("serves the cached response when offline", () async {
    final store = MemoryKeyValueStore();
    var online = true;
    final api = ApiClient(
      baseUrl: "https://x.test",
      cache: store,
      httpClient: MockClient((_) async {
        if (!online) throw http.ClientException("offline");
        return _json({"v": 1});
      }),
    );
    await api.getJson("/p", useCache: true);
    online = false;
    expect(await api.getJson("/p", useCache: true), {"v": 1});
    await expectLater(api.getJson("/p"), throwsA(isA<ApiException>()));
  });

  test("user messages are friendly", () {
    expect(
      const ApiException(message: "x", isNetworkError: true).userMessage,
      contains("connection"),
    );
    expect(userMessageFor(StateError("x")), "Something went wrong.");
  });
}
