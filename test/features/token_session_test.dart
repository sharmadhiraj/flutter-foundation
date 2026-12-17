import 'package:flutter_foundation/data/key_value_store.dart';
import 'package:flutter_foundation/features/auth_tokens/token_session.dart';
import 'package:flutter_foundation/features/auth_tokens/token_store.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test("many simultaneous refreshes call the server once", () async {
    final tokens = TokenStore(MemoryKeyValueStore());
    await tokens.save(access: "a", refresh: "r");
    var calls = 0;
    final session = TokenSession(
      tokens: tokens,
      refreshCall: (_) async {
        calls++;
        await Future<void>.delayed(const Duration(milliseconds: 10));
        return (access: "a2", refresh: "r2");
      },
    );
    final List<bool> results = await Future.wait([
      session.refresh(),
      session.refresh(),
      session.refresh(),
    ]);
    expect(results, [true, true, true]);
    expect(calls, 1);
    expect(tokens.accessToken, "a2");
  });

  test("a failed refresh signs the user out", () async {
    final tokens = TokenStore(MemoryKeyValueStore());
    await tokens.save(access: "a", refresh: "r");
    final session = TokenSession(
      tokens: tokens,
      refreshCall: (_) async => throw Exception("no"),
    );
    expect(await session.refresh(), isFalse);
    expect(tokens.isSignedIn, isFalse);
  });
}
