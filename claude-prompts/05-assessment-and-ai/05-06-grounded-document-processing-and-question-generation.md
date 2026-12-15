# Implement grounded AI question generation

**Prompt ID:** `05-06-grounded-document-processing-and-question-generation`  
**Milestone:** M4  
**Goal:** Generate editable question drafts from approved school resources.

## Read these files first

- PRD AI requirements/acceptance targets, learning resources, file storage, question bank, AI job lifecycle and privacy rules.

## Execution instructions

1. Implement secure extraction pipeline for permitted PDF/image/text formats with size/page limits and malicious-file defense. OCR is optional and must be isolated.
2. Extract and segment source content with page/section provenance. Do not send unrelated student personal data to the model.
3. Build versioned prompt templates that constrain output to supplied source content, requested question type, difficulty, marks and language.
4. Require structured JSON output and validate schema, answer-option consistency, duplicate questions, unsupported claims and source citations.
5. Persist generated questions as drafts with source references, model/prompt version and validation warnings.
6. Add synthetic-document evaluation tests including insufficient source content, ambiguous facts, malformed output and provider refusal.

## Acceptance criteria — do not mark complete until all apply

- [ ] AI outputs are drafts only and never auto-published.
- [ ] Each generated question traces to source pages/passages where possible.
- [ ] Invalid/ungrounded output is rejected or flagged, not silently accepted.
- [ ] No student personal data is used as model input.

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
