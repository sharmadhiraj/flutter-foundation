import 'package:material_ui/material_ui.dart';

import '../app_services.dart';

class FeatureEntry {
  const FeatureEntry({
    required this.title,
    required this.description,
    required this.icon,
    required this.builder,
  });

  final String title;
  final String description;
  final IconData icon;
  final Widget Function(AppServices services) builder;
}
