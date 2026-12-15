# Prepare staging and production deployment

**Prompt ID:** `06-07-staging-and-production-deployment`  
**Milestone:** M5  
**Goal:** Create repeatable deployment without unsafe production defaults.

## Read these files first

- PRD deployment topology, Compose, CI, Quarkus profiles, Flutter build config, secrets policy, OIDC and object storage adapters.

## Execution instructions

1. Define dev/staging/prod configuration separation and validate startup fails fast when required production secrets are missing.
2. Create Docker image build for Quarkus with non-root runtime, health check and pinned base image strategy.
3. Create staging deployment pipeline with migration-before-app sequencing, smoke tests and rollback/forward-fix policy.
4. Document Flutter Android/iOS/web build variants and environment injection. Never bundle API secrets into client apps.
5. Configure TLS/reverse proxy, CORS allowlist, secure headers, upload limits, backup hooks and protected observability endpoints.
6. Deployment must require manual approval; do not deploy to a real account/host without user authorization.

## Acceptance criteria — do not mark complete until all apply

- [ ] Staging deployment can be reproduced from documented steps.
- [ ] Production profile does not use dev OIDC, fake adapters, debug logging or schema auto-update.
- [ ] Rollback and migration recovery strategy is documented and tested where possible.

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
