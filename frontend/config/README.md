# Flutter environment files

Public values only (URLs and the public client id). Never put secrets, tokens or passwords here.

| File | Use |
|---|---|
| `local.web.json` | Local web: `flutter run -d chrome --web-port=3000 --dart-define-from-file=config/local.web.json` |
| `local.mobile.json` | Local Android/iOS (after `adb reverse tcp:8080 tcp:8080 && adb reverse tcp:8180 tcp:8180`): `flutter run --dart-define-from-file=config/local.mobile.json` |
| `prod.web.example.json` | Template. Copy to `prod.web.json` (git-ignored) with the real https URLs, then `flutter build web --release --dart-define-from-file=config/prod.web.json` |
| `prod.mobile.example.json` | Template. Copy to `prod.mobile.json` (git-ignored), then `flutter build apk`/`appbundle`/`ipa --release --dart-define-from-file=config/prod.mobile.json` |

Release builds fail fast if a value is missing or the API or issuer is not https. The `com.acme.schoolplatform` scheme is a placeholder until Q-SEC-5 is decided.
