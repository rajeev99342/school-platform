# Assess biometric/face attendance safely — no implementation

**Prompt ID:** `07-03-biometric-or-face-attendance-feasibility-only`  
**Milestone:** Deferred scope  
**Goal:** Evaluate whether a biometric or facial attendance feature is justified and lawful before any code exists.

## Read these files first

- PRD attendance/privacy constraints, attendance audit workflow, child-data safeguards and any school policy documents supplied by owner.

## Execution instructions

1. Assess non-biometric alternatives first: teacher roster confirmation, QR/NFC, school ID card and device-assisted check-in.
2. If facial recognition is considered, identify consent/notice, lawful basis, child-specific risks, false positives/negatives, demographic performance, liveness/spoofing, retention, access control, vendor processing and fallback requirements.
3. Propose a human-confirmed workflow where AI output is only a suggestion and teacher remains accountable.
4. Require formal legal review, school approval, guardian policy review, DPIA/risk assessment and separate product decision before implementation.
5. Do not collect, upload, generate or process real face images or biometric templates.

## Acceptance criteria — do not mark complete until all apply

- [ ] Only a feasibility and risk document is created.
- [ ] No biometric/face recognition code or data collection is implemented.
- [ ] Non-biometric fallback is documented.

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
