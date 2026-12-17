import 'package:flutter/foundation.dart';

class AppLogger {
  const AppLogger._();

  static final ValueNotifier<List<String>> recent = ValueNotifier([]);

  static void info(String message) => _write("INFO", message);

  static void error(Object error, [StackTrace? stackTrace]) {
    _write("ERROR", "$error");
    if (stackTrace != null) {
      debugPrintStack(stackTrace: stackTrace, maxFrames: 5);
    }
  }

  static void _write(String level, String message) {
    final line = "$level  $message";
    debugPrint(line);
    recent.value = [line, ...recent.value].take(30).toList();
  }
}
