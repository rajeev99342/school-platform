# Finalize contract-first API synchronization

**Prompt ID:** `01-06-openapi-contract-and-dart-client-generation`  
**Milestone:** M0-06  
**Goal:** Make OpenAPI the only source of HTTP API truth and generate the Flutter client.

## Read these files first

- Canonical OpenAPI YAML, `docs/development/API_SYNC.md`, API contract rules, generation scripts, Quarkus static OpenAPI path and generated package location.

## Execution instructions

1. Lint and validate the OpenAPI 3.0.3 document. Resolve duplicate operation IDs, invalid references, inconsistent auth schemes, missing error responses, pagination and request correlation headers.
2. Check every endpoint against PRD use cases and data model. Add only contract changes needed for the MVP; document deferred operations.
3. Run the client-generation script using the pinned OpenAPI Generator version. Use a reproducible Dart/Dio generator configuration.
4. Configure generated SDK base URL and auth token injection through app configuration/interceptors; never hand-edit generated files.
5. Copy/synchronize canonical YAML to Quarkus static resource and verify exact content/hash.
6. Add CI checks that fail on stale generated client, stale Quarkus copy or invalid schema.

## Acceptance criteria — do not mark complete until all apply

- [ ] OpenAPI validation passes.
- [ ] Generated Dart package resolves and compiles.
- [ ] Hash/sync verification passes.
- [ ] No Flutter feature contains hard-coded endpoint paths or duplicate API DTOs.

## Instructions that apply to every prompt

- Work only in this repository. Start by reading the root `CLAUDE.md` and the specific source documents listed below. Treat `docs/product/PRD.md` as the requirements authority, `contracts/openapi/school-platform.yaml` as the single API source of truth, and `database/reference/schema.sql` as reference DDL only until reviewed and migrated.
- Inspect the current code before editing. Preserve working behavior. Do not assume a previous prompt completed successfully; verify repository state and `docs/development/IMPLEMENTATION_STATUS.md`.
- Implement a complete vertical slice when a feature affects both backend and frontend: OpenAPI contract first → Flyway migration → Quarkus domain/application/persistence/API → backend tests → regenerate Dart client → Flutter repository/state/UI → Flutter tests → docs/status.
- Never hand-edit generated Dart API client files. Never hard-code API paths or duplicate generated request/response DTOs in Flutter.
- Enforce school tenancy and authorization on the server for every school-owned record. `X-School-Id` is a context selector, not proof of access. Resolve it from the authenticated user's active membership. Parent access must validate the active guardian–student link for each child-specific operation.
- Do not use real children, guardians, student records, photos, documents, tokens or secrets in tests, logs, screenshots or prompts sent to external AI providers. Use synthetic fixtures only.
- Do not store secrets in source control. Update `.env.example` with names/placeholders only. Do not disable security checks to make tests pass.
- Use UTC timestamps in persistence/API contracts unless the PRD explicitly defines a school-local date/time. Use decimal-safe types for marks/amounts and explicit enums for domain states.
- Avoid speculative microservices, Kafka, Kubernetes, GraphQL or new major dependencies. Record a proposed ADR before changing an architectural decision.
- Keep changes small and reviewable. Do not start tasks from later milestones. If a dependency is missing, document it in `docs/product/OPEN_QUESTIONS.md` or the implementation plan, finish independent work, and stop at the stated boundary.
- Run the relevant tests and static checks. Never claim a check passed unless you ran it and captured the result. If a tool is unavailable, state that exact limitation.
- At the end, update `docs/development/IMPLEMENTATION_STATUS.md` with completed items, exact commands/results and remaining blockers. Also update `docs/development/IMPLEMENTATION_PLAN.md` checkboxes only when acceptance criteria pass.

## Required response at the end

Return: (1) summary of changes, (2) files added/changed, (3) API/DB contract changes, (4) exact commands run and results, (5) security/tenant tests performed, (6) known gaps or open decisions, and (7) the single next prompt ID that should be run. Do not continue automatically into the next prompt.
