# Flutter Foundation

Minimal Flutter starter with copy-and-use features: API client, auth token refresh, paging, theming,
localization and error handling. Three official packages, six platforms.

**[Live demo](https://sharmadhiraj.github.io/flutter-foundation/)**

## Use it

- **As a template:** click "Use this template" on GitHub, then delete the feature folders you do not need.
- **One feature only:** copy `lib/features/<name>/`. It imports only `lib/data/` and `lib/widgets/` (see the table).
- **Run it:** `flutter run`. Demo data comes from [dummyjson.com](https://dummyjson.com).

## Features

| Folder | What you get | Needs |
|---|---|---|
| `networking` | `ApiClient`: timeout, retry, typed errors, offline cache | `data/` |
| `auth_tokens` | Token storage, single-flight refresh on 401 | `data/` |
| `paged_list` | Pagination, pull to refresh, empty and error states | `data/`, `widgets/` |
| `tabs_headers` | Tabs with pinned section headers | `widgets/` |
| `ui_components` | Inputs, confirm sheet, snackbar, state views | `widgets/` |
| `search` | Debounced search with state views | `data/`, `widgets/` |
| `adaptive_shell` | Bottom bar on phones, navigation rail on wide screens | none |
| `settings` | Theme mode and language, saved | `l10n/` |
| `localization` | gen-l10n with plurals and dates (English, Spanish) | `l10n/` |
| `onboarding` | Swipeable intro with a seen flag | `data/` |
| `error_handling` | Global error catcher, logger, analytics interface | none |
| `startup` | Splash while the app loads, with retry | none |

To remove a feature, delete its folder and its line in `lib/features/catalog.dart`.

## Layout

```
lib/
  main.dart      start here
  data/          ApiClient, KeyValueStore
  widgets/       shared UI
  features/      one folder per feature
```

Details, how to add a feature, dev/staging/prod setup and recipes (Firebase, push, maps, deep links):
[docs/guide.md](docs/guide.md).

## Packages

Only `http`, `shared_preferences` and `url_launcher` (the footer link), all from the Dart and Flutter teams. The rest
is Flutter's own: `material_ui` (the Material widgets, moved out of the framework in Flutter 3.47),
`flutter_localizations` and `intl`.

## License

[MIT](LICENSE)

---

Built by Dhiraj Sharma, a mobile developer who has worked with Flutter since its early days and is now exploring AI for development. Let's connect on
[LinkedIn](https://www.linkedin.com/in/dhiraj-sharma-84b7ba138/).
