# Product Questions Requiring Owner / Pilot-School Decision

Do not block unrelated development on these questions. Propose options and record the selected answer here when approved.

| Topic | Current default | Decision needed |
|---|---|---|
| Board and curriculum | Board-configurable; CBSE-compatible defaults | Pilot board(s), state board requirements |
| Grade range | K–12 data model | Pilot grades and subjects |
| Multi-campus | One school tenant may have multiple campuses | Pilot needs |
| Identity provider | Keycloak for local/self-hosted or managed OIDC | Provider and account invitation process |
| Student/guardian sign-in | OIDC-linked user accounts; school verifies guardian relationship | OTP/email/phone verification method |
| Attendance | Teacher-marked present/absent/late/excused; teacher finalizes | School bell schedule, half-day/period attendance and threshold policy |
| Grading | Assessment marks and configurable grade boundaries | Board-specific grading scheme |
| Languages | English first, localization-ready | Required Indian languages |
| AI provider | Provider adapter; no provider hard-coded in domain | Data processing region, retention and school approval |
| File storage | Private S3-compatible object storage | Hosting/provider and retention rules |
| Flutter Web | Initial admin client subject to usability proof | Need for a separate web frontend |

## Added during M0 review (2026-12-15)

Evidence for each item is in `docs/architecture/m0-contract-schema-review.md`. The proposed defaults are reversible and are **not** approved yet.

| ID | Topic | Proposed default | Decision needed | Blocks |
|---|---|---|---|---|
| Q-ID-1 | Permission model | Fixed system roles; permission sets defined in code and versioned | Can schools create or customise roles? (PRD lists "Manage roles and permissions") — Proposed design recorded in ADR-011/012; schema change deferred to M1 V1 migration pending approval. | M1-03 |
| Q-ID-2 | Linking pre-created staff/guardian records to an OIDC login | One-time invite code/link issued by the school; **no** automatic matching on email/phone | Is email/phone auto-matching ever acceptable? Invite expiry and resend policy — Proposed design recorded in ADR-011/012; schema change deferred to M1 V1 migration pending approval. | M1-02/03, M2-03 |
| Q-ID-3 | Multiple roles in one school (e.g. teacher who is also a parent) | Union of permissions; parent views still require an active guardian link | Is an explicit "active role" switch required (FR-IDENT-03)? | M1-03/06 |
| Q-ID-4 | Platform Super Admin access to school data | Support-only: no student-content access and no impersonation without a time-boxed, audited school approval | Is support access permitted, and with whose approval? | M1-03 |
| Q-ID-5 | Suspended school or suspended membership | Takes effect on the next request (server checks membership every request); no data access while suspended | Immediate cut-off vs read-only grace period | M1-04 |
| Q-ID-6 | Shared guardian contacts | Email/phone are **not** globally unique; identity is `(issuer, subject)` | Can siblings' guardians or family members share an email/phone? — Proposed design recorded in ADR-011/012; schema change deferred to M1 V1 migration pending approval. | M1 schema |
| Q-ID-7 | Identity relink when the IdP subject changes / account recovery | Manual, audited relink by a school admin or platform support; never automatic by email/phone | Who may approve a relink, and what proof is required | M1 |
| Q-PRIV-1 | Student accounts for young grades / DPDP verifiable parental consent | No student login below a configurable grade; record guardian consent before creating any student account | Minimum grade/age for student accounts; consent capture method and retention (legal review) | M2-03 |
| Q-PRIV-2 | Retention and deletion of invitation, audit and consent rows | Retain per school policy; invitation token hashes purged after expiry plus a short grace period | Legal retention periods for audit and consent records | M1/M2 |
| Q-ACAD-1 | Sections per academic year | Sections become year-scoped (`academic_year_id`) so promotion keeps history | Do sections persist across years, or are they recreated each year? | M2-02 |
| Q-ATT-1 | Who may correct finalized attendance | Teacher requests and Principal/School Admin approves; reason is mandatory and audited | Is a second approver required, or can a School Admin override with audit only? | M3-02 |

## Added during the M0 milestone review (2026-12-16)

Source: `docs/reviews/milestones/m0/2026-12-16/` (`REVIEW.md`, `REMEDIATION.md`). These proposed defaults are reversible.

| ID | Topic | Proposed default | Decision needed | Blocks |
|---|---|---|---|---|
| Q-PLAN-1 | Milestone naming: PRD vs plan (M0-R-013) | The plan's milestone numbering (`IMPLEMENTATION_PLAN.md`) is authoritative for execution. In the PRD, M0 is "Discovery and design sign-off" (`PRD.md:1237`) and the toolchain, CI and Flyway work is under M1 "Foundation" (`PRD.md:1239`). Plan items M0-01 to M0-07 have no PRD acceptance criteria. Their plan text is their acceptance criterion. | Should the PRD roadmap be renumbered to match the plan, or should a mapping table be added? | Milestone gating (`/release-readiness`) |
| Q-OPS-1 | Health and metrics exposure in production (M0-R-010, deferred part) | Before the first non-local deployment, move `/q/health` and `/q/metrics` to the Quarkus management interface on a separate, non-public port. Until then they stay on the main port, and only dev or local deployments exist. | Deployment topology: is the management port reachable only from the cluster or load balancer? | First pilot deployment |
