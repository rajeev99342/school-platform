# Product Requirements Document and Technical Architecture

> Markdown extraction of the approved Word specification. If a formatting discrepancy is found, consult the original DOCX.

SCHOOL
MANAGEMENT
PLATFORM

Product Requirements Document
& Technical Architecture Blueprint

Quarkus + Flutter + MySQL  |  India-first K–12 SaaS

Specification v1.0  •  15 December 2026
Prepared as a build-ready product and engineering baseline.
Working product name: School Platform (name to be finalized).


# Document control


| Item | Value |

|---|---|

| Document | Product Requirements Document + Technical Architecture |

| Version / status | 1.0 — baseline for review; not yet an implementation commitment |

| Product category | Multi-tenant school management and academic progress platform |

| Initial market | Indian K–12 schools; board-agnostic configuration with CBSE policy support |

| Primary clients | Flutter Android/iOS applications and Flutter Web application |

| Backend | Java 21 + Quarkus 3.40 LTS stream; use latest verified security patch at build time |

| Data store | MySQL 8.4 LTS; Redis for selected cache/rate-limit needs; private object storage |

| API contract | OpenAPI 3.0.3, REST/JSON, `/api/v1` |

| Primary design principle | Academic workflow first; essential administration; teacher-confirmed records |




## How to use this specification

- Part A defines what the product must do, for whom, and how success will be measured.

- Part B defines the architecture, project structure, database model and API behavior.

- The companion `database/reference/schema.sql` is a reference schema baseline. Convert it into reviewed, forward-only Flyway migrations before deployment.

- The companion `contracts/openapi/school-platform.yaml` is the API contract starter. It should be linted and contract-tested during implementation.

- The companion architecture Markdown files provide the complete project trees and architecture decision records (ADRs).


## Assumptions that require validation with the pilot school


| Assumption | Baseline used in this design | Validation needed |

|---|---|---|

| School type | Private K–12 school; single campus initially | Board, grade range, aided/unaided status |

| Pilot size | Planning envelope: 500–1,500 students and 30–100 staff | Actual enrollment, devices and peak concurrency |

| Users | Admin, Principal, Teacher, Student, Parent; platform operator | Whether staff/parents share accounts or multiple roles |

| Language | English first; localization-ready for Kannada/Hindi | School language priorities and transliteration needs |

| Connectivity | Intermittent connectivity; selected offline capabilities | Teacher device coverage and Wi-Fi/mobile network quality |

| Academic system | Academic years, grades, sections, subjects, assignments and tests | Board-specific report cards, grading and attendance rules |

| AI provider | Provider-neutral LLM integration; no provider locked | Data-processing terms, cost, latency and school preference |




# Part A — Product Requirements Document


## 1. Product vision

Build a reliable, easy-to-use school platform that connects school administration with the daily teaching and learning workflow. Teachers should be able to manage classwork, distribute resources and prepare assessments without repetitive manual effort. Students should have one trusted place for notes, assignments, tests and progress. Parents should see timely, understandable information about their child. Principals should have a dependable view of attendance and academic progress.

Positioning: an academic-first school management platform with essential ERP capabilities, not an attempt to reproduce every feature of a large legacy ERP in the first release.


## 2. Problem statement

- School information is often scattered across paper registers, messaging groups, spreadsheets and separate applications.

- Teachers spend time formatting question papers, distributing learning material and manually reconciling submissions and marks.

- Parents may receive fragmented or delayed information about attendance, homework, announcements and results.

- School leaders often see raw marks and attendance counts but lack actionable, class/topic-level indicators.

- An ERP feature is only valuable when the workflow is complete, fast, understandable and dependable on everyday devices.


## 3. Product goals and non-goals


| Goals (MVP) | Non-goals (MVP) |

|---|---|

| One school workspace for identities, classes, sections, subjects, students and staff. | Full payroll, HR leave, recruitment, inventory and accounting suite. |

| Teacher workflows for attendance, notes, homework and assessments. | Live video classroom, video hosting or a full third-party LMS replacement. |

| Student and parent access to relevant academic information. | Social network, public student profiles or student-to-student open chat. |

| AI-assisted question drafting grounded in approved teacher materials. | Autonomous publication or unsupervised grading of long-form answers. |

| Reliable, auditable attendance and academic records. | Biometric attendance as a default or sole source of truth. |

| Multi-school SaaS foundation with tenant isolation. | Microservices/Kubernetes-first architecture before scale requires it. |




## 4. Target users and personas


| Persona | Primary jobs to be done | Top needs |

|---|---|---|

| School Admin | Configure school, academic year, campuses, users, classes, subjects and policies. | Bulk setup, import/export, role management, reliable records. |

| Principal | Monitor attendance, teacher/class activity, academic progress and exceptions. | Accurate dashboards, drill-down, approvals and audit history. |

| Teacher / Class Teacher | Take attendance, upload notes, assign homework, create tests, review submissions. | Fast class roster, low-friction uploads, reusable question bank, clear reminders. |

| Student | Read resources, complete assignments, take tests and understand progress. | Simple navigation, reliable downloads, accessible tests and feedback. |

| Parent / Guardian | Monitor linked children, attendance, homework, announcements and results. | Correct child linkage, clear notifications, privacy and trust. |

| Platform Operator | Provision schools, manage plans/configuration, support incidents and tenant lifecycle. | Tenant operations without routine access to student content. |




## 5. Roles and permission model

A user identity is global; membership and permissions are school-specific. A user may have more than one role or belong to more than one school. Platform Super Admin is a platform-level role and is not a normal school role.


| Capability | Platform Super Admin | School Admin | Principal | Teacher | Student | Parent |

|---|---|---|---|---|---|---|

| Create/suspend school | Yes | No | No | No | No | No |

| Manage school profile, campus and academic setup | Support only | Yes | Read/approve | No | No | No |

| Manage students, guardians and staff | Support only | Yes | View/approve | Assigned class read | Own profile | Linked child read |

| Take/edit attendance | No | Override with audit | Approve reopen/correction | Assigned sections | No | View linked child |

| Publish resources/assignments/tests | No | No | Policy/oversight | Assigned classes | Submit/attempt | View linked child |

| View school-wide analytics | Platform operational metrics only | Yes | Yes | Assigned classes | Own progress | Linked child summary |

| Manage roles and permissions | No student-content access by default | Yes | Limited delegated | No | No | No |



Authorization must be enforced by the Quarkus backend at both route and object/service level. Hiding screens in Flutter is not a security control. Parent access must be validated against the active guardian–student link on every request.


## 6. Scope and release phases


| Release | Included capabilities | Exit criteria |

|---|---|---|

| P0 — Pilot MVP | School setup; identities and roles; students/guardians/staff; academic years/grades/sections/subjects; teaching assignments; timetable basics; manual attendance; resources/PDF/images/text/links; assignments and submissions; question bank; MCQ/short/long assessments; parent/student portals; announcements and push notifications; audit trail. | Pilot school can manage one academic term without using spreadsheets for the agreed P0 workflows; no critical tenant-isolation defects. |

| P1 — Academic intelligence | AI document ingestion and question drafting; teacher review queue; question provenance; topic-level analytics; attendance warning policies; enhanced parent insights; offline attendance draft and resource cache. | Teachers use AI drafts in real assessments; generated content is reviewed; analytics explain their sample size and source. |

| P2 — ERP expansion | Fees/payments; transport/GPS; admissions CRM; library; payroll/HR; certificates; richer timetable and calendar. | Each module validated against a pilot school process and support capacity. |

| P3 — Optional advanced automation | Face/photo-assisted attendance; OCR-assisted evaluation; AI learning recommendations; additional integrations. | Separate privacy/legal/security review, consent/alternative process, bias and accuracy evaluation, human verification. |




# 7. Functional requirements and acceptance criteria

Priority: P0 = required for pilot; P1 = planned after pilot validation; P2 = later expansion. “Must” statements below are testable product requirements.


| ID | Area | Priority | Requirement | Acceptance criteria |

|---|---|---|---|---|

| FR-IDENT-01 | Authentication | P0 | Users sign in through an OIDC provider using Authorization Code + PKCE. The app must not store passwords. | Given a valid identity token, API resolves the user by issuer+subject; invalid/expired token returns 401. |

| FR-IDENT-02 | School membership | P0 | Users can access only schools where they have an active membership. | A user with no active membership for X-School-Id receives 403; IDs from another school return no data. |

| FR-IDENT-03 | Role-aware UI | P0 | App presents routes/actions relevant to the active role. | Switching school/role refreshes permissions and dashboard; backend remains authoritative. |

| FR-ORG-01 | School setup | P0 | Admin manages profile, campus, academic year, grade, section, subject and timezone. | Duplicate campus/grade/subject codes are rejected with a clear validation response. |

| FR-ORG-02 | Academic structure | P0 | Admin creates sections and teaching assignments per academic year. | A teacher sees only assigned sections and subject contexts. |

| FR-PEOPLE-01 | Student records | P0 | Admin creates, edits, searches, imports and inactivates student records. | Admission number is unique within school; list APIs are paginated and filterable. |

| FR-PEOPLE-02 | Guardian links | P0 | Admin links one or more guardians to a student and sets communication permissions. | Guardian can only view linked students; access is revoked when link/membership is removed. |

| FR-PEOPLE-03 | Staff records | P0 | Admin creates staff records and may invite them to activate a login. | Staff profile can exist before a user account is activated. |

| FR-ATT-01 | Attendance session | P0 | Authorized teacher opens one session for an assigned class/date/period. | Duplicate session for same section/date/period is rejected or returns existing draft. |

| FR-ATT-02 | Attendance marking | P0 | Teacher marks PRESENT, ABSENT, LATE or EXCUSED for rostered students in bulk. | Only students enrolled in that section/year can be marked; total counts reconcile to roster. |

| FR-ATT-03 | Finalize and correct | P0 | Teacher finalizes session; edits afterward require authorized reopen/correction with reason. | Finalization captures actor/time; corrections append an audit event with before/after and reason. |

| FR-ATT-04 | Attendance notifications | P0 | Configured absence notices can be sent to permitted guardians. | Notification preference and guardian linkage are checked; delivery attempts and status are recorded. |

| FR-ATT-05 | Policy thresholds | P1 | Attendance thresholds and warning points are configurable by school/year/grade/board. | CBSE board-exam policy can be configured separately; UI shows the applicable policy and calculation basis. |

| FR-CONT-01 | Resource upload | P0 | Teacher uploads PDF, image, text or link resources and targets one or more sections. | Only allowed MIME/size files accepted; malware scan completes before publication; resource targets are checked. |

| FR-CONT-02 | Resource access | P0 | Students/parents see only published resources for their active enrollment/link. | Unpublished, expired or cross-section resource IDs cannot be downloaded. |

| FR-ASG-01 | Assignments | P0 | Teacher creates assignment with instructions, due date, marks and optional attachments. | Only assigned teacher can publish to their assigned class/subject. |

| FR-ASG-02 | Submissions | P0 | Student submits text and/or files and can see submission status. | Submission is linked to the authenticated student; resubmission rules are visible and enforced. |

| FR-ASG-03 | Review | P0 | Teacher reviews submission, awards marks and provides feedback. | Marks do not exceed max marks; reviewer and time are captured. |

| FR-EXAM-01 | Question bank | P0 | Teacher creates reusable MCQ, short-answer, long-answer and true/false items. | Question includes subject, type, marks, difficulty and optional explanation/source. |

| FR-EXAM-02 | Assessments | P0 | Teacher assembles questions into a draft assessment, configures schedule/duration and publishes. | Published assessment content is immutable for active attempts or versioned safely. |

| FR-EXAM-03 | Attempt and scoring | P0 | Student attempts an assessment; MCQs auto-score; descriptive answers wait for teacher review. | Attempt timestamps, status and answers persist; duplicate submit is idempotent. |

| FR-AI-01 | AI generation job | P1 | Teacher requests questions based on an authorized resource, grade/subject, question mix and difficulty. | API returns job ID quickly; status progresses queued/running/succeeded/failed; failure is recoverable. |

| FR-AI-02 | Teacher review gate | P1 | Teacher can edit, approve or reject each generated candidate. | No AI-generated item enters the published bank or assessment until approved by a teacher. |

| FR-AI-03 | Provenance | P1 | Generated questions retain source resource/page and prompt/model version. | Teacher can inspect source references; unsupported candidates are flagged or rejected. |

| FR-AN-01 | Student analytics | P1 | Student/parent sees subject and topic progress based on reviewed attempts. | Small sample sizes display an “indicative/low sample” warning; analytics do not claim diagnosis. |

| FR-COM-01 | Announcements | P0 | Authorized staff publish school or section announcements. | Audience resolution is server-side; publish/expiry times use school timezone. |

| FR-COM-02 | Notifications | P0 | Users receive in-app notifications and eligible push notifications. | Inbox persists independently of FCM; duplicate delivery does not create duplicate inbox items. |

| FR-AUD-01 | Audit trail | P0 | Sensitive changes to attendance, marks, membership, permissions and student profile are auditable. | Audit actor, action, entity, timestamp, request ID and minimal before/after values are retained. |

| FR-PRIV-01 | Privacy controls | P0 | School can manage notices, guardian links, consent evidence, data requests and retention configuration. | Consent is purpose-specific and revocation is traceable; legal policy is configurable and reviewed. |

| FR-OFF-01 | Selective offline mode | P1 | Teacher can draft attendance from a previously cached roster while offline. | Pending changes are visibly unsynced; retry uses idempotency key; finalization happens only after server confirmation. |




# 8. Core user journeys


## 8.1 School onboarding and data setup

1.  Platform operator provisions a school tenant, creates the first School Admin membership and applies the correct timezone/locale.

2.  Admin configures campus, academic year, grades, sections and subjects; imports students and guardians using a validated CSV template.

3.  System presents row-level import errors before commit; a successful import creates student, guardian links and enrollment records without duplicates.

4.  Admin creates staff and teaching assignments, then activates teacher invitations.

5.  Principal verifies class rosters and attendance/assessment policies before the first day of use.


## 8.2 Teacher prepares material and an assessment

1.  Teacher opens an assigned section/subject and uploads a PDF, image, text note or approved external link.

2.  File is stored privately, scanned and extracted; teacher publishes the learning resource to selected sections.

3.  Teacher requests an AI question draft by count, type, difficulty, language and Bloom level (P1).

4.  AI job runs asynchronously; teacher reviews source-page provenance, edits wording/answers and approves candidates.

5.  Teacher assembles approved questions into an assessment, sets schedule, duration and marks, then publishes.

6.  Students receive an announcement/in-app notification; parents can see relevant schedule information if enabled.


## 8.3 Student attempts a test and receives feedback

1.  Student sees only assessments for active enrollment and eligible schedule window.

2.  Starting the test creates an attempt; server controls the allowed start/end time and attempt count.

3.  MCQ responses are auto-scored; short/long answers enter teacher review unless an explicitly approved rubric flow is later added.

4.  After release, results and explanations appear in student view; parent view follows school policy.

5.  Analytics aggregate attempts by subject/topic and communicate sample size and trend, not a simplistic “weak student” label.


## 8.4 Teacher takes attendance

1.  Teacher chooses assigned class and attendance date/session; backend checks timetable/assignment and active enrollment roster.

2.  Roster opens with an explicit unmarked state. Teacher marks statuses and can bulk set PRESENT with individual exceptions.

3.  Teacher saves draft, reviews counts, then finalizes. The server timestamps and records the finalizer.

4.  Absence alerts are queued for guardians who are authorized to receive them; delivery state is visible to admins.

5.  A finalized record can only be changed through an authorized correction/reopen flow with a reason and audit event.


## 8.5 Parent checks a linked child

1.  Parent signs in and sees only children connected through verified guardian links.

2.  Parent selects a child and sees attendance, due assignments, published resources, results and announcements according to school permissions.

3.  Parent submits a leave request; teacher/admin reviews it and a decision is notified.

4.  A removed guardian link or deactivated account blocks subsequent access immediately, subject to token/session revocation strategy.


## 9. Product rules and edge cases

- Academic year is explicit on enrollment, teaching assignment, resources, attendance and assessment; never infer current class from a free-text grade label.

- A student may have only one active section enrollment per academic year unless an authorized transfer workflow closes the former enrollment first.

- A student cannot be added to attendance outside the session section roster. Transfer and late-join cases use an explicit enrollment effective date.

- School timezone governs school calendar dates, lesson times and notification schedule; APIs store timestamps in UTC and serialize ISO 8601.

- An assessment may be published only if its question set, marks total, schedule and audience are valid. Published versions are locked for attempts.

- Do not reveal correct answers before result release. Enforce on the server, not only by Flutter widgets.

- Parents may be linked to multiple students and students may have multiple guardians. Communication permissions are per link and purpose.

- A file is not readable until upload completion and safety scan pass. Signed URLs are short-lived and access is checked before issuance.

- Notifications are durable in-app records; FCM is a delivery channel, not the system of record.


# 10. Non-functional requirements


| Area | Initial target / requirement | Verification |

|---|---|---|

| Performance | P95 <= 500 ms for common reads and <= 800 ms for common writes under agreed pilot load, excluding file transfer and AI provider time. | k6/Gatling load tests with representative class roster, dashboard and attendance traffic. |

| Pilot load | Plan for 300 concurrent active client sessions during peak school windows; verify with pilot usage profile. | Load test, soak test and database connection pool review. |

| Scalability | Stateless Quarkus API replicas; no in-memory session dependency; object storage externalized. | Run 2+ API replicas and confirm shared state behavior. |

| Availability | Target 99.5% monthly availability for pilot once production operations are staffed. | Uptime checks, incident log and deployment rollback exercise. |

| Recovery | Initial operational objective: RPO <= 15 minutes and RTO <= 4 hours; confirm based on hosting and backup cost. | Restore drill from encrypted backup; verify attachments and database consistency. |

| Security | TLS; OIDC PKCE; least privilege; tenant isolation; secure headers; secret manager; dependency scanning; no production credentials in repo. | SAST/DAST, dependency scan, threat model and penetration test before broad release. |

| Privacy | Minimize child data, purpose-limit processing, guardian-aware access, retention schedule, data request workflow. | Privacy impact assessment and counsel review before production launch. |

| Accessibility | WCAG 2.1 AA target for core workflows where feasible; scalable text, contrast, keyboard/focus, screen-reader labels. | Manual assistive-tech walkthrough and automated accessibility checks. |

| Localization | No hard-coded UI strings; dates/numbers/timezone and Unicode-safe data. | Locale test for English plus one Indian language before adding translations. |

| Reliability | Idempotent writes for attendance bulk save, assignment submission, test submission and notification enqueue. | Retry/duplicate-request tests. |

| Maintainability | Module ownership, architecture tests, OpenAPI contract tests, Flyway migrations and defined code-review rules. | CI gates and architecture dependency tests. |

| Observability | Structured logs with trace/request IDs, metrics, traces, health checks and tenant-safe operational dashboards. | Alert tests and incident simulation. |




## 11. Security, privacy and child-data safeguards

- Use OIDC Authorization Code + PKCE on Flutter. Store tokens in platform-secure storage; do not implement password hashing or refresh-token lifecycle in the school application.

- Quarkus validates issuer, audience, expiry and signature. Map `(issuer, subject)` to a local user; authorization is checked against live school membership and permissions.

- Treat `X-School-Id` only as a requested context selector. Resolve and validate it against membership on every request; never accept `schoolId` from a request body as authority.

- Use composite tenant-aware foreign keys and tenant-scoped repository methods. Add negative tests that attempt cross-school access with guessed IDs, nested IDs and manipulated query parameters.

- Do not protect sensitive endpoints exclusively through URL-path matching. Combine authentication, method/resource-level permission checks and object-level authorization. Keep Quarkus on the latest patched LTS maintenance release.

- Collect only fields needed for school operations. Avoid exposing student phone/email, guardian contact details or sensitive notes in general analytics responses.

- Define separate purpose notices and consent/authorization handling for optional processing. The exact roles of school and SaaS provider under applicable Indian law need legal review.

- The DPDP Act/Rules have phased commencement provisions. Design notice, consent, withdrawal, child-data handling, security safeguards and data-principal request workflows now; obtain current legal advice on obligations and effective dates before production processing [R10].

- Attendance photo/face matching is excluded from P0. Any future biometric feature requires a distinct privacy impact/legal review, clear school and guardian information, appropriate consent or other lawful basis, manual alternative, retention/deletion policy, access logs and human verification.

- Keep audit events append-only from application perspective. Restrict audit access and redact secrets/irrelevant personal data from before/after JSON.

- Private object storage, short-lived upload/download URLs, MIME allow-list, size limits, malware scanning and file ownership checks are mandatory.


## 12. Attendance policy and Indian school context

Attendance is a configurable school policy, not a universal hard-coded constant. The CBSE circular dated 9 December 2026 reiterates a 75% minimum attendance requirement for eligibility in Class X/XII board examinations for the 2026–27 session, subject to the stated condonation provisions. The product should allow policies by board, grade, academic year and effective date; it must not assume this rule applies identically to every class or board [R11].

- Store raw daily/period attendance events; compute percentage against a configurable working-day/session basis.

- Show the calculation period, eligible working days, absences and approved exclusions alongside the percentage.

- Generate warning events based on school-configured thresholds and preserve evidence of parent communication.

- Teacher confirmation is the authoritative MVP action; any future photo recognition may suggest entries but cannot silently finalize a register.


## 13. AI product requirements

AI is an assistive workflow that reduces teacher preparation time. It is not an autonomous teacher, examiner or authoritative source of curriculum truth.


| Step | System behavior | Required guardrail |

|---|---|---|

| 1. Upload | Teacher selects a published/owned resource and the target class/subject. | Authorization, ownership, file scan and supported format checks. |

| 2. Extract | Extract text, headings and page boundaries; OCR scanned pages as a separate processing step. | Preserve page references; flag low-quality extraction and unsupported content. |

| 3. Generate | Call configured LLM provider with constrained structured output. | Prompt/model version, timeout, token/cost budget and retry policy. |

| 4. Validate | Validate schema, option count, answer key, difficulty, marks and source references. | Reject malformed or unsupported candidate questions; deduplicate near-identical drafts. |

| 5. Review | Display candidate, source excerpt/page, answer and explanation to teacher. | Teacher can edit, approve or reject. No silent publication. |

| 6. Publish | Approved candidates become question-bank records and can be added to assessment. | Approved-by, timestamp, source resource and AI job provenance retained. |

| 7. Improve | Collect opt-in, privacy-safe feedback on usefulness/corrections. | Do not train provider models on student data by default; contractually verify data handling. |




## AI acceptance targets

- Question generation is asynchronous; request returns a job identifier without waiting for the LLM response.

- For each candidate, return question type, prompt, options (where applicable), expected answer, explanation, marks, difficulty, Bloom level and source page/reference.

- If source extraction confidence is low, show a warning and block one-click approval until the teacher inspects the source.

- The system must not invent syllabus alignment or claim curriculum compliance without an explicit curriculum mapping source.

- The teacher is always the publisher of generated content. Long-answer grading stays teacher-reviewed in MVP.


## 14. Product metrics and success criteria


| Metric | Definition | Pilot target (hypothesis) |

|---|---|---|

| Teacher weekly active rate | Teachers active in at least one core teaching workflow per week. | >= 70% of invited active teachers by week 6. |

| Attendance completion | Scheduled class sessions finalized on the same school day. | >= 95% after stabilization. |

| Resource adoption | Published resources opened by at least one intended student. | >= 70% of published resources within 7 days. |

| Assignment completion visibility | Submissions/status visible without spreadsheet reconciliation. | 100% of P0 assignments have a system status. |

| Assessment setup time | Teacher time from opening test builder to publish-ready draft. | Median < 10 minutes for a 20-question MCQ test after onboarding. |

| AI edit acceptance | Approved generated questions / reviewed candidate questions. | Track baseline first; no pass/fail target until sampled. |

| Notification reliability | In-app notifications created successfully; channel delivery tracked separately. | >= 99.5% durable inbox creation for committed events. |

| Support friction | Support tickets per 100 weekly active users. | Trend downward each pilot week; classify by cause. |



Targets are product hypotheses for a pilot, not claims about achieved performance. Agree on event definitions and reporting windows before collecting metrics.


# Part B — Technical Architecture


## 15. Technology baseline


| Layer | Baseline | Decision notes |

|---|---|---|

| Runtime | Java 21 LTS | Use a supported JDK distribution and pin container/runtime versions. |

| Backend framework | Quarkus 3.40 LTS stream; at research time 3.40.2.1 emergency patch released 15 Dec 2026. | Use latest verified 3.40 maintenance/security patch at implementation; do not freeze an old patch. 3.40 LTS maintenance is listed through 30 Sep 2027 [R1,R2]. |

| Frontend | Flutter 3.50 stable line as shown in official stable release notes. | Pin exact SDK/patch in CI; upgrade through a tested dependency cadence [R9]. |

| State management | Riverpod (Flutter) | Use immutable view state and feature-scoped providers; keep business logic outside widgets. |

| Navigation | go_router | Role-aware route groups and guarded navigation; backend authorization still mandatory. |

| Networking | Dio | Central token, school-context, request-ID and problem-details interceptors. |

| Local persistence | Drift/SQLite | Cache approved read-only content and selected offline drafts; use schema migrations. |

| Database | MySQL 8.4 LTS | Relational source of truth; transactional constraints and tenant-aware indexes. |

| ORM | Hibernate ORM with Panache repository pattern | Keep Panache entities in infrastructure; domain model is not a persistence entity [R3]. |

| Migrations | Flyway | Versioned `V...__...sql` scripts; production migrations are reviewed and forward-only [R5]. |

| Identity | OIDC provider (Keycloak or managed equivalent) | Flutter PKCE sign-in; Quarkus bearer-token validation [R4]. |

| Files | Private S3-compatible object storage | MySQL holds metadata; use signed URLs, scan and verify ownership. |

| Notifications | Firebase Cloud Messaging + durable in-app inbox | FCM is a delivery adapter, not the system of record. |

| Cache | Redis, selectively | Cache reference data and apply throttling; do not store authoritative attendance/marks here. |

| AI | Provider-neutral LLM adapter + extraction pipeline | Asynchronous job model with budget, validation, provenance and teacher review. |

| Deployment | Docker on managed VM/container platform initially | Keep Kubernetes optional until ops/scale justify it. |




## 16. High-level system architecture

Flutter clients call a versioned Quarkus REST API. Quarkus validates OIDC bearer tokens, resolves the active school membership, applies authorization and invokes a module use case. The application stores transactional records in MySQL, binary assets in private object storage and durable background work through an outbox/worker mechanism. AI and notification providers are adapters behind internal interfaces.

Figure 1. Logical system architecture (initial modular-monolith deployment).


## 17. Backend project structure — Quarkus

Root package: `com.acme.schoolplatform`. Keep modules domain-aligned. A feature module owns its REST resources, use cases, domain model, repository ports and persistence adapters. The complete tree is also provided in `docs/architecture/backend-structure.md`.

backend/

pom.xml

src/main/java/com/acme/schoolplatform/

SchoolPlatformApplication.java

shared/

api/ auth/ tenancy/ persistence/ files/ messaging/ observability/ validation/

identity/

api/rest/ application/ domain/ infrastructure/persistence/

schoolconfig/

api/rest/ application/ domain/ infrastructure/persistence/

people/

api/rest/ application/ domain/ infrastructure/persistence/

teaching/

api/rest/ application/ domain/ infrastructure/persistence/

attendance/

api/rest/ application/ domain/ infrastructure/persistence/

content/

api/rest/ application/ domain/ infrastructure/

assignments/

api/rest/ application/ domain/ infrastructure/persistence/

assessment/

api/rest/ application/ domain/ infrastructure/persistence/

ai/

api/rest/ application/ domain/ infrastructure/

analytics/

api/rest/ application/ infrastructure/

communication/

api/rest/ application/ domain/ infrastructure/

auditprivacy/

api/rest/ application/ domain/ infrastructure/persistence/

src/main/resources/

application.properties

db/migration/

prompts/ templates/

src/test/java/com/acme/schoolplatform/

unit/ integration/ security/ contract/ architecture/


## 17.1 Module responsibilities


| Module | Owns | Main use cases |

|---|---|---|

| identity | Users, school memberships, roles and permissions | Resolve current user, invite member, activate/deactivate membership, assign role. |

| schoolconfig | School, campus, academic year, grades, sections, subjects | Configure school and academic structures. |

| people | Student, guardian, staff, enrollment | Create/update profiles, link guardians, enroll/promote/transfer. |

| teaching | Teaching assignments and timetable | Assign teachers to section/subject; read schedules. |

| attendance | Attendance session, records, leave and policy | Open, mark, finalize, correct, summarize and notify. |

| content | File lifecycle and learning resources | Create signed upload intent, scan, publish resource and target sections. |

| assignments | Assignment and submission | Publish work, submit, review, return feedback. |

| assessment | Question bank, assessment, attempt and scoring | Compose/publish test, start attempt, submit, review and release results. |

| ai | AI jobs, prompts, candidate output and reviews | Extract, generate, validate, review and commit approved questions. |

| analytics | Read models and aggregates | Attendance summary, score/topic trend and class dashboard. |

| communication | Announcements, inbox and outbound delivery | Resolve audience, enqueue notifications, track delivery. |

| auditprivacy | Audit events, consent evidence and privacy requests | Audit, data request workflow, retention and export controls. |




## 17.2 Package dependency rules

1.  `api.rest` depends on `application` and DTOs; it never returns Hibernate entities.

2.  `application` orchestrates use cases and transactions; it depends on domain abstractions.

3.  `domain` contains business rules and has no Quarkus/Hibernate/provider dependency.

4.  `infrastructure` implements repository and provider ports; adapters are replaceable.

5.  Cross-module interaction uses a published application facade or event contract; never import another module’s persistence entity.

6.  Use Panache repository style rather than exposing Active Record entities across layers. Quarkus documents both approaches [R3].


## 17.3 Required Quarkus extensions


| Extension / integration | Purpose |

|---|---|

| quarkus-rest-jackson | REST resources and JSON serialization. |

| quarkus-hibernate-orm-panache | JPA/Hibernate ORM and repository implementation. |

| quarkus-jdbc-mysql | MySQL JDBC datasource. |

| quarkus-flyway + MySQL Flyway module | Schema migrations. |

| quarkus-oidc | JWT bearer token validation against OIDC provider. |

| quarkus-hibernate-validator | Bean/request validation. |

| quarkus-smallrye-openapi | OpenAPI documentation. |

| quarkus-micrometer-registry-prometheus | Metrics scrape endpoint. |

| quarkus-opentelemetry | Trace propagation and spans. |

| quarkus-scheduler / quarkus-quartz | Simple periodic work or durable clustered schedules; persistent notifications/AI jobs should use outbox/queue, not only in-memory scheduling [R6]. |




# 18. Flutter project structure

One Flutter application serves all user roles. The role determines the route shell and allowed actions; common domain features such as profile, notifications, files and school context are shared. The complete tree is in `docs/architecture/flutter-structure.md`.

frontend/

pubspec.yaml  analysis_options.yaml  assets/

lib/

main.dart  bootstrap.dart

app/

school_platform_app.dart  app_router.dart  app_theme.dart  route_guards.dart

core/

config/ network/ auth/ tenancy/ database/ sync/ files/

notifications/ permissions/ analytics/ errors/ utils/

shared/

design_system/ widgets/ models/ formatting/

features/

sign_in/ school_switcher/ dashboard/

students/ guardians/ staff/ academics/ timetable/

attendance/ learning_resources/ assignments/ question_bank/

assessments/ ai_question_generator/ student_progress/

announcements/ notifications/ profile_settings/ admin_reports/

test/unit/ test/widget/ test/integration/ integration_test/


## 18.1 Feature architecture

features/<feature>/

data/

datasources/       # remote API and local SQLite

models/            # API DTOs / generated serializers

repositories/      # repository implementations

domain/

entities/

repositories/      # abstract source-of-truth contracts

use_cases/         # only for complex multi-step rules

presentation/

view_models/       # Riverpod state controllers

screens/

widgets/

Flutter’s official architecture guidance recommends separating UI and data layers, using views/view models and repositories/services, with dependency injection and `go_router` as recommended practices [R7,R8]. Apply the pattern pragmatically: CRUD features do not need needless use-case classes.


## 18.2 Role route map


| Route group | Primary screens |

|---|---|

| /teacher | Dashboard; My classes; Attendance; Resources; Assignments; Question bank; Assessments; Class performance. |

| /student | Dashboard; Timetable; Resources; Assignments; Assessments; Results; Progress. |

| /parent | Linked children; Attendance; Homework; Announcements; Results; Leave requests. |

| /admin | School setup; Users; Students; Staff; Academics; Imports; Policies; Reports. |

| /principal | School attendance overview; Academic progress; Class/teacher dashboards; Approvals. |




## 18.3 Offline strategy

- Cache timetable, published notes, assignment instructions and recent results using Drift/SQLite; define local expiry and logout wipe behavior.

- Allow teacher attendance draft only from a roster downloaded for the correct date/class. Keep status visibly pending sync.

- Generate a client operation UUID and Idempotency-Key for each queued write. Server returns the authoritative state.

- If the session was finalized or enrollment changed, return 409 with a conflict code; teacher/admin resolves it explicitly.

- Do not enable offline publishing of marks, role changes, payments or other high-impact operations in MVP.


## 18.4 Flutter Web validation gate

Flutter Web is the initial cross-platform choice, but prove the admin experience before building the entire administration portal around it. Prototype server-side paginated 1,000-row search, keyboard navigation, bulk import, marks entry, print/export and accessibility. Keep the API client-agnostic so a separate React web client remains an option without backend redesign.


# 19. MySQL data model

The complete reference DDL is in `database/reference/schema.sql`. It uses a shared schema with `schools` as the tenant root and mandatory `school_id` on school-owned tables. IDs are `BIGINT AUTO_INCREMENT` (Java `long`) assigned by MySQL, and foreign keys are `BIGINT` (ADR-018).


## 19.1 Entity catalogue


| Domain | Tables | Relationship / purpose |

|---|---|---|

| Tenant and identity | schools, users, school_memberships, school_roles, membership_roles | A school is one tenant. A global user can have memberships in multiple schools. |

| School structure | campuses, academic_years, grade_levels, sections, subjects | Configuration data owned by one school. |

| People | students, guardians, student_guardians, staff | Student and guardian identity are distinct; users can be linked when they activate accounts. |

| Enrollment and teaching | student_enrollments, teaching_assignments, timetable_entries | Enrollment is year-specific; teaching assignment joins staff, section, subject and year. |

| Attendance | attendance_sessions, attendance_records, attendance_policies, attendance_alert_events, leave_requests | Session is the aggregate; records store student status; policy is configurable. |

| Files and content | file_assets, learning_resources, resource_targets | Binary object is private storage; metadata and resource audience are relational. |

| Assignments | assignments, assignment_submissions, assignment_files, submission_files | One submission per student/assignment at a time; history can be added if resubmission versioning is required. |

| Assessment | question_bank_items, question_options, assessments, assessment_questions, assessment_attempts, attempt_answers | Question bank separates authored content from assessment composition and student attempts. |

| AI | ai_jobs | Queue, provider/model/prompt version, source and structured candidate output; approval writes to question bank. |

| Communication | announcements, announcement_targets, notifications, notification_deliveries, user_devices | Durable inbox + delivery records; audience resolved server-side. |

| Governance/reliability | consent_records, privacy_requests, audit_events, outbox_events, idempotency_records | Traceability, privacy workflow, reliable async events and safe request retries. |




## 19.2 Key relationship map

SCHOOLS (tenant root)

├── school_memberships ── USERS ── user_devices

│      └── membership_roles ── school_roles

├── campuses ── students ── student_guardians ── guardians

│                  └── student_enrollments ── academic_years / sections

├── grade_levels ── sections ── teaching_assignments ── staff / subjects

│                                    ├── timetable_entries

│                                    ├── attendance_sessions ── attendance_records

│                                    ├── assignments ── assignment_submissions

│                                    └── assessments ── assessment_questions

├── file_assets ── learning_resources ── resource_targets ── sections

├── question_bank_items ── question_options

├── assessments ── assessment_attempts ── attempt_answers

├── ai_jobs ── (approved questions retain source job provenance)

└── announcements / notifications / audit_events / consent_records


## 19.3 Data integrity and tenancy rules

- Use composite unique keys `(school_id, id)` and composite foreign keys `(school_id, referenced_id)` for school-owned relationships. This prevents accidental cross-tenant foreign-key links.

- Every tenant-owned query includes the resolved school ID. A repository method must accept a `SchoolContext` or a school-scoped identifier, never silently query globally.

- Users and device tokens are global identity records; verify the user has an active school membership before returning any school-specific record.

- Use explicit status enums and effective dates; prefer soft deactivation over destructive deletion for records required by school history.

- Use UTC timestamps (`DATETIME(6)`/`TIMESTAMP(6)`) and school timezone for presentation and date-boundary calculations.

- Keep audit/outbox/idempotency tables indexed for operational reads and scheduled cleanup; apply retention rules before purging.

- For large analytics, add aggregate/read-model tables only after query patterns and scale are measured; transactional tables remain source of truth.


## 19.4 Important database design notes

- The reference SQL uses `BIGINT AUTO_INCREMENT` primary keys and `BIGINT` foreign keys (ADR-018). API ids are `int64` limited to 2^53 - 1 so they stay exact on Flutter web. Ids are guessable, so authorization never relies on an id being unknown.

- The `schools` row is the tenant. A future enterprise deployment may add database-per-tenant routing, but the application contracts should not expose storage topology.

- Some cross-record rules (no overlapping teacher timetable periods, no second active enrollment in the same year) require transaction-level validation in addition to unique indexes.

- Financial/payment tables are intentionally excluded until fee collection is approved as a product phase. Do not mix future payment status into attendance or student profile tables.

- Schema is a design baseline and must be reviewed against the exact MySQL patch, migration order, ORM mappings and query plans before production use.


# 20. API contract design


## 20.1 Contract conventions


| Concern | Contract |

|---|---|

| Base path | `/api/v1`; breaking changes require a new major version or versioned resource strategy. |

| Authentication | `Authorization: Bearer <OIDC access token>`; Flutter uses PKCE. No application-managed password endpoint. |

| School context | `X-School-Id: <school id>` (positive integer) selects context; server confirms active membership and permission on every request. |

| Request tracing | `X-Request-Id` accepted or generated; returned in response and logs. |

| Idempotency | `Idempotency-Key` for create/bulk attendance, submissions, assessment submit and other retry-prone writes. |

| Pagination | `page` zero-based, `size` default 20, maximum 100; stable sort by allow-listed fields. |

| Date/time | Date = ISO 8601 `YYYY-MM-DD`; timestamps = ISO 8601 UTC; school timezone drives local calendar logic. |

| Errors | RFC 9457-style `application/problem+json` with `code`, safe `detail`, `traceId` and optional `fieldErrors`. |

| Tenant data | Do not accept `schoolId` in body as authority. The server populates school ownership from `SchoolContext`. |

| Files | Signed short-lived upload/download URLs; API stores metadata, ownership, checksum, scan state and object key. |




## 20.2 Endpoint catalogue


| Domain | Endpoints | Purpose |

|---|---|---|

| Identity | GET /me; GET /dashboard | Current identity, memberships and role-aware dashboard. |

| School config | GET/PATCH /school/profile; GET/POST /campuses; GET/POST /academic-years; GET/POST /grade-levels; GET/POST /sections; GET/POST /subjects | School setup and academic structure. |

| People | GET/POST /students; GET/PATCH /students/{id}; GET/POST /staff; POST /guardians; GET/PUT /students/{id}/guardians | Student, staff and guardian records. |

| Enrollment/teaching | POST /student-enrollments; GET/POST /teaching-assignments; GET /me/teaching-assignments | Year enrollment and teaching assignments. |

| Attendance | GET/POST /attendance/sessions; PUT /attendance/sessions/{id}/records; POST /attendance/sessions/{id}/finalize; GET /students/{id}/attendance-summary; GET/POST /leave-requests; POST /leave-requests/{id}/decision | Attendance session workflow, guardian leave requests and summary. |

| Files/resources | POST /files/upload-intents; POST /files/{id}/complete; GET/POST /resources | Secure upload and learning resource publication. |

| Assignments | GET/POST /assignments; GET/POST /assignments/{id}/submissions; POST /assignments/{id}/submissions/{submissionId}/review | Assignments and submission lifecycle. |

| Assessment | GET/POST /question-bank; PATCH /question-bank/{id}; GET/POST /assessments; POST /assessments/{id}/publish; POST /assessments/{id}/attempts; POST /assessment-attempts/{id}/submit | Question bank, scheduled tests and attempts. |

| AI | POST/GET /ai/question-generation-jobs; GET /ai/jobs/{id}; POST /ai/jobs/{id}/review | Asynchronous AI draft generation and teacher approval. |

| Analytics | GET /analytics/sections/{id}/performance; GET /analytics/students/{id}/progress | Class and student read models. |

| Communication | GET/POST /announcements; GET /notifications; POST /notifications/{id}/read; POST/DELETE /devices | Announcements, durable inbox and device registration. |




## 20.3 Example: mark a class attendance roster

PUT /api/v1/attendance/sessions/2df.../records

Authorization: Bearer <access-token>

X-School-Id: 9cb...

Idempotency-Key: attendance-2026-12-15-8a...

Content-Type: application/json

{

"records": [

{ "studentId": "a12...", "status": "PRESENT" },

{ "studentId": "b34...", "status": "ABSENT", "note": "Parent to be notified" },

{ "studentId": "c56...", "status": "LATE" }

]

}

200 OK

{

"sessionId": "2df...",

"savedCount": 3,

"totalCount": 3,

"statusCounts": { "PRESENT": 1, "ABSENT": 1, "LATE": 1 }

}


## 20.4 Example: request AI question drafts

POST /api/v1/ai/question-generation-jobs

Authorization: Bearer <access-token>

X-School-Id: 9cb...

Idempotency-Key: qgen-resource-7d...

Content-Type: application/json

{

"resourceId": "7d1...",

"subjectId": "9f2...",

"targetSectionId": "cc3...",

"chapterLabel": "Fractions",

"questionCounts": { "mcq": 10, "shortAnswer": 5, "longAnswer": 2 },

"difficultyMix": { "easy": 30, "medium": 50, "hard": 20 },

"bloomLevels": ["UNDERSTAND", "APPLY", "ANALYZE"],

"language": "en",

"maxSourcePages": 20

}

202 Accepted

{ "id": "job-uuid", "jobType": "QUESTION_GENERATION",

"status": "QUEUED", "progressPercent": 0 }


## 20.5 API security and consistency rules

- Do not disclose whether an arbitrary foreign-school identifier exists; return a consistent 404/403 policy that avoids ID enumeration.

- Enforce parent-to-student links and teacher-to-section assignments in use-case/service code before entity retrieval/serialization.

- Bulk attendance validates all records first, then commits atomically or returns item-specific validation errors; define whether partial success is allowed (MVP: all-or-nothing).

- Assessment submit is idempotent: the first accepted submit closes the attempt; later identical retries return the existing receipt, changed resubmissions are rejected.

- Use optimistic locking/version fields on editable records where concurrent editing is likely; return 409 on stale version.

- Never expose correct answers or AI internal reasoning in student responses. Return teacher-approved explanations only after result release.


# 21. Background jobs, messaging and AI execution


## 21.1 Outbox pattern

A database transaction that creates an attendance notification, assignment alert or AI job must also write an `outbox_events` row in the same transaction. A worker claims pending rows, dispatches the event and marks success/retry with backoff. This avoids the dual-write failure where MySQL commits but a message provider call fails.


## 21.2 AI job lifecycle

QUEUED -> RUNNING -> SUCCEEDED -> REVIEWED

|             \-> CANCELLED

\-> FAILED (retryable or terminal)

- Persist job request, resource reference, requester, model/provider, prompt version, input hash, timestamps and safe error code.

- Use a durable queue/outbox; worker uses bounded concurrency, provider timeout, retry with jitter and dead-letter/manual retry path.

- Enforce per-school/user quotas and maximum page/token budgets; expose estimated usage/cost to platform operations.

- Validate the LLM response against a strict schema. Reject unknown fields, incomplete MCQs, multiple correct answers when one is expected and missing provenance.

- Teacher review is a separate authenticated command; approval is recorded before the question-bank transaction.


## 21.3 Scheduled and recurring jobs

- Attendance risk calculation and warning generation (school policy/timezone aware).

- Scheduled announcement publication and expiry.

- Notification retry and stale device-token cleanup.

- AI job timeout/retry and stale-job recovery.

- Daily aggregate/read-model refresh for school dashboards when needed.

Use Quarkus Scheduler for simple single-instance periodic tasks. For persisted clustered schedules, Quarkus documents Quartz as the more advanced option. Durable event work should still use an outbox/queue and idempotent handlers [R6].


# 22. Deployment, environments and operations


## 22.1 Initial deployment topology

Internet / Mobile / Browser

| HTTPS

Reverse proxy / WAF

|

Quarkus API replicas (Docker) ---- OIDC provider

|

+---- MySQL primary + managed backups

+---- Redis (optional cache)

+---- Private object storage

+---- Outbox / worker process

|---- LLM provider

|---- FCM / email / SMS adapters

Observability: metrics + traces + centralized structured logs


## 22.2 Environments


| Environment | Rules |

|---|---|

| Local development | Docker Compose for MySQL/Redis/object-store emulator/OIDC; synthetic student/parent data; fake provider adapters. |

| CI test | Ephemeral database, Flyway migration test, unit/integration/API contract/security tests; no production secrets. |

| Staging | Production-like OIDC, TLS, storage and notification provider sandbox; masked/synthetic data; migration rehearsal. |

| Production | Private networking where available, managed secrets, encrypted backups, WAF/rate limits, protected ops endpoints, alerts and rollback plan. |




### 22.2.1 Environment configuration files (owner request, 2026-12-17)

Two environments have committed configuration files now: **local** and **production**. CI uses the `test` profile and needs no file; staging files are added with the deployment work (M5).

| Setting | Local (`local`) | Production (`prod`) |
|---|---|---|
| Flutter app config | `frontend/config/local.web.json` and `local.mobile.json` (committed; localhost API, local Keycloak, dev client and redirect URIs; web and phones need different redirect URIs) | `frontend/config/prod.web.example.json` and `prod.mobile.example.json` (committed templates with placeholders); the real `prod.web.json` / `prod.mobile.json` are created at build time and git-ignored |
| How the app is run or built | `flutter run -d chrome --web-port=3000 --dart-define-from-file=config/local.web.json`; phones use `config/local.mobile.json` | `flutter build web --release --dart-define-from-file=config/prod.web.json`; `apk`/`appbundle`/`ipa` use `config/prod.mobile.json` |
| Backend profile | Quarkus `dev` (Compose MySQL, Redis and Keycloak; Dev UI) | Quarkus `prod` |
| Backend settings | `.env` copied from `.env.example` (dev-only values) | `.env.prod.example` (committed template); real values come from the host's secret store, never from a committed file |
| Sign-in (Keycloak) | Compose Keycloak, realm imported from `infra/keycloak` | Separately hosted Keycloak with an https-only realm and production redirect URIs (Q-SEC-5) |
| Data | Synthetic dev seed only | Real school data; backups, retention and DPDP rules apply |

Rules:
- Every value differs only through these files or environment variables; no code changes between environments.
- Production builds and the `prod` profile fail fast when a required value is missing, and require https for the API and the sign-in server.
- No secrets, tokens, passwords or real personal data are committed in any environment file. The Flutter files hold only public values (URLs and the public client id).

## 22.3 Observability

- Structured JSON logs: timestamp, level, service, traceId, requestId, schoolId (non-sensitive tenant identifier), actorId (where permitted), route template and error code.

- Metrics: request latency/error rate, DB pool saturation, slow queries, file upload/scan failures, outbox lag, notification delivery rate, AI job queue age/failure/cost.

- Traces across REST -> use case -> SQL/object store/provider adapter. Avoid logging tokens, file contents, student answers or guardian phone numbers.

- Health probes distinguish liveness from readiness; readiness checks critical dependencies without exposing operational secrets.

- Alert on cross-school authorization errors, suspicious access patterns, backup failures and overdue AI/notification queues.


## 22.4 Backup and recovery

- Automated encrypted MySQL backups and point-in-time recovery where supported.

- Object storage versioning or backup policy aligned with school retention; database restore alone is insufficient if referenced files are unavailable.

- Run restore drills and verify school data, attachment availability, audit history and tenant scoping.

- Initial RPO/RTO values are targets for infrastructure selection, not guarantees until a tested operations runbook exists.


# 23. Testing strategy and quality gates


| Test layer | Backend checks | Flutter checks |

|---|---|---|

| Unit | Domain policy, use-case behavior, calculation rules, validators, authorization decisions. | View model state transitions, repositories with fakes, formatters and validators. |

| Integration | MySQL/Flyway mapping, transaction boundaries, object storage adapter, OIDC token mapping, outbox worker. | Dio client, secure storage abstraction, SQLite migrations and offline queue. |

| Contract | OpenAPI schema validation, response/error shape, pagination and idempotency. | JSON parsing, API model compatibility, unknown/null field handling. |

| Security | Cross-tenant IDOR, role escalation, parent link bypass, stale membership, ID enumeration, signed URL misuse. | Token expiry, logout, route guard behavior, secure local cache wipe. |

| End-to-end | Onboard school -> enroll student -> take attendance -> publish note -> assign work -> test -> review results. | Teacher, student, parent and admin golden workflows across target platforms. |

| Performance | Class roster, dashboards, attendance bulk update, search and report queries under pilot load. | Cold start, large PDF, image upload/download, long lists and low-network conditions. |

| Accessibility | API errors and status semantics. | Screen reader labels, focus, contrast, text scaling, keyboard web navigation. |




## Release gates

- All P0 acceptance tests pass and no open critical/high security issue remains.

- OpenAPI lint and contract tests pass; database migrations apply cleanly from an empty database and from the prior release.

- Cross-tenant and cross-role negative tests run in CI on every change touching authorization or repositories.

- Backup restore and release rollback are rehearsed before production go-live.

- Pilot school signs off on attendance policy, parent link verification, resource access, grade visibility and support process.


## 24. Implementation roadmap


| Milestone | Work packages | Definition of done |

|---|---|---|

| M0 — Discovery and design sign-off | Pilot interviews, board policy review, workflows, UI prototype, tenant model, identity provider decision. | Approved requirements, screen map, permission matrix and acceptance scenarios. |

| M1 — Foundation | Quarkus skeleton, Flutter skeleton, OIDC, school context, CI, MySQL/Flyway, design system, error handling. | Login, school switcher, secure dashboard shell, migration and tenant-isolation tests. |

| M2 — School data | Campuses, years, grades, sections, subjects, students, guardians, staff, enrollments, teaching assignments. | Admin can configure school and import a clean pilot roster. |

| M3 — Daily teaching | Teacher home, attendance, resources, assignment creation/submission/review, announcements. | Teacher and parent workflows replace pilot spreadsheets for agreed daily operations. |

| M4 — Assessment | Question bank, assessment builder, scheduling, student attempts, MCQ scoring, descriptive review and results. | A full assessment cycle can be completed end-to-end. |

| M5 — AI and insight | Document extraction, AI jobs, candidate review, provenance, topic analytics and attendance warnings. | Teacher-approved AI questions can be used in an assessment with traceable source. |

| M6 — Hardening and pilot | Load/security/accessibility tests, backup drill, onboarding/training, telemetry, support playbook. | Pilot go-live checklist complete; no unresolved critical/high issues. |




## 25. Risks and mitigations


| Risk | Impact | Mitigation |

|---|---|---|

| Tenant leakage / IDOR | Critical privacy and trust failure. | Tenant-aware FKs, server-derived context, permission checks, systematic negative tests. |

| Poor teacher adoption | Platform becomes another data-entry burden. | Teacher co-design, fast roster workflows, bulk import, remove duplicate steps, measure time saved. |

| AI hallucination or bad answer key | Incorrect assessment content. | Source references, structured validation, teacher edit/approve, audit, no direct publishing. |

| Flutter Web admin friction | Slow or inaccessible data-heavy workflows. | Early table/import/marks-entry proof of concept; API-neutral contingency. |

| Offline write conflicts | Incorrect attendance or duplicate submissions. | Constrained offline scope, idempotency, server conflict response, clear pending state. |

| Child-data or biometric compliance risk | Legal/reputational harm. | Data minimization, privacy review, consent/notice workflows, biometric exclusion from MVP. |

| Overbuilding ERP modules | Delayed pilot and unclear differentiation. | P0 scope gate; fees/transport/payroll deferred until validated demand. |

| Provider lock-in or AI cost spikes | Margin/reliability risk. | Provider adapters, quotas, budgets, model evaluation and fallbacks. |




## 26. Open decisions before implementation


| Decision | Recommended default | Owner / validation |

|---|---|---|

| Pilot school board and grade range | CBSE-compatible policy model, board-configurable. | Product owner + school principal |

| School tenant model | One school tenant may contain multiple campuses. | Product owner |

| OIDC provider | Keycloak for self-hosted control or a managed OIDC provider for reduced ops. | Engineering + security |

| Flutter Web scope | One Flutter app for MVP; test admin tables before committing. | Frontend lead |

| School roster import format | CSV template with preview, error report and idempotent import. | School admin |

| Guardian verification | School-admin verified contact/link before parent data access. | School operations + privacy counsel |

| Attendance calculation | Policy configured by board/year/grade and effective dates. | Principal + board-policy owner |

| AI provider and document OCR | Provider-neutral adapter; approve provider data-processing terms. | Engineering + privacy counsel |

| Hosting/data residency | Select region/provider after school contracts and legal review. | Platform owner |

| Fees/payments | Exclude until pilot explicitly prioritizes it. | Product owner |

| Biometric attendance | Keep out of MVP; separate formal gate. | School + privacy/legal/security reviewers |




# 27. Companion deliverables and repository layout

The specification pack contains the following design artifacts:


| File | Purpose |

|---|---|

| School_Management_Platform_PRD_and_Technical_Architecture.docx | Human-readable product requirements and technical blueprint. |

| database/reference/schema.sql | MySQL reference schema for core academic workflows and governance foundations. |

| contracts/openapi/school-platform.yaml | OpenAPI 3.0.3 contract starter with 44 resource paths and reusable schemas. |

| docs/architecture/backend-structure.md | Complete Quarkus package tree, module boundaries and extension shortlist. |

| docs/architecture/flutter-structure.md | Complete Flutter feature tree, role route map and offline strategy. |

| docs/architecture/decisions.md | Architecture Decision Records documenting key trade-offs. |

| README.md | Pack inventory, setup notes and implementation guardrails. |




## 27.1 Suggested Git repository

school-platform/

docs/

PRD-and-Architecture.docx

backend-structure.md

flutter-structure.md

decisions.md

contracts/

openapi.yaml

database/

migrations/

V1__baseline_schema.sql

V2__...sql

backend/

pom.xml

src/main/java/...

src/main/resources/...

src/test/java/...

frontend/

pubspec.yaml

lib/...

test/...

infra/

docker-compose.dev.yml

docker/

deployment/

.github/workflows/

README.md


# 28. Definition of ready for application coding

- Pilot school and board/grade assumptions are confirmed; P0 scope is signed off.

- Role/permission matrix and guardian verification workflow are approved.

- Flutter Web proof of concept passes the high-risk admin screens.

- OIDC provider and token claims are selected; tenant context mechanism is threat-modeled.

- ERD/schema baseline reviewed; composite school foreign keys and indexes tested on MySQL.

- OpenAPI contract is linted and agreed by backend/frontend; error and pagination semantics are fixed.

- Attendance policy calculation and correction/reopen workflow approved by school leadership.

- AI provider data policy and teacher review requirements approved before any student data enters prompts.

Once these gates are met, implementation can begin with the platform foundation (M1), without prematurely building deferred ERP modules.


# Appendix A — Sources and technical references

[R1] Quarkus Releases and support status. Official current release/support matrix; Quarkus 3.40 LTS maintenance window. Official source

[R2] Quarkus 3.40.2.1 emergency release — 15 Dec 2026. Official security announcement for critical authorization-bypass fixes. Official source

[R3] Quarkus Hibernate ORM with Panache. Official repository/Active Record and ORM integration guide. Official source

[R4] Quarkus OIDC bearer-token authentication. Official bearer-token and OIDC integration guide. Official source

[R5] Quarkus Flyway guide. Official schema migration integration guide. Official source

[R6] Quarkus Scheduler reference. Distinguishes lightweight scheduler from Quartz for persisted/clustered scheduling. Official source

[R7] Flutter guide to app architecture. Official UI/data layer, views, view models, repositories and services guidance. Official source

[R8] Flutter architecture recommendations. Official recommendations for repositories, MVVM, dependency injection and go_router. Official source

[R9] Flutter stable release notes. Official stable-channel release listing; 3.50.0 shown at research time. Official source

[R10] MeitY Digital Personal Data Protection Rules, 2025. Official Gazette notification; phased commencement. Legal interpretation must be confirmed for actual launch. Official source

[R11] CBSE attendance circular, academic session 2026–27. Circular dated 9 Dec 2026; attendance requirement for Class X/XII board eligibility. Official source

Research snapshot date: 15 December 2026. Version numbers, security advisories, legislation, rules and board circulars may change. Re-check official sources at implementation and before production release.


## Appendix B — Important implementation cautions

- This is a product/engineering specification, not legal advice or a certification of compliance. Obtain counsel review for DPDP, school-board, biometric, retention and contractual duties.

- The SQL is a baseline model, not a final production migration. Confirm every constraint, index, delete/update policy and query plan with the exact MySQL version and Hibernate mapping.

- The OpenAPI file is a contract starter, not proof that endpoints exist. Lint it, generate client/server stubs if useful, and test generated clients against the contract.

- Performance, availability, recovery and adoption values are targets to validate in the pilot, not measured results.