---
paths:
  - "contracts/openapi/**/*.yaml"
  - "contracts/openapi/**/*.yml"
  - "backend/src/main/resources/META-INF/openapi.yaml"
  - "frontend/packages/school_api_client/**"
---
# API contract rules
- `contracts/openapi/school-platform.yaml` is canonical. The backend `META-INF/openapi.yaml` is a synchronized generated copy; never edit it directly.
- Every operation has a unique stable `operationId`, documented success and error responses, and explicit schemas for all bodies.
- Keep `/api/v1` paths versioned. Use `X-School-Id` for selected school context and `X-Request-Id` for tracing. Use `Idempotency-Key` for retryable creates/bulk writes where defined.
- Do not accept `schoolId` in request bodies as tenant authority.
- Avoid breaking changes to existing clients. When a contract changes, explain compatibility and regenerate the Dart SDK.
- Run `scripts/sync-openapi.sh`, `scripts/generate-api-client.sh` and `scripts/verify-contract-sync.sh` after every contract change.
- Generated client files are disposable output. Never edit them by hand.

- Configure the generated Dart client with `AppConfig.apiBaseUrl` at runtime; never rely on the generated localhost default outside local web development. Keep Android emulator, physical-device, staging and production base URLs in environment configuration, not in generated source.
