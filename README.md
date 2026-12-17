# Flutter Foundation

Minimal Flutter starter with copy-and-use features: API client, auth token refresh, paging, theming,
localization and error handling. Two packages, six platforms.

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

Only `http` and `shared_preferences`, plus Flutter's own localization. Everything else is plain Flutter.

## License

[MIT](LICENSE)

---

Built by Dhiraj Sharma, a mobile developer who has worked with Flutter since its early days and is now exploring AI for development. Let's connect on
[LinkedIn](https://www.linkedin.com/in/dhiraj-sharma-84b7ba138/).
