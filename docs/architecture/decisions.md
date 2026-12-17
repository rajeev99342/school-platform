# Architecture Decision Records

Rules for adding, accepting and superseding ADRs are in `docs/development/AGENT_WORKFLOW.md` ("ADR rules"). The next free number is **ADR-014**.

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

**Status:** ACCEPTED. Provider selection and the local/test strategy are in ADR-014.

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


## ADR-010 — OpenAPI 3.0.3 for Dart code generation

Kept in its own file: [`ADR-010-openapi-3.0.3-for-dart-codegen.md`](ADR-010-openapi-3.0.3-for-dart-codegen.md).

## ADR-011 — Identity, roles and permissions

**Status:** PROPOSED (pending owner decisions Q-ID-1 and Q-ID-6 in `docs/product/OPEN_QUESTIONS.md`). Schema and contract changes are deferred to the M1 V1 migration.

**Decision (proposed):**
- `(issuer, subject)` from the OIDC provider is the only identity key. Email and phone are contact attributes: not unique, and never used to auto-link a login to an existing record.
- Roles are fixed system roles. Each role's permission set is defined in code and versioned. `role_permissions` tables can be added later without breaking this design.
- `GET /me` is callable before a school is chosen. It returns the caller's ACTIVE memberships of ACTIVE schools in the `Membership` shape (`schoolId`, `schoolName`, `roles`, `status`).
- Any permissions or roles returned to the client are for UX only. Backend authorization is authoritative on every request.

**Not modelled yet:** a permission-customisation schema (school-defined roles or `role_permissions` tables) is not modelled, pending Q-ID-1.

**Reason:** Email-based identity breaks for shared guardian contacts and for IdP changes, and school-customisable roles are a policy decision the owner has not made.

## ADR-012 — Invitation and membership lifecycle

**Status:** PROPOSED (pending Q-ID-2).

**Decision (proposed):**
- A `school_invitations` table records invitations for a school, a target record (staff or guardian) and a role.
- The token has 256 bits of entropy, is shown once and only its SHA-256 is stored. It expires after 7 days by default and is single use. Resending revokes the previous invitation.
- A membership is created only inside an authenticated acceptance transaction. There is no auto-match on email or phone.
- A `users` row is created only after an authenticated login, so `users.oidc_subject` stays `NOT NULL`. The `INVITED` user status is dropped.
- The invitation landing page reveals no student data. All failures return one `INVITATION_INVALID` error code so that expired, revoked, used and unknown tokens look the same.

**Verified evidence (m0-reviewer, MySQL 8.4, scratch only; nothing applied to the repo):**
- A `school_invitations` table with a token hash, composite FKs to staff and guardian, and CHECK constraints loads.
- One active invitation per target works with a stored generated column plus a unique key.
- Known gap: an expired but unrevoked invitation still blocks re-issue. Proposed mitigation: re-issue revokes the prior invitation in the same transaction, or the application expires it first.
- `INVITED` appears only at `database/reference/schema.sql:40` and `:56`. There are no contract or code references, so dropping it is safe.

**Reason:** Invites must work without weakening identity uniqueness, and raw tokens must never be stored.

## ADR-013 — Schema baseline for Flyway

**Status:** ACCEPTED for the M0.1 parts. PROPOSED for the M1 parts.

**Accepted (M0.1):**
- Server-generated identifiers and keys, such as `file_assets.object_key`, use `CHARACTER SET ascii COLLATE ascii_bin`. This keeps unique keys under the InnoDB 3072-byte limit.
- DDL must not toggle `FOREIGN_KEY_CHECKS`. Tables are ordered so every reference exists when it is created.
- The reference schema is split into ordered per-milestone Flyway migrations, not one giant V1.

**Proposed (M1):**
- Pin `utf8mb4` / `utf8mb4_0900_ai_ci` per table.
- Use `DATETIME(6)` in UTC, with `connectionTimeZone=UTC`.
- Composite `(school_id, user_id)` foreign keys to `school_memberships` prove that a membership row exists, not that it is active. Active status is still checked in the application on every request.
- Make `audit_events.school_id` nullable so platform-level events can be recorded.

**Verified evidence (m0-reviewer, MySQL 8.4, scratch only; nothing applied to the repo):**
- The composite FK `(school_id, user_id)` to `school_memberships(school_id, user_id)` loads on students, staff and guardians.
- A NULL `user_id` passes (MATCH SIMPLE).
- A user from another school is rejected with ERROR 1452.
- The FK does not check membership status, so status remains an application check.
- A NULL-able `audit_events.school_id` loads, and the FK is still enforced for non-null values.

## ADR-014 — Keycloak as default OIDC provider, standard OIDC only

**Status:** ACCEPTED (owner decision 2026-12-17, "Identity provider" in `docs/product/OPEN_QUESTIONS.md`; implemented in M1-01).

**Decision:**
- Keycloak `quay.io/keycloak/keycloak:26.8.1` (the version Quarkus 3.40.2.1 Dev Services is tested with) runs in Docker Compose for local development, bound to `127.0.0.1`, and is the self-hosted default for production.
- The application depends only on standard OIDC: discovery, JWKS and the claims `iss`, `sub`, `aud` and `exp`. No Keycloak admin API, no Keycloak client libraries, and no IdP realm roles or groups are used for authorization; roles and permissions stay application-owned (ADR-011).
- Identity is `(iss, sub)` only (ADR-011, Q-ID-6). Quarkus `getName()`, `preferred_username`, email and phone are never used for identity.
- The Flutter app uses one public client (`school-platform-app`) with Authorization Code + PKCE `S256` only. Implicit, direct-access grants, service accounts and device flow are off. Redirect URIs, post-logout URIs and web origins are exact (no wildcards).
- Access tokens must carry the API audience `school-platform-api` (standard `aud`, via an audience mapper). Quarkus (`application-type=service`) validates signature, issuer, audience and expiry in every profile. Bearer tokens are accepted only in the `Authorization` header.
- Profiles: `dev` validates against the Compose Keycloak (authentication is never disabled); `test` uses the in-JVM OIDC WireMock server (`quarkus-test-oidc-server`) so invalid tokens can be tested without a container; `prod` and any other profile read `OIDC_AUTH_SERVER_URL` and `OIDC_AUDIENCE` from the environment with no defaults and fail fast when they are missing.
- The dev realm contains synthetic users only (`@example.test`). Dev credentials come from `.env` and are never committed.

**Reason:** Keycloak gives self-hosted control at no licence cost, and restricting the app to standard OIDC keeps a managed provider a configuration change. Replacing the provider means new configuration plus a relink of existing users through the Q-ID-7 invitation flow, because `iss` changes.

**Consequences:** Local development now needs the Compose Keycloak running. Production self-hosting of Keycloak (TLS, its own database, backups, upgrades) needs its own plan item before deployment. The `com.acme.schoolplatform` redirect scheme is a placeholder to rename before release.

