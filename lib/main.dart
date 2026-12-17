import 'package:flutter/widgets.dart';

import 'app.dart';
import 'app_services.dart';
import 'features/error_handling/error_catcher.dart';
import 'features/startup/startup_gate.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  ErrorCatcher.install();
  runApp(
    StartupGate<AppServices>(
      load: AppServices.create,
      builder: (services) => App(services: services),
    ),
  );
}
