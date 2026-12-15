# Repository audit and execution baseline

**Prompt ID:** `00-00-repository-audit-and-execution-plan`  
**Milestone:** Preflight  
**Goal:** Establish a fact-based starting point before implementation. Do not implement product features in this prompt.

## Read these files first

- `CLAUDE.md`, `README.md`, `docs/product/PRD.md`, `docs/architecture/decisions.md`, `docs/development/IMPLEMENTATION_PLAN.md`, `docs/development/IMPLEMENTATION_STATUS.md`.
- `docs/architecture/backend-structure.md`, `docs/architecture/flutter-structure.md`, canonical OpenAPI contract, and reference SQL schema.

## Execution instructions

1. Inspect the entire repository tree and identify placeholders, missing files, duplicate contracts, generated files, TODOs and inconsistencies.
2. Check the declared toolchain and scripts without installing anything or changing machine-wide settings. Report unavailable commands.
3. Compare PRD requirements, endpoint catalogue, OpenAPI paths/schemas, reference schema tables and initial backend/Flutter skeleton. Identify contradictions and missing endpoint/model coverage.
4. Create or update `docs/product/OPEN_QUESTIONS.md` for decisions that require product-owner input. Do not invent school policy, grading rules, attendance exceptions or retention periods.
5. Create a prompt execution ledger at `docs/development/PROMPT_EXECUTION_LOG.md` with prompt ID, date, outcome, commit/hash if available and blockers.
6. Confirm the milestone order and identify only blockers to M0. Do not write application feature code.

## Acceptance criteria — do not mark complete until all apply

- [ ] Audit report exists with concrete paths and evidence.
- [ ] No production feature code was added.
- [ ] Open questions are separated from reversible engineering defaults.
- [ ] Next action is clearly identified as prompt 01-01.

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
