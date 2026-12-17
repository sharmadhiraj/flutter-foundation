import 'package:material_ui/material_ui.dart';

import '../../data/key_value_store.dart';
import 'onboarding_page.dart';
import 'onboarding_screen.dart';
import 'onboarding_store.dart';

class OnboardingDemoScreen extends StatelessWidget {
  const OnboardingDemoScreen({required this.store, super.key});

  final KeyValueStore store;

  static const _pages = [
    OnboardingPage(
      title: "Pick a feature",
      description: "Every feature is a folder you can copy.",
    ),
    OnboardingPage(
      title: "Plug it in",
      description: "Features import only data/ and widgets/.",
    ),
    OnboardingPage(
      title: "Ship",
      description: "All six platforms build in CI.",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final onboarding = OnboardingStore(store);
    return OnboardingScreen(
      pages: _pages,
      onFinished: () {
        onboarding.markSeen();
        Navigator.pop(context);
      },
    );
  }
}
