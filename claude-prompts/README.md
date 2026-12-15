# Claude Code Prompt Library — School Management Platform

This folder contains the ordered prompt sequence to build the school management platform end-to-end with Claude Code. It is designed to live at the repository root as `claude-prompts/`.


> **Need to know which prompt builds which feature?** Read [`FEATURE_TO_PROMPT_MAP.md`](FEATURE_TO_PROMPT_MAP.md) first. The first setup prompts do not implement school modules: the first core business feature is `03-01-school-and-campus-management.md`; `02-06` creates the login and role-based app shell.

## Important: how to use this library

1. Open Claude Code from the repository root (`school-platform-claude/`), never from only `backend/` or `frontend/`.
2. Run **one prompt at a time** in the order below. Open the Markdown file and paste its entire contents into Claude Code, or use Claude Code file references to include the prompt file.
3. Wait for Claude's final summary. Review the diff, run the commands yourself when practical, and commit the milestone before moving on.
4. The prompt explicitly tells Claude to stop after its task. Do not ask it to implement the next prompt automatically.
5. Start each new session from the repository root. Claude will reload `CLAUDE.md`; project progress persists in `docs/development/IMPLEMENTATION_STATUS.md` and `docs/development/PROMPT_EXECUTION_LOG.md`.
6. If a prompt is blocked, use `99-02-fix-build-or-test-regressions.md` or record an open question. Do not skip a failed security or migration gate.

## Shared rules

- The PRD and ADRs are product/architecture sources of truth.
- `contracts/openapi/school-platform.yaml` is the only API contract source of truth.
- `database/reference/schema.sql` is reference-only until reviewed and converted into Flyway migrations.
- Every API-affecting feature must update OpenAPI first, regenerate the Dart SDK, and run contract sync checks.
- Every school-owned resource must enforce backend tenant context and authorization.
- Each prompt produces a tested vertical slice or a documented blocker. No fabricated test results.
- Payment, payroll, transport, library and biometric/face attendance are deferred; the matching prompts are discovery-only and explicitly prohibit implementation.

## Recommended Git workflow

- Commit the initial starter workspace before running prompts.
- Use one branch per prompt or closely related prompt pair, for example `feature/M1-tenant-context`.
- Review schema migrations and OpenAPI diffs carefully before merging.
- Do not commit `.env`, generated secrets, local databases, test student PII, API keys or service-account files.
- Keep generated Dart SDK checked in only if the repository policy requires it; regardless, run the generation and hash checks in CI.

## Prompt execution order

Run prompts in this exact order unless a dependency is already completed and verified. A skipped prompt must be marked as verified in the implementation status, not assumed complete.

| # | Prompt | Milestone | Purpose |
|---:|---|---|---|
| 01 | [`00-start-here/00-00-repository-audit-and-execution-plan.md`](00-start-here/00-00-repository-audit-and-execution-plan.md) | Preflight | Repository audit and execution baseline |
| 02 | [`01-foundation/01-01-toolchain-and-maven-wrapper.md`](01-foundation/01-01-toolchain-and-maven-wrapper.md) | M0-01 | Verify toolchain and create Maven Wrapper |
| 03 | [`01-foundation/01-02-quarkus-backend-foundation.md`](01-foundation/01-02-quarkus-backend-foundation.md) | M0-02 | Complete Quarkus backend foundation |
| 04 | [`01-foundation/01-03-flutter-foundation.md`](01-foundation/01-03-flutter-foundation.md) | M0-03 | Complete Flutter application foundation |
| 05 | [`01-foundation/01-04-local-infrastructure-compose.md`](01-foundation/01-04-local-infrastructure-compose.md) | M0-04 | Configure local MySQL and Redis infrastructure |
| 06 | [`01-foundation/01-05-review-schema-and-create-flyway-migrations.md`](01-foundation/01-05-review-schema-and-create-flyway-migrations.md) | M0-05 | Review reference schema and create Flyway migrations |
| 07 | [`01-foundation/01-06-openapi-contract-and-dart-client-generation.md`](01-foundation/01-06-openapi-contract-and-dart-client-generation.md) | M0-06 | Finalize contract-first API synchronization |
| 08 | [`01-foundation/01-07-continuous-integration.md`](01-foundation/01-07-continuous-integration.md) | M0-07 | Establish CI quality gates |
| 09 | [`02-identity-tenancy/02-01-oidc-provider-decision-and-local-setup.md`](02-identity-tenancy/02-01-oidc-provider-decision-and-local-setup.md) | M1 | Select and configure OIDC provider |
| 10 | [`02-identity-tenancy/02-02-global-user-identity-mapping.md`](02-identity-tenancy/02-02-global-user-identity-mapping.md) | M1 | Implement global OIDC user identity mapping |
| 11 | [`02-identity-tenancy/02-03-memberships-roles-and-permissions.md`](02-identity-tenancy/02-03-memberships-roles-and-permissions.md) | M1 | Implement school memberships, roles and permissions |
| 12 | [`02-identity-tenancy/02-04-tenant-context-and-isolation.md`](02-identity-tenancy/02-04-tenant-context-and-isolation.md) | M1 | Enforce tenant context and school isolation |
| 13 | [`02-identity-tenancy/02-05-me-memberships-and-school-switching-api.md`](02-identity-tenancy/02-05-me-memberships-and-school-switching-api.md) | M1 | Implement current-user and school membership APIs |
| 14 | [`02-identity-tenancy/02-06-flutter-auth-school-switcher-and-role-shell.md`](02-identity-tenancy/02-06-flutter-auth-school-switcher-and-role-shell.md) | M1 | Build Flutter sign-in, session and role-aware application shell |
| 15 | [`03-school-configuration/03-01-school-and-campus-management.md`](03-school-configuration/03-01-school-and-campus-management.md) | M2 | Implement school and campus management |
| 16 | [`03-school-configuration/03-02-academic-years-grades-sections-subjects.md`](03-school-configuration/03-02-academic-years-grades-sections-subjects.md) | M2 | Implement academic years and academic structure |
| 17 | [`03-school-configuration/03-03-staff-and-teacher-management.md`](03-school-configuration/03-03-staff-and-teacher-management.md) | M2 | Implement staff and teacher management |
| 18 | [`03-school-configuration/03-04-student-and-guardian-records.md`](03-school-configuration/03-04-student-and-guardian-records.md) | M2 | Implement student and guardian management |
| 19 | [`03-school-configuration/03-05-guardian-student-link-and-parent-authorization.md`](03-school-configuration/03-05-guardian-student-link-and-parent-authorization.md) | M2 | Implement guardian-child linking and parent access controls |
| 20 | [`03-school-configuration/03-06-student-enrollment-promotion-and-transfer.md`](03-school-configuration/03-06-student-enrollment-promotion-and-transfer.md) | M2 | Implement student enrollment and lifecycle |
| 21 | [`03-school-configuration/03-07-csv-import-preview-validation-and-commit.md`](03-school-configuration/03-07-csv-import-preview-validation-and-commit.md) | M2 | Build safe CSV import workflows |
| 22 | [`03-school-configuration/03-08-teaching-assignments-and-timetable.md`](03-school-configuration/03-08-teaching-assignments-and-timetable.md) | M2 | Implement teaching assignments and timetable |
| 23 | [`04-daily-teaching/04-01-teacher-dashboard-and-assigned-classes.md`](04-daily-teaching/04-01-teacher-dashboard-and-assigned-classes.md) | M3 | Build teacher dashboard and class overview |
| 24 | [`04-daily-teaching/04-02-attendance-draft-roster-and-bulk-marking.md`](04-daily-teaching/04-02-attendance-draft-roster-and-bulk-marking.md) | M3 | Implement attendance draft and bulk marking |
| 25 | [`04-daily-teaching/04-03-attendance-finalization-corrections-and-audit.md`](04-daily-teaching/04-03-attendance-finalization-corrections-and-audit.md) | M3 | Implement attendance finalization, corrections and audit |
| 26 | [`04-daily-teaching/04-04-outbox-notifications-and-absence-alerts.md`](04-daily-teaching/04-04-outbox-notifications-and-absence-alerts.md) | M3 | Implement reliable notifications and attendance alerts |
| 27 | [`04-daily-teaching/04-05-private-file-upload-and-object-storage.md`](04-daily-teaching/04-05-private-file-upload-and-object-storage.md) | M3 | Implement private file storage lifecycle |
| 28 | [`04-daily-teaching/04-06-learning-resources-and-class-distribution.md`](04-daily-teaching/04-06-learning-resources-and-class-distribution.md) | M3 | Implement learning resources and distribution |
| 29 | [`04-daily-teaching/04-07-assignments-submissions-and-teacher-review.md`](04-daily-teaching/04-07-assignments-submissions-and-teacher-review.md) | M3 | Implement homework assignments and submissions |
| 30 | [`04-daily-teaching/04-08-parent-child-dashboard-and-leave-requests.md`](04-daily-teaching/04-08-parent-child-dashboard-and-leave-requests.md) | M3 | Implement parent dashboard and leave requests |
| 31 | [`05-assessment-and-ai/05-01-question-bank-and-question-authoring.md`](05-assessment-and-ai/05-01-question-bank-and-question-authoring.md) | M4 | Implement question bank and question authoring |
| 32 | [`05-assessment-and-ai/05-02-assessment-authoring-and-publishing.md`](05-assessment-and-ai/05-02-assessment-authoring-and-publishing.md) | M4 | Implement assessment authoring and publishing |
| 33 | [`05-assessment-and-ai/05-03-student-assessment-attempts-and-timing.md`](05-assessment-and-ai/05-03-student-assessment-attempts-and-timing.md) | M4 | Implement student assessment attempts |
| 34 | [`05-assessment-and-ai/05-04-mcq-scoring-results-and-written-answer-review.md`](05-assessment-and-ai/05-04-mcq-scoring-results-and-written-answer-review.md) | M4 | Implement scoring and result release |
| 35 | [`05-assessment-and-ai/05-05-ai-job-lifecycle-and-provider-abstraction.md`](05-assessment-and-ai/05-05-ai-job-lifecycle-and-provider-abstraction.md) | M4 | Build asynchronous AI job infrastructure |
| 36 | [`05-assessment-and-ai/05-06-grounded-document-processing-and-question-generation.md`](05-assessment-and-ai/05-06-grounded-document-processing-and-question-generation.md) | M4 | Implement grounded AI question generation |
| 37 | [`05-assessment-and-ai/05-07-teacher-review-and-ai-prompt-audit.md`](05-assessment-and-ai/05-07-teacher-review-and-ai-prompt-audit.md) | M4 | Implement AI question review and audit workflow |
| 38 | [`05-assessment-and-ai/05-08-student-progress-analytics-and-remedial-practice.md`](05-assessment-and-ai/05-08-student-progress-analytics-and-remedial-practice.md) | M4 | Implement subject/topic performance analytics |
| 39 | [`06-hardening-and-release/06-01-flutter-web-admin-usability-proof.md`](06-hardening-and-release/06-01-flutter-web-admin-usability-proof.md) | M5 | Validate Flutter Web admin workflows |
| 40 | [`06-hardening-and-release/06-02-offline-cache-and-attendance-sync.md`](06-hardening-and-release/06-02-offline-cache-and-attendance-sync.md) | M5 | Implement carefully scoped offline functionality |
| 41 | [`06-hardening-and-release/06-03-security-privacy-and-child-data-review.md`](06-hardening-and-release/06-03-security-privacy-and-child-data-review.md) | M5 | Perform security and privacy implementation review |
| 42 | [`06-hardening-and-release/06-04-accessibility-localization-and-mobile-polish.md`](06-hardening-and-release/06-04-accessibility-localization-and-mobile-polish.md) | M5 | Improve accessibility, localization and UX consistency |
| 43 | [`06-hardening-and-release/06-05-observability-rate-limits-and-performance.md`](06-hardening-and-release/06-05-observability-rate-limits-and-performance.md) | M5 | Implement production observability and performance controls |
| 44 | [`06-hardening-and-release/06-06-backup-restore-and-disaster-recovery.md`](06-hardening-and-release/06-06-backup-restore-and-disaster-recovery.md) | M5 | Implement backup and restore runbook |
| 45 | [`06-hardening-and-release/06-07-staging-and-production-deployment.md`](06-hardening-and-release/06-07-staging-and-production-deployment.md) | M5 | Prepare staging and production deployment |
| 46 | [`06-hardening-and-release/06-08-end-to-end-tests-and-pilot-uat.md`](06-hardening-and-release/06-08-end-to-end-tests-and-pilot-uat.md) | M5 | Run end-to-end test journeys and prepare school pilot |
| 47 | [`06-hardening-and-release/06-09-release-readiness-and-go-live-checklist.md`](06-hardening-and-release/06-09-release-readiness-and-go-live-checklist.md) | M5 | Complete release readiness review |
| 48 | [`07-controlled-expansion/07-01-fees-and-payments-discovery-only.md`](07-controlled-expansion/07-01-fees-and-payments-discovery-only.md) | Deferred scope | Discover fees and payments without implementing |
| 49 | [`07-controlled-expansion/07-02-transport-library-payroll-expansion-discovery.md`](07-controlled-expansion/07-02-transport-library-payroll-expansion-discovery.md) | Deferred scope | Discover transport, library and payroll modules |
| 50 | [`07-controlled-expansion/07-03-biometric-or-face-attendance-feasibility-only.md`](07-controlled-expansion/07-03-biometric-or-face-attendance-feasibility-only.md) | Deferred scope | Assess biometric/face attendance safely — no implementation |
| 51 | [`99-maintenance-and-reviews/99-01-cross-stack-feature-template.md`](99-maintenance-and-reviews/99-01-cross-stack-feature-template.md) | Reusable | Reusable template for any new feature |
| 52 | [`99-maintenance-and-reviews/99-02-fix-build-or-test-regressions.md`](99-maintenance-and-reviews/99-02-fix-build-or-test-regressions.md) | Reusable | Diagnose and fix build/test regressions |
| 53 | [`99-maintenance-and-reviews/99-03-independent-cross-stack-and-contract-audit.md`](99-maintenance-and-reviews/99-03-independent-cross-stack-and-contract-audit.md) | Reusable | Independent cross-stack and API contract audit |
| 54 | [`99-maintenance-and-reviews/99-04-independent-security-review.md`](99-maintenance-and-reviews/99-04-independent-security-review.md) | Reusable | Independent security review of a milestone |
| 55 | [`99-maintenance-and-reviews/99-05-product-change-impact-analysis.md`](99-maintenance-and-reviews/99-05-product-change-impact-analysis.md) | Reusable | Analyze a product requirement change before coding |

## Suggested session boundaries

- **Foundation:** prompts 00-00 and 01-01 through 01-07. Do not start M1 until M0 is buildable and CI passes.
- **Identity and tenancy:** 02-01 through 02-06. Treat cross-tenant tests as a hard gate.
- **School configuration:** 03-01 through 03-08.
- **Daily teaching:** 04-01 through 04-08.
- **Assessment and AI:** 05-01 through 05-08. AI output remains draft-only until teacher approval.
- **Hardening and release:** 06-01 through 06-09.
- **Deferred expansion:** 07 prompts are discovery-only, not coding milestones.
- **Maintenance prompts:** use the 99-series when appropriate; they do not replace milestone prompts.

## First command

```powershell
cd path\to\school-platform-claude
claude
```

Then run the first prompt: `00-start-here/00-00-repository-audit-and-execution-plan.md`.
