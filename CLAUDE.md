# School Platform — Claude Code Instructions

## Mission
Build an India-first, multi-school K–12 academic management SaaS. Deliver complete, tested vertical slices across the Quarkus backend and Flutter client. Do not treat backend and frontend as separate products.

## Read these sources before changing behavior
- Product requirements and acceptance criteria: `docs/product/PRD.md`.
- Architecture decisions: `docs/architecture/decisions.md`.
- Backend package boundaries: `docs/architecture/backend-structure.md`.
- Flutter feature boundaries: `docs/architecture/flutter-structure.md`.
- Canonical API contract: `contracts/openapi/school-platform.yaml`.
- Reference data model: `database/reference/schema.sql` (reference only; not yet an approved Flyway migration).
- Current execution queue: `docs/development/IMPLEMENTATION_PLAN.md` and `docs/development/IMPLEMENTATION_STATUS.md`.

Read only the relevant sections for the task; do not load the entire PRD or schema into context unless necessary.

## Fixed technical baseline
- Backend: Java 21, Quarkus 3.40 LTS stream, Maven (use committed Maven Wrapper once created), Hibernate ORM with Panache repository adapters, MySQL 8.4, Flyway.
- Frontend: Flutter stable 3.50 line, Dart, Riverpod, go_router, Dio.
- API: REST/JSON, `/api/v1`, OpenAPI 3.0.3 (chosen for stable Dart SDK generation; do not introduce OAS 3.1-only constructs without an ADR).
- Architecture: one Quarkus modular monolith and one role-aware Flutter app for Android, iOS and web.
- Do not introduce microservices, Kafka, Kubernetes, GraphQL or a second frontend without an ADR and explicit approval.

## Contract-first synchronization — mandatory
`contracts/openapi/school-platform.yaml` is the single source of truth for HTTP paths, methods, headers, request/response DTOs, enums, pagination and error formats.

Whenever an API changes:
1. Update the canonical OpenAPI contract first.
2. Run `scripts/sync-openapi.sh` (or `.ps1` on Windows). Quarkus serves the copied static document at `/q/openapi`.
3. Run `scripts/generate-api-client.sh` (or `.ps1`). The generated Dart SDK lives in `frontend/packages/school_api_client` and must never be hand-edited.
4. Update Quarkus resources/DTOs/tests to implement the contract.
5. Update Flutter repositories/view models/screens to consume the generated SDK; do not hard-code endpoint paths or duplicate API DTOs.
6. Configure Flutter generated-client base URLs from `AppConfig.apiBaseUrl`; do not use generated localhost defaults outside local web development.
7. Run `scripts/verify-contract-sync.sh` and the relevant backend/frontend tests.

Do not change one side of the API without changing and validating the other side in the same task. The generated SDK's `.openapi-source.sha256` must match the canonical contract.

## Product and security invariants
- Every school-owned record is scoped to a school. Resolve `X-School-Id` against the authenticated user's active membership on every request; never trust a body `schoolId` as authorization.
- Backend authorization is authoritative. Flutter route guards are UX only.
- Parent access must validate an active guardian–student link for every child-specific request.
- Use OIDC Authorization Code + PKCE in Flutter; never implement school-app password storage or refresh-token rotation.
- Attendance is teacher-confirmed. Finalized attendance changes require a reason, permission and audit event.
- AI content generation is asynchronous and produces drafts. A teacher must review/edit/approve before publication.
- Store file metadata in MySQL and file bytes in private object storage. Do not expose student content through public buckets or permanent URLs.
- Do not use real student/guardian data in development, tests, logs, screenshots or LLM prompts.
- Never commit credentials, `.env`, access tokens, service-account JSON or API keys.

## Implementation workflow
For every feature, implement a vertical slice: OpenAPI → migration → Quarkus use case/resource → tests → generated client → Flutter repository/view model/UI → tests → docs/status update.

Before coding, inspect the relevant modules and existing patterns. Prefer small, reviewable changes. Keep domain rules out of REST resources and Flutter widgets. Do not create speculative abstractions.

Before declaring a task complete:
- Backend: `cd backend && mvn test` (and package when relevant).
- Frontend: `cd frontend && dart format --output=none --set-exit-if-changed lib test && flutter analyze && flutter test`.
- Contract: `scripts/verify-contract-sync.sh`.
- Update `docs/development/IMPLEMENTATION_STATUS.md` with exact commands and results.

If a toolchain is unavailable, do not claim tests passed. State exactly what was not run and why. If a requirement is ambiguous, record a proposed assumption in `docs/product/OPEN_QUESTIONS.md`; do not invent a consequential policy.

## How to work with the owner
- The owner is the product decision-maker and a Java backend engineer; explain important architecture choices plainly.
- Do not repeatedly ask for context already recorded in this repository.
- Ask only when a decision changes school policy, legal/privacy obligations, a breaking API contract or irreversible data behavior. Otherwise propose a reversible default and record it.
- Do not implement the entire product in one unreviewable batch. Follow the implementation plan in order and keep the app buildable after each milestone.
