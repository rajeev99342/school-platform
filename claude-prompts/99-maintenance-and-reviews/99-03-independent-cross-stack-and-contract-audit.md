# Independent cross-stack and API contract audit

**Prompt ID:** `99-03-independent-cross-stack-and-contract-audit`  
**Milestone:** Reusable  
**Goal:** Use after a module or milestone to find backend/frontend drift.

## Read these files first

- Canonical OpenAPI, generated Dart package, Quarkus resources/DTOs, Flutter repositories/view models and tests.

## Execution instructions

1. Act as a read-only auditor first. Compare paths, methods, headers, DTO fields, optionality, enum values, pagination, error envelopes and auth requirements.
2. Check every protected request passes bearer token and active school context from AppConfig/session state.
3. Check generated client is not hand-edited and hash synchronization passes.
4. Check frontend state transitions match backend states; inspect loading, error, empty, retry and conflict handling.
5. Check tests cover success, validation, forbidden, not-found, conflict and cross-tenant cases.
6. Produce prioritized findings. Fix only after reporting findings and then rerun the audit.

## Acceptance criteria — do not mark complete until all apply

- [ ] Audit report cites concrete files and line numbers.
- [ ] No API mismatch remains in the audited feature or exceptions are recorded.
- [ ] Contract-sync check passes.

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
