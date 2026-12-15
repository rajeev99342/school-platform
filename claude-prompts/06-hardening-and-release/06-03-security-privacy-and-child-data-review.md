# Perform security and privacy implementation review

**Prompt ID:** `06-03-security-privacy-and-child-data-review`  
**Milestone:** M5  
**Goal:** Harden student data handling and document compliance controls.

## Read these files first

- PRD security/privacy section, current architecture ADRs, auth/tenant code, consent/privacy/audit schemas, API and file access implementation.

## Execution instructions

1. Perform threat modeling for child data, account takeover, broken object-level authorization, cross-tenant access, file exposure, notification leaks, CSV injection and AI data leakage.
2. Review data minimization, purpose limitation, retention/deletion, guardian verification, consent/notice records and privacy request workflow. Flag legal questions for qualified counsel; do not claim legal compliance solely from code.
3. Check secrets, logs, analytics events, crash reporting, backups and exports for PII leakage.
4. Add automated dependency and secret scanning to CI; address high/critical findings or document a time-bound exception.
5. Run authorization matrix and cross-tenant IDOR tests on every school-owned resource endpoint.
6. Produce a security findings report with severity, evidence, remediation and residual risk.

## Acceptance criteria — do not mark complete until all apply

- [ ] No critical/high exploitable issue remains open without explicit documented acceptance.
- [ ] Child-specific access and tenant isolation tests pass.
- [ ] Legal interpretations are clearly separated from technical safeguards.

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
