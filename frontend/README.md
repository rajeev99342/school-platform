# Flutter app

One role-aware Flutter application for Android, iOS and web. Run `flutter pub get`, then `flutter run -d chrome`.

The `school_api_client` package is generated from the root canonical OpenAPI contract. Run `../scripts/generate-api-client.sh` from the repository root after a contract change. Never edit generated files manually.

Platform folders are created by `flutter create --platforms=android,ios,web .` during initial setup if they do not already exist.
