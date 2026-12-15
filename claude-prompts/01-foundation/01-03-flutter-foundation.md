# Complete Flutter application foundation

**Prompt ID:** `01-03-flutter-foundation`  
**Milestone:** M0-03  
**Goal:** Make the Flutter app runnable on Android, iOS and web with clean base architecture.

## Read these files first

- Flutter structure, `frontend/pubspec.yaml`, `analysis_options.yaml`, app shell, routes, theme requirements, API client package README and local setup docs.

## Execution instructions

1. Create/check Android, iOS and web platform folders using Flutter tooling; preserve platform identifiers and signing placeholders without committing secrets.
2. Configure Riverpod, go_router, Dio, environment configuration and generated API client package dependency.
3. Create bootstrap, app router, theme, error boundary, loading/empty/error states and a small responsive welcome/shell screen.
4. Configure linting and formatting. Add widget tests for app startup and unknown routes.
5. Use `AppConfig.apiBaseUrl` for every API client construction; no generated localhost URL may leak into non-local environments.
6. Document run commands for Chrome, Android emulator and iOS simulator.

## Acceptance criteria — do not mark complete until all apply

- [ ] `flutter pub get`, `dart format`, `flutter analyze` and `flutter test` pass.
- [ ] Flutter app launches in Chrome and at least the platform available on the host.
- [ ] Routing and dependency injection are established without adding product feature screens.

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
