import 'app_logger.dart';

abstract interface class Analytics {
  void track(String event, [Map<String, Object?> properties = const {}]);
}

/// Replace with Firebase, PostHog or similar: see docs/guide.md.
class LogAnalytics implements Analytics {
  @override
  void track(String event, [Map<String, Object?> properties = const {}]) {
    AppLogger.info("event $event $properties");
  }
}
