# Guide

## Principles

- Use plain Flutter first. A package only when it saves real work.
- One folder per feature. A feature imports `data/`, `widgets/` and `l10n/`, never another feature.
  `test/features/feature_isolation_test.dart` enforces it.
- State is a `ChangeNotifier` shown with `ListenableBuilder`. No code generation.
- Dependencies are passed in through constructors. `AppServices` (in `lib/app_services.dart`) builds them once.
- Every screen holds at 320 dp wide and 1.5x text. `test/features/feature_screens_test.dart` checks it.

## Add a feature

1. Create `lib/features/notes/` with `notes_screen.dart` (and a store or model if needed).
2. Take what it needs through the constructor: `NotesScreen({required this.api, super.key})`.
3. Add one `FeatureEntry` to `lib/features/catalog.dart`. Delete the catalog and `HomeScreen` when you build
   your own home.
4. Add a smoke test next to the others.
5. Building your own home screen? Delete `HomeScreen`, the catalog and `widgets/credit_footer.dart`. The footer is
   the only user of `url_launcher`, so remove that package too.

## Environments

`AppConfig` reads two compile-time values:

```sh
flutter run --dart-define=ENV=staging
flutter run --dart-define=API_BASE_URL=https://api.example.com
```

Set the real URLs per environment in `AppConfig._defaultUrl`.

## Auth tokens

`TokenStore` keeps tokens in `KeyValueStore` (shared preferences), which is not encrypted. For production, make
a `KeyValueStore` backed by `flutter_secure_storage` and pass it to `TokenStore`. Nothing else changes.
In your app, create one `ApiClient` with `auth: TokenSession(...)` in `AppServices`. The demo screen builds its own
so the feature stays a single folder.

## Recipes (not included, they need accounts or native setup)

| Need | Add | Notes |
|---|---|---|
| Crash reports, analytics | `firebase_core`, `firebase_crashlytics`, `firebase_analytics`, then `flutterfire configure` | Send errors from `ErrorCatcher.report`; implement `Analytics`. Firebase has no Linux support. |
| Push notifications | `firebase_messaging` | Needs APNs key on iOS and a service worker on web. |
| Maps and location | `google_maps_flutter` and `geolocator` | Needs an API key per platform. |
| Deep links | Platform setup, then `MaterialApp.onGenerateRoute` | Flutter delivers the link as the initial route name. |
| Upgrade prompt | `package_info_plus`, compare with a min version from your API | Show `showConfirmSheet`. |
| Navigation with many routes | `go_router` | Flutter's own docs recommend it for larger apps. |
| Riverpod | `flutter_riverpod` | Replace each `ChangeNotifier` store with a `Notifier`. |

## Icon, splash and favicon

`app_icon.png` (white glyph on transparent, 1024 px) is the source. Everything below is generated from it on a teal
(`#009688`) background; replace the files to rebrand:

| Platform | Files |
|---|---|
| Android | `android/app/src/main/res/mipmap-*` (adaptive icon), `drawable*/launch_background.xml` |
| iOS | `ios/Runner/Assets.xcassets/AppIcon.appiconset`, `LaunchImage.imageset` |
| Web | `web/favicon.png`, `web/icons/*`, splash block in `web/index.html` |
| macOS | `macos/Runner/Assets.xcassets/AppIcon.appiconset` |
| Windows | `windows/runner/resources/app_icon.ico` |

The theme seed color is in `lib/app_theme.dart`; change it together with the icon color.

## Platforms

Android, iOS, web, macOS, Windows and Linux. CI builds all six. Linux needs `clang cmake ninja-build
pkg-config libgtk-3-dev`.
