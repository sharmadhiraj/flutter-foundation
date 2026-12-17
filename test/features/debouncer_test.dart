import 'package:flutter_foundation/features/search/debouncer.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets("runs only the last action after the pause", (tester) async {
    final debouncer = Debouncer(const Duration(milliseconds: 400));
    final calls = <String>[];
    debouncer.run(() => calls.add("a"));
    await tester.pump(const Duration(milliseconds: 200));
    debouncer.run(() => calls.add("b"));
    await tester.pump(const Duration(milliseconds: 399));
    expect(calls, isEmpty);
    await tester.pump(const Duration(milliseconds: 1));
    expect(calls, ["b"]);
  });
}
