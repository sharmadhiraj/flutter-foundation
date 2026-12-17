import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_foundation/app.dart';
import 'package:flutter_foundation/app_services.dart';
import 'package:flutter_foundation/config/app_config.dart';
import 'package:flutter_foundation/data/api_client.dart';
import 'package:flutter_foundation/data/key_value_store.dart';
import 'package:flutter_foundation/features/catalog.dart';
import 'package:flutter_foundation/features/error_handling/analytics.dart';
import 'package:flutter_foundation/features/settings/settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

AppServices _services() {
  final store = MemoryKeyValueStore();
  const config = AppConfig(
    environment: AppEnvironment.dev,
    apiBaseUrl: "https://x.test",
  );
  final client = MockClient((request) async {
    final Map<String, Object> body = request.url.path == "/products"
        ? {
            "products": [
              {"title": "Phone", "category": "tech", "price": 9.5},
            ],
          }
        : {"quote": "Stay curious", "author": "Someone"};
    return http.Response(jsonEncode(body), 200);
  });
  return AppServices(
    config: config,
    store: store,
    api: ApiClient(baseUrl: config.apiBaseUrl, httpClient: client),
    settings: SettingsStore(store),
    analytics: LogAnalytics(),
  );
}

void main() {
  testWidgets("every feature opens at 320x640 and 1.5x text without overflow", (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    final AppServices services = _services();

    for (var index = 0; index < featureCatalog.length; index++) {
      await tester.pumpWidget(App(key: ValueKey(index), services: services));
      await tester.pumpAndSettle();
      final String title = featureCatalog[index].title;
      await tester.scrollUntilVisible(
        find.text(title),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(find.text(title));
      await tester.pumpAndSettle();
      await tester.tap(find.text(title));
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.takeException(), isNull, reason: title);
    }
  });

  testWidgets("settings changes the theme mode", (tester) async {
    final AppServices services = _services();
    await tester.pumpWidget(App(services: services));
    await services.settings.setThemeMode(ThemeMode.dark);
    await tester.pump();
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );
  });

  testWidgets("the footer sits at the bottom of a tall window", (tester) async {
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(App(services: _services()));
    await tester.pumpAndSettle();
    final double footerBottom = tester
        .getBottomLeft(find.text("Source on GitHub"))
        .dy;
    expect(footerBottom, greaterThan(3000 - 80));
  });
}
