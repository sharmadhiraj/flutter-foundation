import 'package:material_ui/material_ui.dart';

import 'adaptive_shell/adaptive_shell_screen.dart';
import 'auth_tokens/auth_tokens_screen.dart';
import 'error_handling/error_handling_screen.dart';
import 'feature_entry.dart';
import 'localization/localization_screen.dart';
import 'networking/networking_screen.dart';
import 'onboarding/onboarding_demo_screen.dart';
import 'paged_list/paged_list_screen.dart';
import 'search/search_screen.dart';
import 'settings/settings_screen.dart';
import 'tabs_headers/tabs_headers_screen.dart';
import 'ui_components/ui_components_screen.dart';

/// One entry per feature. Delete a feature folder and its entry here.
final List<FeatureEntry> featureCatalog = [
  FeatureEntry(
    title: "Networking",
    description: "ApiClient with timeout, retry and offline cache",
    icon: Icons.cloud_outlined,
    builder: (s) => NetworkingScreen(api: s.api, config: s.config),
  ),
  FeatureEntry(
    title: "Auth tokens",
    description: "Token storage and single-flight refresh on 401",
    icon: Icons.key_outlined,
    builder: (s) => AuthTokensScreen(config: s.config, store: s.store),
  ),
  FeatureEntry(
    title: "Paged list",
    description: "Pagination, pull to refresh and state views",
    icon: Icons.list_alt_outlined,
    builder: (s) => PagedListScreen(api: s.api),
  ),
  FeatureEntry(
    title: "Tabs and sticky headers",
    description: "TabBar with pinned section headers",
    icon: Icons.tab_outlined,
    builder: (_) => const TabsHeadersScreen(),
  ),
  FeatureEntry(
    title: "UI components",
    description: "Inputs, confirm sheet, snackbar, loading, empty, error",
    icon: Icons.widgets_outlined,
    builder: (_) => const UiComponentsScreen(),
  ),
  FeatureEntry(
    title: "Search",
    description: "Debounced search that waits until you stop typing",
    icon: Icons.search,
    builder: (s) => SearchScreen(api: s.api),
  ),
  FeatureEntry(
    title: "Adaptive shell",
    description: "Bottom bar on phones, navigation rail on wide screens",
    icon: Icons.devices_outlined,
    builder: (_) => const AdaptiveShellScreen(),
  ),
  FeatureEntry(
    title: "Settings",
    description: "Theme mode and language, saved on the device",
    icon: Icons.settings_outlined,
    builder: (s) => SettingsScreen(settings: s.settings),
  ),
  FeatureEntry(
    title: "Localization",
    description: "gen-l10n with plurals and dates, English and Spanish",
    icon: Icons.translate_outlined,
    builder: (_) => const LocalizationScreen(),
  ),
  FeatureEntry(
    title: "Onboarding",
    description: "Swipeable intro with a seen flag",
    icon: Icons.slideshow_outlined,
    builder: (s) => OnboardingDemoScreen(store: s.store),
  ),
  FeatureEntry(
    title: "Error handling",
    description: "Global error catcher, logger and analytics interface",
    icon: Icons.bug_report_outlined,
    builder: (s) => ErrorHandlingScreen(analytics: s.analytics),
  ),
];
