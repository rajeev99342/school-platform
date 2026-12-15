# Frontend / Backend API Synchronization

## One source of truth

The contract uses OpenAPI 3.0.3 deliberately: OpenAPI Generator 7.28.0 documents 3.1 parsing as beta, so this avoids making the Dart SDK generation path depend on beta support. See ADR-010.

`contracts/openapi/school-platform.yaml` defines the API. The backend serves a synchronized copy from `backend/src/main/resources/META-INF/openapi.yaml`; Flutter uses a generated Dart/Dio SDK under `frontend/packages/school_api_client`.

## Change workflow

1. Edit the canonical OpenAPI file only.
2. Run `scripts/sync-openapi.sh` (Linux/macOS) or `scripts/sync-openapi.ps1` (Windows).
3. Run `scripts/generate-api-client.sh` or `.ps1`.
4. Run `cd frontend && flutter pub get`.
5. Implement or update Quarkus resources and DTOs to match the contract.
6. Update Flutter repositories and screens to use generated API classes.
7. Run `scripts/verify-contract-sync.sh`.

## Runtime spec

Quarkus `mp.openapi.scan.disable=true` serves the static file, so `/q/openapi` is the same schema used to generate the client. Swagger UI is available at `/q/swagger-ui` in dev/test.

## Generated code policy

Never edit `frontend/packages/school_api_client` manually. Put custom behavior in Flutter repositories, adapters and mappers outside the generated package. The generator script stores the SHA-256 of the source contract in `.openapi-source.sha256`; verification fails if the source changes without regeneration.

## API host by device

- Flutter Web / local browser: `http://localhost:8080/api/v1`
- Android emulator: `http://10.0.2.2:8080/api/v1`
- iOS simulator: `http://localhost:8080/api/v1`
- Physical phone: use the development machine's LAN IP and allow it through the local firewall.

Pass the base URL with `--dart-define=API_BASE_URL=...`; never hard-code environment-specific URLs in feature code.
