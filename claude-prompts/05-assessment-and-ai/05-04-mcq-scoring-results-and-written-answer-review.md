# Implement scoring and result release

**Prompt ID:** `05-04-mcq-scoring-results-and-written-answer-review`  
**Milestone:** M4  
**Goal:** Score objective questions safely and keep subjective assessment under teacher control.

## Read these files first

- PRD scoring/results requirements, attempts/answers schema, mark precision and result-release policy/open questions.

## Execution instructions

1. Implement deterministic server-side MCQ scoring using answer keys stored outside student-visible projections.
2. Implement teacher review queue for short/long answers; do not automatically assign final marks unless an explicitly approved rubric workflow exists.
3. Implement result states: submitted, auto-scored, awaiting-review, reviewed, released (align exact enums with contract).
4. Implement result release permissions and student/parent visibility only after release.
5. Build Flutter teacher review and student result screens, including explanations only when allowed.
6. Add scoring precision, double scoring, answer leakage and premature release tests.

## Acceptance criteria — do not mark complete until all apply

- [ ] Client-supplied marks are ignored.
- [ ] Students and parents cannot view unreleased results or answer keys.
- [ ] Scoring is reproducible and fully tested.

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
