---
name: sync-api-contract
description: Safely update the canonical OpenAPI contract and synchronize the Quarkus static document and generated Flutter Dart client.
---
# Synchronize API contract

1. Inspect the requested behavior and existing operation/schema. Read `.claude/rules/api-contract.md`.
2. Edit only `contracts/openapi/school-platform.yaml` as the source of truth.
3. Check stable unique operationIds, required headers, request/response schemas, pagination, status codes and common errors.
4. Run `scripts/sync-openapi.sh` (or `.ps1`). This copies the canonical file to Quarkus `META-INF/openapi.yaml`.
5. Run `scripts/generate-api-client.sh` (or `.ps1`). Never hand-edit generated Dart output.
6. Run `scripts/verify-contract-sync.sh` and `cd frontend && flutter pub get && flutter analyze`.
7. Update API consumers and Quarkus endpoint DTOs/tests in the same change where feasible.
8. Summarize endpoints changed, compatibility impact and checks.
