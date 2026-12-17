import 'package:flutter/foundation.dart';

import 'app_logger.dart';

/// Routes every uncaught Flutter and async error to [AppLogger].
/// Send them to Crashlytics or Sentry from [report].
class ErrorCatcher {
  const ErrorCatcher._();

  static void install() {
    FlutterError.onError = (details) {
      FlutterError.presentError(details);
      report(details.exception, details.stack);
    };
    PlatformDispatcher.instance.onError = (error, stack) {
      report(error, stack);
      return true;
    };
  }

  static void report(Object error, StackTrace? stackTrace) {
    AppLogger.error(error, stackTrace);
  }
}
