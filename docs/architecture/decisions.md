# Architecture Decision Records

## ADR-001 — Quarkus modular monolith

**Decision:** One Quarkus deployment with domain-aligned modules.

**Reason:** The MVP has tightly related transactional workflows, a small initial team and one pilot school. A modular monolith reduces deployment, transaction and observability complexity while keeping boundaries clear for future extraction.

**Revisit when:** A module has an independent scale/security profile, separate team ownership, or deployment cadence that justifies service extraction.

## ADR-002 — Flutter role-aware client

**Decision:** One Flutter codebase for Android, iOS and the initial web portal.

**Reason:** Shared UI and domain workflows reduce duplicated effort. Use adaptive layouts and role-based route groups.

**Risk:** Spreadsheet-like admin UX and browser accessibility need an early proof of concept. Keep API contracts client-agnostic so a separate web client remains possible.

## ADR-003 — Shared-schema multi-tenancy

**Decision:** A shared MySQL schema with a mandatory `school_id` column on all school-owned data, composite tenant-aware foreign keys where practical, and application-level tenant guards.

**Reason:** Cost-effective for early SaaS operation and easier migrations/backups than database-per-school.

**Mandatory controls:** Resolve active school membership from OIDC subject plus `X-School-Id`; derive school scope server-side; never trust payload `schoolId`; every repository query is tenant-scoped; test cross-school IDOR systematically. Database constraints complement, but do not replace, authorization.

**Revisit when:** A large enterprise customer requires dedicated data residency, isolated database operations or custom retention.

## ADR-004 — OIDC identity provider

**Decision:** Use an OIDC provider (Keycloak or managed identity service) for credentials and token issuance. Quarkus validates bearer tokens. The application maps `(issuer, subject)` to its `users` row.

**Reason:** Avoid building password storage, refresh-token rotation and credential security. School membership/permissions remain application-owned and dynamic.

## ADR-005 — MySQL + Hibernate ORM/Panache + Flyway

**Decision:** Use MySQL 8, Quarkus Hibernate ORM with Panache repository pattern, and Flyway migrations.

**Reason:** Relational integrity matters for enrollment, attendance and exams. Panache is used behind repository adapters; domain/application code does not depend on Panache entities. Flyway is the production schema authority.

## ADR-006 — AI is asynchronous and teacher-reviewed

**Decision:** AI generation creates a job and draft candidates; it never directly publishes a question or assessment.

**Reason:** Documents can be large, providers can be slow/unavailable, and generated content can be wrong. Asynchronous jobs support retries, timeouts, cost controls and audit history. A teacher must approve/edit/reject every generated question.

## ADR-007 — Manual attendance first; biometric feature gated

**Decision:** MVP attendance is entered by teachers and finalized with an audit trail. Photo/face matching is a later opt-in assistance workflow, not the source of truth.

**Reason:** Attendance is consequential and requires human accountability. Biometric processing introduces additional legal, privacy, security and fairness risks. The system must work when recognition fails or a guardian declines it.

## ADR-008 — Object storage for files

**Decision:** Store binary files in private object storage; MySQL stores metadata and ownership. Use short-lived signed URLs and malware scanning.

**Reason:** PDFs, images and submissions should not bloat the transactional database. Never expose a public bucket for student content.

## ADR-009 — Offline-first selectively

**Decision:** Cache learning content and allow queued teacher attendance drafts; do not make every workflow fully offline.

**Reason:** Connectivity can be unreliable, but offline conflict resolution must be limited to low-risk, clearly reconcilable operations.
