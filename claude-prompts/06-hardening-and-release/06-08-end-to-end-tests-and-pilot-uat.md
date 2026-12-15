# Run end-to-end test journeys and prepare school pilot

**Prompt ID:** `06-08-end-to-end-tests-and-pilot-uat`  
**Milestone:** M5  
**Goal:** Validate all four user roles through realistic synthetic journeys.

## Read these files first

- PRD core journeys, role matrix, completed modules, E2E test setup, release gates and open questions.

## Execution instructions

1. Create deterministic synthetic school fixture with school admin, principal, teachers, students, multiple guardians, multiple sections and academic sessions.
2. Automate journeys: admin setup → teacher assignment → resource upload → attendance → parent notification → assignment → submission/review → assessment → result release → progress view.
3. Include security negative paths: other tenant, unrelated guardian, revoked link, wrong teacher, expired session and unreleased result.
4. Run on web and at least one mobile target; capture sanitized test reports only.
5. Create pilot UAT script and issue template for principal, teacher, parent and student testers.
6. List known limitations and pilot readiness recommendation; do not represent synthetic tests as real school acceptance.

## Acceptance criteria — do not mark complete until all apply

- [ ] All critical workflows pass in automated E2E or have documented blocker.
- [ ] Role and tenant negative tests pass.
- [ ] Pilot checklist and sign-off fields exist.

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
