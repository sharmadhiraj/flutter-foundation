# Flutter Foundation

Minimal Flutter starter: copy-and-use feature folders, three official packages (http, shared_preferences, url_launcher).

## Commands

- `flutter pub get`, `flutter analyze --fatal-infos`, `flutter test`
- `flutter gen-l10n` after editing `lib/l10n/*.arb`
- `dart format lib test`

## Layout

`lib/data/` (ApiClient, KeyValueStore), `lib/widgets/` (shared UI), `lib/features/<name>/` (one folder per feature),
`lib/features/catalog.dart` (demo entries), `lib/app_services.dart` (wiring).

## Rules

- A feature imports only `data/`, `widgets/`, `l10n/`, never another feature (tested).
- New package only when plain Flutter cannot do the job. No code generation, no state management package.
- Double quotes, `Semantics` on buttons, const constructors on models, `parseList` on models.
- Screens hold at 320 dp and 1.5x text. Update README, `llms.txt`, `web/llms.txt` and CHANGELOG with features.
