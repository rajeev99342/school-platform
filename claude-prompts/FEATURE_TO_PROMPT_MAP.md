# Feature-to-Prompt Map — School Management Platform

> **Read this file before running the prompt sequence.** It explains exactly which prompt builds which part of the product.

## Why prompts 0, 1 and 2 did not build school features

You are correct: the first prompts are preparation work. They are not intended to create attendance, student management, notes, homework or examinations.

There are two numbering systems in this library:

- **Execution order**: the 1–55 order shown in `README.md` and `prompt-manifest.json`.
- **Prompt ID**: the filename prefix, such as `03-04` or `05-06`.

The first prompts do the following:

| Prompt ID | What it does | Does it build a school feature? |
|---|---|---|
| `00-00` | Audits the repository and prepares the implementation plan. | No — planning only. |
| `01-01` | Verifies Java/Flutter/Docker tools and creates the Maven Wrapper. | No — developer setup. |
| `01-02` | Makes the Quarkus backend start, expose health checks and use the agreed base configuration. | No — backend foundation. |
| `01-03` | Creates the Flutter app foundation, routing and base architecture. | No — frontend foundation. |
| `01-04` | Starts local MySQL and Redis through Docker Compose. | No — infrastructure. |
| `01-05` | Reviews the reference schema and converts it into Flyway migrations. | No — database foundation. |
| `01-06` | Establishes the canonical OpenAPI contract and generates the Dart API client. | No — API synchronization. |
| `01-07` | Adds CI build, test and contract checks. | No — engineering quality gates. |
| `02-01`–`02-05` | Establishes OIDC identity, school memberships, roles, tenant isolation and current-user APIs. | Foundation for sign-in and permissions; not the main school workflows. |
| `02-06` | Builds Flutter sign-in, school selection and role-aware application shells. | **Yes — first visible user-facing feature: login and role-based app shell.** |

**The first core school-administration feature is `03-01` — School and Campus Management.** The main product features follow in groups 03, 04 and 05.

---

## At-a-glance product map

| Product area | Prompt IDs | What you will have when complete |
|---|---|---|
| Developer and application foundation | `00-00`, `01-01`–`01-07` | Runnable Quarkus/Flutter base, local MySQL/Redis, migrations, generated API client and CI. |
| Login, identity and school access | `02-01`–`02-06` | Sign-in, roles, school membership, tenant isolation, school switcher and role-based home shells. |
| School administration | `03-01`–`03-08` | School setup, academic structure, staff, students, guardians, enrollment, imports, teacher assignments and timetable. |
| Daily teaching and parent communication | `04-01`–`04-08` | Teacher dashboard, attendance, alerts, file uploads, notes, homework, submissions, parent dashboard and leave requests. |
| Examinations and AI learning | `05-01`–`05-08` | Question bank, exam creation, student attempts, scoring, AI document processing/question generation, teacher approval and learning analytics. |
| Production readiness | `06-01`–`06-09` | Web admin usability, offline support, security/privacy, accessibility, monitoring, backups, deployment, UAT and go-live. |
| Future modules (not implementation prompts) | `07-01`–`07-03` | Requirements and feasibility decisions for fees, transport, library, payroll and biometric/face attendance. |
| Reusable maintenance | `99-01`–`99-05` | Add a future feature safely, fix regressions and run independent reviews. |

---

## 1. Login, identity and access features

| Feature | Prompt file | What Claude should implement |
|---|---|---|
| Identity provider selection and local authentication setup | [`02-01-oidc-provider-decision-and-local-setup.md`](02-identity-tenancy/02-01-oidc-provider-decision-and-local-setup.md) | Select/configure OIDC provider and local development setup. |
| Map OIDC account to internal user | [`02-02-global-user-identity-mapping.md`](02-identity-tenancy/02-02-global-user-identity-mapping.md) | Internal user identity records and account linking. |
| School roles and permissions | [`02-03-memberships-roles-and-permissions.md`](02-identity-tenancy/02-03-memberships-roles-and-permissions.md) | Super Admin, School Admin, Principal, Teacher, Student and Parent membership/permission model. |
| School data isolation | [`02-04-tenant-context-and-isolation.md`](02-identity-tenancy/02-04-tenant-context-and-isolation.md) | Enforce school/tenant scoping on backend requests and test cross-school access denial. |
| My profile and school memberships APIs | [`02-05-me-memberships-and-school-switching-api.md`](02-identity-tenancy/02-05-me-memberships-and-school-switching-api.md) | Current-user profile, memberships and school-switching APIs. |
| Flutter login and role dashboards/shells | [`02-06-flutter-auth-school-switcher-and-role-shell.md`](02-identity-tenancy/02-06-flutter-auth-school-switcher-and-role-shell.md) | Sign-in flow, session handling, school switcher, role-aware navigation and initial home shells. |

## 2. School administration features

| Feature | Prompt file | What Claude should implement |
|---|---|---|
| Create and manage school/campus | [`03-01-school-and-campus-management.md`](03-school-configuration/03-01-school-and-campus-management.md) | School profile, campuses, settings and admin screens. **First core business feature.** |
| Academic years, grades, sections and subjects | [`03-02-academic-years-grades-sections-subjects.md`](03-school-configuration/03-02-academic-years-grades-sections-subjects.md) | Academic-year setup and class/grade/section/subject structure. |
| Staff and teacher management | [`03-03-staff-and-teacher-management.md`](03-school-configuration/03-03-staff-and-teacher-management.md) | Staff/teacher profiles, employment details and user-account association. |
| Student and guardian records | [`03-04-student-and-guardian-records.md`](03-school-configuration/03-04-student-and-guardian-records.md) | Student profiles and guardian contact records with child-data safeguards. |
| Link parent/guardian to student | [`03-05-guardian-student-link-and-parent-authorization.md`](03-school-configuration/03-05-guardian-student-link-and-parent-authorization.md) | Verified guardian–child relationships and parent access authorization. |
| Enrollment, promotion and transfer | [`03-06-student-enrollment-promotion-and-transfer.md`](03-school-configuration/03-06-student-enrollment-promotion-and-transfer.md) | Enroll students into academic years/sections, promote and transfer them. |
| Bulk student/staff import | [`03-07-csv-import-preview-validation-and-commit.md`](03-school-configuration/03-07-csv-import-preview-validation-and-commit.md) | CSV upload, preview, row validation, error report and explicit import commit. |
| Teacher-to-class/subject assignment and timetable | [`03-08-teaching-assignments-and-timetable.md`](03-school-configuration/03-08-teaching-assignments-and-timetable.md) | Assign teachers to sections/subjects and manage timetable/conflicts. |

## 3. Teacher, student and parent daily-workflow features

| Feature | Prompt file | What Claude should implement |
|---|---|---|
| Teacher home dashboard | [`04-01-teacher-dashboard-and-assigned-classes.md`](04-daily-teaching/04-01-teacher-dashboard-and-assigned-classes.md) | Teacher's assigned classes, today's timetable, pending work and class navigation. |
| Take attendance | [`04-02-attendance-draft-roster-and-bulk-marking.md`](04-daily-teaching/04-02-attendance-draft-roster-and-bulk-marking.md) | Open a class roster, mark present/absent/late/excused, save draft and bulk update. |
| Finalize/correct attendance | [`04-03-attendance-finalization-corrections-and-audit.md`](04-daily-teaching/04-03-attendance-finalization-corrections-and-audit.md) | Finalization, authorized corrections, reason capture and immutable audit trail. |
| Notifications and absence alerts | [`04-04-outbox-notifications-and-absence-alerts.md`](04-daily-teaching/04-04-outbox-notifications-and-absence-alerts.md) | In-app inbox, reliable delivery/outbox, FCM adapter and guardian absence alerts. |
| Upload/download private documents | [`04-05-private-file-upload-and-object-storage.md`](04-daily-teaching/04-05-private-file-upload-and-object-storage.md) | Private object storage, upload/download authorization, file validation and Flutter progress. |
| Teacher notes and learning resources | [`04-06-learning-resources-and-class-distribution.md`](04-daily-teaching/04-06-learning-resources-and-class-distribution.md) | Teacher uploads PDFs/images/resources, targets a class/subject and publishes them to students. |
| Homework/assignments and student submissions | [`04-07-assignments-submissions-and-teacher-review.md`](04-daily-teaching/04-07-assignments-submissions-and-teacher-review.md) | Create/publish homework, students submit text/files, teachers review and give feedback. |
| Parent dashboard and leave requests | [`04-08-parent-child-dashboard-and-leave-requests.md`](04-daily-teaching/04-08-parent-child-dashboard-and-leave-requests.md) | Parent selects linked child, sees permitted attendance/homework/announcements and submits leave requests. |

## 4. Examination and AI features

| Feature | Prompt file | What Claude should implement |
|---|---|---|
| Question bank and manual question authoring | [`05-01-question-bank-and-question-authoring.md`](05-assessment-and-ai/05-01-question-bank-and-question-authoring.md) | Create/search/edit questions, options, answers, marks, difficulty and subject/topic metadata. |
| Create and publish examinations | [`05-02-assessment-authoring-and-publishing.md`](05-assessment-and-ai/05-02-assessment-authoring-and-publishing.md) | Teacher creates an exam from questions, sets schedule/rules and publishes it to a class. |
| Student online exam attempt | [`05-03-student-assessment-attempts-and-timing.md`](05-assessment-and-ai/05-03-student-assessment-attempts-and-timing.md) | Exam instructions, attempt start, timer, autosave, answer navigation and submission. |
| Automatic MCQ scoring and results | [`05-04-mcq-scoring-results-and-written-answer-review.md`](05-assessment-and-ai/05-04-mcq-scoring-results-and-written-answer-review.md) | Score objective questions, teacher-review written answers and release results. |
| AI background job infrastructure | [`05-05-ai-job-lifecycle-and-provider-abstraction.md`](05-assessment-and-ai/05-05-ai-job-lifecycle-and-provider-abstraction.md) | Async AI job lifecycle, provider abstraction, retries, status and audit. This is AI infrastructure, not the question-generation UI by itself. |
| Generate questions from teacher PDF/image/notes | [`05-06-grounded-document-processing-and-question-generation.md`](05-assessment-and-ai/05-06-grounded-document-processing-and-question-generation.md) | Extract uploaded learning material and generate grounded MCQ/short/long questions with source references. |
| Teacher reviews AI-generated questions | [`05-07-teacher-review-and-ai-prompt-audit.md`](05-assessment-and-ai/05-07-teacher-review-and-ai-prompt-audit.md) | Review/edit/approve/reject AI drafts before they enter the question bank or exam. |
| Topic-wise student performance and remedial practice | [`05-08-student-progress-analytics-and-remedial-practice.md`](05-assessment-and-ai/05-08-student-progress-analytics-and-remedial-practice.md) | Subject/topic progress, weak areas and recommended remedial practice. |

## 5. Production, quality and release prompts

These prompts generally improve or validate existing features; they are not new school-management modules.

| Concern | Prompt file | Expected result |
|---|---|---|
| Flutter Web admin usability | [`06-01-flutter-web-admin-usability-proof.md`](06-hardening-and-release/06-01-flutter-web-admin-usability-proof.md) | Validate large tables, imports, responsive layouts and desktop admin workflows. |
| Offline cache and attendance sync | [`06-02-offline-cache-and-attendance-sync.md`](06-hardening-and-release/06-02-offline-cache-and-attendance-sync.md) | Scoped offline resources/attendance draft sync with conflict handling. |
| Security/privacy/child data | [`06-03-security-privacy-and-child-data-review.md`](06-hardening-and-release/06-03-security-privacy-and-child-data-review.md) | Security and privacy fixes and documented review. |
| Accessibility/localization/mobile polish | [`06-04-accessibility-localization-and-mobile-polish.md`](06-hardening-and-release/06-04-accessibility-localization-and-mobile-polish.md) | Accessibility, language support and consistent UX. |
| Observability/performance | [`06-05-observability-rate-limits-and-performance.md`](06-hardening-and-release/06-05-observability-rate-limits-and-performance.md) | Logs, metrics, tracing, rate limits and performance work. |
| Backup and disaster recovery | [`06-06-backup-restore-and-disaster-recovery.md`](06-hardening-and-release/06-06-backup-restore-and-disaster-recovery.md) | Backup/restore automation and tested recovery runbook. |
| Staging/production deployment | [`06-07-staging-and-production-deployment.md`](06-hardening-and-release/06-07-staging-and-production-deployment.md) | Environment configuration and deployment pipeline. |
| End-to-end and pilot UAT | [`06-08-end-to-end-tests-and-pilot-uat.md`](06-hardening-and-release/06-08-end-to-end-tests-and-pilot-uat.md) | End-to-end user journeys and school pilot acceptance. |
| Go-live readiness | [`06-09-release-readiness-and-go-live-checklist.md`](06-hardening-and-release/06-09-release-readiness-and-go-live-checklist.md) | Final release checklist and documented go/no-go. |

## 6. Deferred modules — discovery only

These prompts intentionally **do not implement** the features. They collect requirements and feasibility decisions first.

| Future feature | Prompt file | Why it is deferred |
|---|---|---|
| Fees, invoices, payments and receipts | [`07-01-fees-and-payments-discovery-only.md`](07-controlled-expansion/07-01-fees-and-payments-discovery-only.md) | Requires school fee policies, accounting rules, payment provider and reconciliation decisions. |
| Transport, library and payroll | [`07-02-transport-library-payroll-expansion-discovery.md`](07-controlled-expansion/07-02-transport-library-payroll-expansion-discovery.md) | Large optional ERP modules; validate pilot-school demand before implementation. |
| Biometric/face attendance | [`07-03-biometric-or-face-attendance-feasibility-only.md`](07-controlled-expansion/07-03-biometric-or-face-attendance-feasibility-only.md) | Requires separate privacy, legal, consent, accuracy and operational review. |

## 7. Reusable prompts for future work

| Use case | Prompt file |
|---|---|
| Add a new feature end-to-end using the standard template | [`99-01-cross-stack-feature-template.md`](99-maintenance-and-reviews/99-01-cross-stack-feature-template.md) |
| Fix compilation/test failures | [`99-02-fix-build-or-test-regressions.md`](99-maintenance-and-reviews/99-02-fix-build-or-test-regressions.md) |
| Audit frontend/backend/API consistency | [`99-03-independent-cross-stack-and-contract-audit.md`](99-maintenance-and-reviews/99-03-independent-cross-stack-and-contract-audit.md) |
| Run an independent security review | [`99-04-independent-security-review.md`](99-maintenance-and-reviews/99-04-independent-security-review.md) |
| Assess product change impact before coding | [`99-05-product-change-impact-analysis.md`](99-maintenance-and-reviews/99-05-product-change-impact-analysis.md) |

---

## Recommended order for a working school pilot

Use the prompts in sequence. This is the first sensible path to a working pilot:

1. `00-00`, then `01-01` through `01-07` — make the workspace buildable.
2. `02-01` through `02-06` — sign-in, school membership and role-based application shells.
3. `03-01` through `03-08` — configure the school and its academic data.
4. `04-01` through `04-08` — teacher workflows, attendance, notes, homework and parent experience.
5. `05-01` through `05-04` — manual question bank and online examinations first.
6. `05-05` through `05-08` — add AI generation and learning analytics after the normal exam flow works.
7. `06-01` through `06-09` — harden, test and deploy the pilot.

### Dependency reminders

- Do not implement student enrollment before academic years/classes/sections exist (`03-02` before `03-06`).
- Do not implement timetable and class attendance before staff and academic assignments are configured (`03-03`, `03-08`).
- Do not distribute notes or assignments before private file handling is ready (`04-05` before `04-06`/`04-07`).
- Do not build the student assessment attempt before exam authoring/publishing (`05-02` before `05-03`).
- Do not build document-based AI generation before the AI job lifecycle and file storage (`04-05`, `05-05` before `05-06`).
- AI-generated questions must remain drafts until a teacher approves them (`05-07`).

## What to ask Claude after each prompt

After Claude finishes one prompt, ask it to report:

1. Which backend endpoints/services/entities were created or changed?
2. Which Flutter screens, repositories and state providers were created or changed?
3. Which Flyway migrations and OpenAPI operations changed?
4. Which automated tests ran, and what were their actual results?
5. What remains incomplete or blocked?
6. Is the next prompt safe to run, and what dependencies are still missing?

Do not accept “implemented” as proof. Require a successful build, relevant tests, tenant/role authorization tests and a synchronized generated API client before marking the prompt complete.
