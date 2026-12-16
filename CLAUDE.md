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

## Permanent agent and skill architecture
Full details: `docs/development/AGENT_WORKFLOW.md`.

- The main session is the **Team Lead**. It selects specialists dynamically for each task, assigns file ownership, and owns `IMPLEMENTATION_STATUS.md`, the plan checkboxes, ADRs, `OPEN_QUESTIONS.md` and `docs/reviews/*`.
- The permanent agents (`.claude/agents/`) are `architecture-reviewer`, `database-specialist`, `api-contract-auditor`, `quarkus-implementer`, `flutter-implementer`, `security-reviewer`, `build-diagnostics` and `independent-validator`.
- The reusable skills (`.claude/skills/`) are `/implement-feature <milestone|item>`, `/review-feature`, `/sync-api-contract`, `/diagnose-build`, `/review-database`, `/security-audit`, `/release-readiness`, `/review-milestone <M>` and `/remediate-review <M>`. `/m0-remediate` is a temporary, user-invoked M0-only workflow.
- Milestones and features are driven by `IMPLEMENTATION_PLAN.md` and `IMPLEMENTATION_STATUS.md`. **Never create agents or skills just because a new milestone begins.** Start any milestone with `/implement-feature M<n>` or `/implement-feature M<n>-<nn>`. A milestone starts only when every earlier milestone has all plan items ticked **and** its `milestone-m<k>-complete` tag exists, unless the owner explicitly overrides in the current conversation (recorded in `IMPLEMENTATION_STATUS.md`).
- **Single writer:** one agent owns a given file or migration at a time. Migrations belong to database-specialist, the contract to api-contract-auditor (derived files only via scripts), `backend/**` to quarkus-implementer, and `frontend/**` except the generated SDK to flutter-implementer. Reviewers, build-diagnostics and the validator are read-only.
- **ADRs** (`docs/architecture/decisions.md`, written only by the Team Lead): a new decision gets a new ADR with the next free number. A PROPOSED ADR may be edited. An ACCEPTED ADR is never rewritten: only its Status line changes, and a changed decision gets a new ADR marked `Supersedes ADR-0xx` while the old one becomes `SUPERSEDED by ADR-0yy`.
- Invoke build-diagnostics after meaningful build, test and migration checkpoints. The independent-validator validates the actual diff and reruns checks. It never trusts an implementer's report.

## Milestone reviews and Git checkpoints
- Reviews reuse the permanent agents. Never create milestone-specific agents. `/review-milestone <M>` is read-only and writes `docs/reviews/milestones/m<n>/<yyyy-MM-dd>/REVIEW.md` (one dated folder per review run), classifying findings by severity (CRITICAL/HIGH/MEDIUM/LOW) and provenance (HISTORICAL/NEWLY INTRODUCED/CURRENT REGRESSION). `/remediate-review <M>` fixes the findings. It asks for approval before critical, security-sensitive, destructive or policy fixes, then revalidates and writes `REMEDIATION.md` in the same dated folder. `REVIEW.md` is never edited afterwards.
- When a milestone is approved as complete (through `/release-readiness`), create the annotated tag `milestone-m<n>-complete` (`milestone-m0-complete`, `milestone-m1-complete`, ...) and record the exact commit hash in `IMPLEMENTATION_STATUS.md`.
- Never create a milestone-complete tag while tests or mandatory acceptance criteria are unresolved. Never move, overwrite or delete an existing milestone tag without explicit approval. Do not push tags unless asked.

Examples:
```text
/review-milestone M0        # review M0 (no tag yet: reviews HEAD, provenance UNDETERMINED)
/remediate-review M0        # fix confirmed M0 review findings
/review-milestone M1        # compares milestone-m1-complete with milestone-m0-complete and with HEAD
/remediate-review M1 M1-R-003 M1-R-007
/review-milestone M2
/remediate-review M2
/release-readiness M2       # gate; on READY + your approval, creates milestone-m2-complete
```

## Permanent end-to-end feature development rule
Every feature must be implemented end-to-end across all required layers. For every feature, the Team Lead coordinates the relevant specialists:

- **Architecture Reviewer** (`architecture-reviewer`): reviews feature design and dependencies.
- **Database Specialist** (`database-specialist`): designs database changes and Flyway migrations.
- **API Contract Auditor** (`api-contract-auditor`): updates and validates the canonical OpenAPI contract.
- **Quarkus Backend Implementer** (`quarkus-implementer`): implements entities, repositories, services, authorization, REST endpoints and backend tests.
- **Flutter Frontend Implementer** (`flutter-implementer`): implements models/client integration, repositories, state management, screens and UI tests.
- **Build Diagnostics** (`build-diagnostics`): checks compilation, startup, migrations, runtime errors and integration failures.
- **Independent Validator** (`independent-validator`): independently verifies the complete feature.

Required feature development sequence:
1. Understand the feature requirements from the PRD.
2. Identify dependencies and acceptance criteria.
3. Review architecture and database changes.
4. Design and validate API contracts.
5. Implement database migrations.
6. Implement the Quarkus backend.
7. Generate and synchronize the Flutter API client.
8. Implement the Flutter frontend.
9. Run backend and frontend tests.
10. Run integration tests across both applications.
11. Run Build Diagnostics.
12. Perform independent validation.
13. Update documentation and implementation status.

Important rules:
- Do not mark a feature complete when only the backend is implemented.
- Do not mark a feature complete when only the frontend is implemented.
- Backend and frontend must use the same canonical OpenAPI contract.
- Database changes must use version-controlled Flyway migrations.
- All school-scoped endpoints must enforce tenant isolation.
- Authorization must be enforced by the backend.
- All acceptance criteria must have corresponding validation evidence.
- Relevant agents must communicate directly through Agent Team messaging. When Agent Teams is unavailable, the Team Lead relays messages and says so.
- Avoid multiple agents editing the same files simultaneously.
- If any component fails, notify the responsible implementer and repeat validation after the correction.

A feature can be marked **COMPLETE** only when all required layers are implemented, integrated, tested and independently verified. If a feature legitimately has no frontend or database changes, document the reason in `IMPLEMENTATION_STATUS.md` and obtain Team Lead approval.

## How to work with the owner
- The owner is the product decision-maker and a Java backend engineer; explain important architecture choices plainly.
- Do not repeatedly ask for context already recorded in this repository.
- Ask only when a decision changes school policy, legal/privacy obligations, a breaking API contract or irreversible data behavior. Otherwise propose a reversible default and record it.
- Do not implement the entire product in one unreviewable batch. Follow the implementation plan in order and keep the app buildable after each milestone.
