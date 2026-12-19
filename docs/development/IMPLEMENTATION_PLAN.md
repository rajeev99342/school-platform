# Implementation Plan

Work in milestone order. Deliver each item as a tested vertical slice and keep `IMPLEMENTATION_STATUS.md` current.

## M0 — Repository and local foundation
- [x] M0-01 Verify local toolchain, create/commit Maven Wrapper pinned to Maven 3.9.x, and pin versions in CI.
- [x] M0-02 Create Quarkus app and confirm `/q/health`, `/q/openapi` and Swagger UI in dev mode.
- [x] M0-03 Create Flutter Android/iOS/Web platforms; confirm `flutter analyze`, `flutter test` and Chrome launch.
- [x] M0-04 Start MySQL 8.4 and Redis with Docker Compose; add health checks and `.env.example`.
- [x] M0-05 Review the reference schema so it can be converted into ordered, tested Flyway migrations. Do not copy unreviewed DDL blindly. _(Re-scoped 2026-12-16, owner-approved in the M0 review remediation (M0-R-004). The review is done: see docs/architecture/m0-contract-schema-review.md. The reference schema loads on MySQL 8.4. Conversion happens per milestone (ADR-013, accepted part), starting with M1-07.)_
- [x] M0-06 Make the OpenAPI contract static source for Quarkus and generate the Dart SDK from it; enforce hash/sync checks.
- [x] M0-07 Establish CI for backend, Flutter and contract validation.

## M1 — Identity, tenant context and app shell
- [x] M1-01 Select/configure OIDC provider (Keycloak or managed provider) and define local development auth strategy.
- [x] M1-02 Implement global user mapping from `(issuer, subject)`.
- [x] M1-03 Implement school membership, role and permission resolution.
- [x] M1-04 Enforce `X-School-Id` membership and tenant context for all protected endpoints.
- [x] M1-05 Implement `GET /me`, memberships and school switching.
- [x] M1-06 Build Flutter sign-in, school switcher, role-aware route shell and session expiry/logout. _(Committed with known defect V6-06, owner-accepted 2026-12-17; fix in M1-06a.)_
- [x] M1-06a Fix V6-06: a late token refresh must never put a previous user's session into a new user's session (see the M1-06 status entry). _(Added 2026-12-17, owner decision.)_
- [x] M1-07 Create the first Flyway migration (`V1`, identity and tenancy tables) from the reviewed reference schema. Apply ADR-013 and the decisions on Q-ID-1, Q-ID-2 and Q-ID-6. Enable Flyway, validate Hibernate in tests, and test fresh install and upgrade. _(Moved from M0-05.)_ **Order:** done before M1-02, which needs the `users` table (owner-approved 2026-12-17).
- [x] M1-08 Phone number + SMS OTP sign-in for all roles inside Keycloak (custom authenticator behind an SMS-sender interface, fake log-only sender for dev, one phone per IdP account, India DLT-ready provider such as 2Factor or MSG91). The app stays standard-OIDC; no backend identity change. _(Added 2026-12-17 from the owner's sign-in decision.)_

## M2 — School configuration and people
- [x] M2-01 School and campus profile.
- [x] M2-01a Platform Admin creates and edits a school, with its default campus (Q-ONB-1, Q-ONB-8). _(Added 2026-12-18 from the M2-01 architecture review.)_
- [x] M2-01b The Principal sets the permanent school code once (Q-ONB-2): a Principal-only permission, `code_finalized_at`, a warning before saving. _(Added 2026-12-18 from the M2-01 architecture review.)_
- [x] M2-02 Academic years, grade levels, sections and subjects.
- [x] M2-02b The Principal may add and edit subjects, alongside the School Admin (new permission `SUBJECT_MANAGE`; owner decision on Q-M2-7, ADR-031). Years, grades and sections stay School Admin only. _(Added 2026-12-19, owner decision; done before M2-03.)_
- [ ] M2-03 Student, guardian and staff CRUD.
- [ ] M2-02a Subjects set class-wise, and the class teacher may add and edit their class's subjects (ADR-031). Per class or per section is open (Q-M2-9). Needs class teachers, so it is built after M2-03. _(Added 2026-12-19, owner decision.)_
- [ ] M2-04 Student guardian links and parent access authorization tests.
- [ ] M2-05 Student enrollment, promotion and transfer rules.
- [ ] M2-06 CSV import preview, row-level validation and commit.
- [ ] M2-07 Teaching assignments and timetable.

## M3 — Daily teaching workflows
- [ ] M3-01 Teacher dashboard and assigned classes.
- [ ] M3-02 Manual attendance draft, bulk mark, finalize and correction/audit workflow.
- [ ] M3-03 Durable in-app notifications and absence alerts.
- [ ] M3-04 Private learning-resource upload, scan state and signed download URLs.
- [ ] M3-05 Assignments, student submissions and teacher review.
- [ ] M3-06 Parent linked-child dashboard and leave requests.

## M4 — Assessment and learning intelligence
- [ ] M4-01 Question bank and assessment authoring.
- [ ] M4-02 Student assessment attempts and server-side timing/eligibility.
- [ ] M4-03 MCQ scoring, result release and teacher review for written answers.
- [ ] M4-04 Async AI question-generation jobs grounded in school-approved resources.
- [ ] M4-05 Teacher approve/edit/reject workflow and prompt/model audit.
- [ ] M4-06 Student subject/topic progress analytics and remedial practice.

## M5 — Pilot hardening and expansion
- [ ] M5-01 Flutter Web admin-table, bulk-import and marks-entry usability proof.
- [ ] M5-02 Offline cache and queued attendance draft with idempotency/conflict resolution.
- [ ] M5-03 Load/security/privacy testing, backups, observability and rollback runbook.
- [ ] M5-04 Fees/payments only after pilot demand and payment-provider decision.
- [ ] M5-05 Transport, payroll, library and optional biometric attendance only after separate scope and approvals.

## Rules for task sizing
- One task should be small enough to review as one PR/commit.
- Do not mark an item complete until its acceptance criteria and tests pass.
- If dependencies or requirements are missing, add a question to `docs/product/OPEN_QUESTIONS.md` and continue with independent work.
