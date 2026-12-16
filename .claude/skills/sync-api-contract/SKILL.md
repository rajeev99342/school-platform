---
name: sync-api-contract
description: Safely change the canonical OpenAPI contract and synchronize the Quarkus static document and the generated Flutter Dart client. Use whenever an API path, method, header, DTO, enum, pagination or error format changes, or when contract sync verification fails.
argument-hint: "<feature-id or short description of the API change>"
---

# Synchronize the API contract

**Change:** `$ARGUMENTS`

Owner: `api-contract-auditor` in design mode. It is the only agent that edits `contracts/openapi/**`. If you are the Team Lead, delegate to it. If no agents are in use, follow these steps yourself.

1. Inspect the requested behaviour and the existing operations and schemas. Read `.claude/rules/api-contract.md` and the PRD acceptance criteria.
2. Edit only `contracts/openapi/school-platform.yaml`, the source of truth. Stay on OpenAPI 3.0.3.
3. Check for stable unique `operationId`s, required headers (`X-School-Id` on school-scoped operations, `X-Request-Id`, `Idempotency-Key` where retryable), request/response schemas, pagination, status codes and common errors. Never accept a body `schoolId` as tenant authority.
4. Assess compatibility. A breaking change to an existing operation needs owner approval before you continue.
5. Run `scripts/sync-openapi.sh` (or `.ps1`). This copies the canonical file to Quarkus `META-INF/openapi.yaml`.
6. Run `scripts/generate-api-client.sh` (or `.ps1`). Never hand-edit generated Dart output.
7. Run `scripts/verify-contract-sync.sh`, then `cd frontend && flutter pub get && flutter analyze`.
8. Notify `quarkus-implementer` and `flutter-implementer` about the changed operations, so both sides are updated in the **same task**. Neither side may lag the contract. Send `build-diagnostics` a checkpoint.
9. Summarize the endpoints changed, the compatibility impact, and the checks run with their exit codes.
