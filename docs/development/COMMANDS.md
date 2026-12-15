# Useful Commands

| Task | Linux/macOS | Windows PowerShell |
|---|---|---|
| Check local prerequisites | `scripts/check-prerequisites.sh` | `scripts/check-prerequisites.ps1` |
| Full local bootstrap | `scripts/bootstrap-local.sh` | `scripts/bootstrap-local.ps1` |
| Create Flutter platform folders and run pub get | `scripts/bootstrap-flutter.sh` | `scripts/bootstrap-flutter.ps1` |
| Sync OpenAPI into Quarkus | `scripts/sync-openapi.sh` | `scripts/sync-openapi.ps1` |
| Generate Flutter API client | `scripts/generate-api-client.sh` | `scripts/generate-api-client.ps1` |
| Verify contract sync | `scripts/verify-contract-sync.sh` | `scripts/verify-contract-sync.ps1` |
| Start MySQL and Redis | `docker compose up -d mysql redis` | same |
| Run Quarkus | `cd backend && ./mvnw quarkus:dev` | `cd backend; .\mvnw.cmd quarkus:dev` |
| Run Flutter web | `cd frontend && flutter run -d chrome` | `cd frontend; flutter run -d chrome` |
| Backend tests | `cd backend && ./mvnw test` (needs Docker for Dev Services MySQL) | `cd backend; .\mvnw.cmd test` |
| Frontend format/analyze | `cd frontend && dart format --output=none --set-exit-if-changed lib test && flutter analyze` | same with `;` |
| Frontend tests | `cd frontend && flutter test` | `cd frontend; flutter test` |
