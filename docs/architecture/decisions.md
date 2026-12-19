# Architecture Decision Records

Rules for adding, accepting and superseding ADRs are in `docs/development/AGENT_WORKFLOW.md` ("ADR rules"). The next free number is **ADR-028**.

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

**Status:** ACCEPTED (owner decisions Q-ID-1 and Q-ID-6, 2026-12-17). Implemented by the M1-07 V1 migration and M1-02..M1-05. Sign-in method (phone + SMS OTP at the IdP) does not change this ADR: the phone is an IdP credential, not an application identity key.

**Decision:**
- `(issuer, subject)` from the OIDC provider is the only identity key. Email and phone are contact attributes: not unique, and never used to auto-link a login to an existing record.
- Roles are fixed system roles. Each role's permission set is defined in code and versioned. `role_permissions` tables can be added later without breaking this design.
- `GET /me` is callable before a school is chosen. It returns the caller's ACTIVE memberships of ACTIVE schools in the `Membership` shape (`schoolId`, `schoolName`, `roles`, `status`).
- Any permissions or roles returned to the client are for UX only. Backend authorization is authoritative on every request.

**Not modelled yet:** a permission-customisation schema (school-defined roles or `role_permissions` tables). Q-ID-1 decided fixed roles for M1 and the pilot; it can be added later as an additive change. The `users` table stores no email or phone (ADR-015).

**Reason:** Email-based identity breaks for shared guardian contacts and for IdP changes, and school-customisable roles are a policy decision the owner has not made.

## ADR-012 — Invitation and membership lifecycle

**Status:** ACCEPTED (owner decision Q-ID-2, 2026-12-17: invitation-only linking, single use, 7-day expiry, re-issue revokes the previous invitation in the same transaction; Q-ID-7 relink reuses this flow).

**Decision:**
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

**Status:** ACCEPTED (M0.1 parts 2026-12-16; M1 parts 2026-12-17 by the Team Lead in M1-07, with the refinements recorded in ADR-015).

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

## ADR-015 — V1 migration scope and identity data minimisation

**Status:** ACCEPTED (Team Lead, M1-07, 2026-12-17; reversible by later additive migrations). The role-list bullet is SUPERSEDED by ADR-017 (adds `NON_TEACHING_STAFF`); the rest stands.

**Decision:**
- `V1__m1_identity_tenancy.sql` creates only `schools`, `users`, `platform_admins`, `school_memberships`, `membership_roles` and `audit_events`. `school_invitations` is created in the M2 migration together with `staff` and `guardians` (M2-03), because its composite FKs target those tables and no M1 item accepts invitations. `school_roles` and `user_devices` are not created.
- Roles are stored as `membership_roles.role_code` with a CHECK on the fixed code list (`SCHOOL_ADMIN`, `PRINCIPAL`, `TEACHER`, `STUDENT`, `PARENT`); several roles per membership (Q-ID-3). `PLATFORM_SUPER_ADMIN` is never a school role: platform administrators are listed in the app-owned `platform_admins` table (Q-ID-4; ADR-014 forbids IdP roles for authorization).
- `users` holds identity and a display name only: `(oidc_issuer, oidc_subject)` unique with `ascii_bin` collation (OIDC values are case-sensitive), nullable `display_name`, status (`ACTIVE`/`LOCKED`/`DISABLED`, no `INVITED`) and `last_login_at`. **No email or phone columns**: the phone is the IdP login credential (sign-in decision 2026-12-17), and contact details belong to school records (staff/guardian, M2). This refines ADR-011's "contact attributes" wording.
- Membership status is `ACTIVE`/`SUSPENDED`/`REMOVED`; school status `ACTIVE`/`SUSPENDED`/`CLOSED`. Composite FKs prove existence only; active status is checked per request (M1-04).
- `audit_events` has nullable `school_id` (platform events), `acting_for_type`/`acting_for_id` (a parent using a child's student view), `reason` and `outcome`. Payloads must never contain tokens, token hashes, contact details or answers (application allowlist). In production the runtime DB user gets INSERT/SELECT only on this table.
- ADR-013 M1 refinements: per-table `utf8mb4`/`utf8mb4_0900_ai_ci`, with identifiers, statuses and role codes in `ascii_bin` (exception: `schools.code` stays `utf8mb4_0900_ai_ci` on purpose so school codes are unique regardless of case). `ascii_bin` is a PAD SPACE collation, so the application must reject leading or trailing whitespace in OIDC subjects and codes and never trim them (M1-02); `DATETIME(6)` in UTC everywhere, enforced with `connectionTimeZone=UTC`, `forceConnectionTimeZoneToSession=true` and `quarkus.hibernate-orm.jdbc.timezone=UTC` for every profile.
- Flyway runs at start in `dev` and `test`; production stays behind `FLYWAY_MIGRATE_AT_START` until a deployment plan exists (separate migration DB user with DDL rights; runtime user without DDL). `clean-disabled=true` in all profiles. Synthetic dev seed data lives in `db/dev-seed` and is on the Flyway path only in `dev`; tests insert their own fixtures.
- JPA entities are added by the slices that use them (M1-02 users, M1-03 memberships and roles). Hibernate `validate` is configured in `dev`/`test` now but is inert until the first entity exists; M1-02 and M1-03 must show it passing.

**Reason:** Keep V1 small, honest and tenant-safe, avoid unused tables and speculative code, and minimise personal data about children and guardians (DPDP).

## ADR-016 — Just-in-time user provisioning and per-request account status

**Status:** ACCEPTED (Team Lead, M1-02, 2026-12-17; reversible).

**Decision:**
- A `users` row is created on the first authenticated `/api` request whose token has a valid issuer and subject (ADR-012: rows only after an authenticated login). The new user has no membership and is not a platform admin, so it has no privileges.
- Identity is the token's `iss` and raw `sub` claim, compared exactly. Both must be 1–255 printable ASCII characters (0x21–0x7E); values are never trimmed. Anything else gets the same 401 as an invalid token. `getName()`/`preferred_username` are never used, and `display_name` stays NULL.
- The issuer is pinned with `quarkus.oidc.token.issuer` (`OIDC_ISSUER`, https outside dev/test). Changing it creates new, unlinked users; a relink follows Q-ID-7.
- Provisioning runs in its own transaction with `INSERT ... ON DUPLICATE KEY UPDATE id = id`, then a re-read, so concurrent first logins produce one row without a duplicate-key error being logged.
- Account status is read from the database on every `/api` request by `ActiveUserRequestFilter` (before any tenant logic); LOCKED and DISABLED both get 403 problem+json `ACCOUNT_INACTIVE`. No cross-request cache.
- `last_login_at` is updated by a targeted UPDATE at most once per 15 minutes, without bumping `version` or touching `status`.
- No audit event on provisioning for now; `users.created_at` records it.

**Reason:** Users must exist before invitations or join requests can attach memberships, locked accounts must lose access immediately (Q-ID-5), and the OIDC subject is pseudonymous personal data that must never reach logs.

## ADR-017 — Role catalogue v1, NON_TEACHING_STAFF and role-assignment policy

**Status:** ACCEPTED (Team Lead with owner decisions Q-ONB-6 and Q-ROLE-1, M1-03, 2026-12-17). Supersedes the role-list bullet of ADR-015.

**Decision:**
- School role codes are `SCHOOL_ADMIN`, `PRINCIPAL`, `TEACHER`, `NON_TEACHING_STAFF`, `STUDENT`, `PARENT`. V3 replaces the CHECK with a byte-exact `CAST(role_code AS BINARY) IN (...)`, so PAD SPACE and case variants are rejected. `PLATFORM_SUPER_ADMIN` is still never a school role.
- Permissions are defined in code (`RolePermissions`, `VERSION = 1`), pinned by a golden-matrix test. Modules check permissions, never role codes. School permissions (`Permission`) and platform permissions (`PlatformPermission`) are separate types; a platform admin can never satisfy a school permission. Platform permissions never read student or guardian data (Q-ONB-1).
- A permission only says what a role may attempt. Names ending `_ASSIGNED`, `_LINKED` or `_OWN` always need an object-level check in the slice that uses them (teaching assignment, active guardian link, own record). `TEACHER` and `NON_TEACHING_STAFF` have no school-wide student or guardian read.
- Access is the union of the roles of one ACTIVE membership in one ACTIVE school, read per request with no cross-request cache. A membership with no roles, or only unknown role codes, has no access. Unknown codes are ignored with a warning and never grant anything.
- Role-assignment policy (pure domain rule; enforced by M2-03 use cases):
  - `PRINCIPAL`: granted and revoked only by the Platform Admin (Q-ROLE-1).
  - `SCHOOL_ADMIN`: granted by the Platform Admin or an ACTIVE `PRINCIPAL` of the same school; revoked by the same.
  - `TEACHER`, `NON_TEACHING_STAFF`: granted by the Platform Admin, `PRINCIPAL`, `SCHOOL_ADMIN`, or a `TEACHER` (only on a new staff membership, never on an existing one; Q-ONB-6). Revoked by `PRINCIPAL` or `SCHOOL_ADMIN`.
  - `STUDENT`: only by approving a join request (class teacher, with the M2 object check) or by `PRINCIPAL`/`SCHOOL_ADMIN`. `PARENT`: only through the code or invitation acceptance flow, never granted by an actor.
  - Nobody changes their own roles. Actor and target must be in the same school. No change may leave an ACTIVE school without an ACTIVE `PRINCIPAL` or `SCHOOL_ADMIN` (role revoke, suspension or removal); M2-03 enforces this under a school-row lock.
  - A user listed in `platform_admins` is refused school roles (owner decision Q-ROLE-2; limits damage from a compromised master account).
- Reactivating a REMOVED membership restores no roles: M2-03 clears role rows on removal, and the resolver ignores roles of non-ACTIVE memberships.
- M1-03 writes no audit rows (it changes nothing). It defines the action codes `MEMBERSHIP_ROLE_GRANTED`, `MEMBERSHIP_ROLE_REVOKED`, `MEMBERSHIP_STATUS_CHANGED`; M2-03 writes them in the same transaction as the change, including denied attempts, with ids and role codes only.

**Reason:** Owner decisions allow teachers to add staff, so escalation must be impossible by construction, and child data must stay behind object-level checks.

## ADR-018 — BIGINT (Java long) ids instead of UUID strings

**Status:** ACCEPTED (owner decision, 2026-12-17; Team Lead). Replaces the UUID-string id convention of the reference schema (PRD §19) and of ADR-013/ADR-015's V1 tables.

**Decision:**
- Every primary key is `BIGINT NOT NULL AUTO_INCREMENT` and every foreign key is `BIGINT`, in the Flyway migrations and in `database/reference/schema.sql`. Join tables keep their composite keys (`membership_roles`, `platform_admins`), now made of BIGINT columns. `audit_events.entity_id` and `acting_for_id` are BIGINT too.
- MySQL assigns ids; the application never generates them. JPA entities use `Long` with `@GeneratedValue(strategy = IDENTITY)`; domain and auth records (`User`, `SchoolAccess`, `PlatformAccess`, `ResolvedPrincipal`, `RoleAssignmentPolicy`) use `Long`.
- Just-in-time user provisioning (ADR-016) becomes `INSERT ... SELECT ... WHERE NOT EXISTS (same identity) ON DUPLICATE KEY UPDATE id = users.id`: one row means this call created the user, a concurrent duplicate is still a no-op without a logged error, and CHECK violations are still raised.
- The API exposes the same numbers: schema `Id` is `integer`/`int64`, minimum 1, maximum 2^53 - 1 (9007199254740991), so values stay exact in JavaScript and Flutter web (Dart `int`). `X-School-Id` and id path parameters are parsed strictly: plain decimal, no sign, leading zero or whitespace, at most 2^53 - 1; anything else gets the same answer as an unknown school.
- Ids are sequential and therefore guessable and countable. They are never a secret or an authorization input: every request still checks membership, permission and object ownership (IDOR tests per `.claude/rules/security.md`). Anything shared outside the app (invitation tokens, join codes, file URLs) stays random and non-sequential.
- Timestamp- or random-based 64-bit ids (Snowflake, TSID) are not used: they exceed 2^53 and would be corrupted on Flutter web unless sent as strings.
- `V1__m1_identity_tenancy.sql` was edited in place, once, because it was never committed or deployed; only local dev databases had applied it and must be recreated. From now on the forward-only rule applies again.

**Reason:** Owner preference for long ids; BIGINT keys are smaller and faster to index and join than CHAR(36), and ordered inserts suit InnoDB clustered indexes. The enumeration risk is covered by the authorization rules that already apply to every request.

## ADR-019 — Tenant context filter (X-School-Id), deny by default

**Status:** ACCEPTED (Team Lead, M1-04, 2026-12-17, after architecture and security review; reversible).

**Decision:**
- Every JAX-RS resource method under `/api` requires a school context unless the method itself carries `@WithoutSchoolContext` (method level only; class-level opt-out is not possible). Opt-outs are for user-level (`/me`) and platform endpoints and are pinned by a golden allowlist test. Platform endpoints use the opt-out plus `PlatformAccess.require`.
- `SchoolContextRequestFilter` (`shared.auth`, post-matching, priority `ActiveUserRequestFilter.PRIORITY + 100`) runs after the active-user check. It fails closed: anonymous callers and a missing resource method are rejected. It reads `X-School-Id` as a header list, passes the single raw value to `SchoolAccessResolver`, and stores the result in the request-scoped `CurrentSchool`, whose `get()` never returns null and throws (500) when no context was resolved.
- Absent, empty or repeated header: 400 `SCHOOL_CONTEXT_REQUIRED`. Anything else that fails (malformed id, unknown, suspended or closed school, no or inactive membership, no known roles, platform admin): one 403 `SCHOOL_ACCESS_DENIED` with a byte-identical body, so responses never reveal whether a school exists (ids are sequential, ADR-018).
- Automatic `OPTIONS` on `/api` is rejected with 405 `METHOD_NOT_ALLOWED` before matching (closes M1-02 V-D1). Every `/api` response carries `Cache-Control: no-store`.
- Denials increment `tenant.school_context.denied` (no tags, because `/q/metrics` is unauthenticated until Q-OPS-1) and log at DEBUG without ids. No audit row per denial (row growth and DoS); a per-user rate limit on denials is an open item.
- Sub-resource locators and non-blocking reactive resource methods are not allowed under `/api` (architecture tests), so the filter always sees the final method and the blocking database read never runs on the event loop.
- A suspension or removal takes effect on the next request (the check commits before the use case runs). Any future path or body `schoolId` must equal the resolved context and is never used for data access (ADR-003).

**Reason:** Tenant isolation must not depend on each module remembering to check; forgetting must fail closed.

## ADR-020 — GET /me shape, membership listing rule and client school selection

**Status:** ACCEPTED (Team Lead, M1-05, 2026-12-17, after architecture and security review; owner decision Q-API-1).

**Decision:**
- `CurrentUser` is `{userId, fullName (nullable, from users.display_name only), platformAdmin (UX only), memberships}`; `email` and `phone` are removed (Q-API-1). `/me` takes no input: it ignores `X-School-Id`, query and body, and its only 403 is `ACCOUNT_INACTIVE`.
- A membership is listed only when the X-School-Id check would grant access: one shared predicate in `identity.application` (ACTIVE membership, ACTIVE school, not a platform admin, at least one known role with permissions). Roles are known codes in catalogue order. Platform admins get `platformAdmin = true` and no memberships (Q-ROLE-2). The cross-school read has its own port, `CurrentUserReadRepository`, because `SchoolMembershipRepository` methods are always school-scoped.
- School switching is stateless on the server. The Flutter client keeps the selection in `ActiveSchoolController` (accepts only listed schools, resets when the user changes, clears and refetches `/me` once on `SCHOOL_ACCESS_DENIED`). Repositories pass `xSchoolId` explicitly to the generated SDK; there is **no** `X-School-Id` interceptor, so the header has one source.
- Pre-pilot contract versioning: while no client is deployed, a minor `info.version` bump (here 1.0.2 → 1.1.0) may contain breaking changes; `/api/v1` is unchanged. After the pilot, breaking changes follow semantic versioning.

**Reason:** `/me` and the tenant filter must never disagree about which schools a user can use, and the tenant header must have exactly one source on the client.

## ADR-021 — Flutter OIDC client, token storage and session handling

**Status:** ACCEPTED (Team Lead, M1-06, 2026-12-17, after architecture and security review; reversible). Library pin recorded in `IMPLEMENTATION_STATUS.md` after the maintenance and compatibility check.

**Decision:**
- Sign-in is OIDC Authorization Code + PKCE S256 with `state` and `nonce`, through a maintained library behind the app-owned `OidcClient` port (`core/auth`). Default: package `oidc` on Android, iOS and Web; fallback: `flutter_appauth` on mobile. System browser only (Custom Tabs, `ASWebAuthenticationSession` with an ephemeral session, top-level redirect on web); no WebView, no password field, no client secret. Issuer, client id, redirect and post-logout URIs come only from `--dart-define` values in `AppConfig` (fail fast; release builds require https). Scope requested: `openid` (plus the API audience scope only if it is not already a default scope). The ID token is validated by the library (signature, `iss`, `aud`, `nonce`, `exp`/`iat` with leeway); the access token is opaque to the app, and roles come only from `/me`.
- Tokens: mobile only in `flutter_secure_storage` (device-only keychain/keystore, excluded from Android backup, wiped on first launch after reinstall or when unreadable); web only in memory, with one top-level redirect to re-authenticate after a reload (no iframe silent refresh). Never SharedPreferences, `localStorage`, cookies set by the app, URLs or logs.
- One `AuthInterceptor` (`QueuedInterceptor`), installed through an explicit `SchoolApiClient(interceptors: ...)` list so the generated auth interceptors are never used, attaches `Authorization: Bearer` only when scheme, host, port and base path match `AppConfig.apiBaseUrl`. Refresh is a standard `refresh_token` grant by the library, single-flight, timed from `expires_in` (never the device wall clock). On 401 (with or without the `UNAUTHENTICATED` body): one shared refresh and one retry; a second 401 or `invalid_grant` expires the session; a network error during refresh does not sign out; a 403 never refreshes. The app never starts sign-in automatically after an expiry, except the one-shot web reload restore.
- Sign-out clears locally first and always succeeds offline: cancel in-flight requests, clear tokens, invalidate every user- and school-scoped provider (S-03), clear the image cache, replace the route stack. Then best-effort RFC 7009 revocation (if advertised) and RP-initiated logout with `id_token_hint`. The next interactive sign-in after an explicit sign-out sends `prompt=login` and no `login_hint`. One signed-in account per install; no remembered accounts.
- A client-side `SessionKey(iss, sub, epoch)` scopes user state: a sign-out or a subject change recreates it, which resets `/me`, the school selection and the active role. It is never used for authorization and never logged.
- Riverpod automatic retry is disabled app-wide (`retry: (_, _) => null`); retries are user-initiated.
- The app implements no refresh-token rotation; whether Keycloak rotates (`revokeRefreshToken`) is an open owner question (Q-SEC-3). Realm: the app client drops the `email` and `profile` default scopes (data minimisation, ADR-015/020).

**Reason:** FR-IDENT-01, ADR-004 and ADR-014. Shared family phones and children's data favour short-lived, device-bound storage; anything in web storage is readable by any script on the page.

**Revisit when:** a backend-for-frontend cookie session is wanted for web, session lifetime or `offline_access` is decided (Q-SEC-2), or production App Links / Universal Links replace the placeholder scheme (Q-SEC-5).

## ADR-022 — Client route guards, role-aware shell and school-denial handling

**Status:** ACCEPTED (Team Lead, M1-06, 2026-12-17, after architecture and security review; reversible).

**Decision:**
- `go_router` redirects come from one pure function, in this order: session (restoring → `/splash`; signed out or expired → `/sign-in`), `/me` loading for the current session → `/splash`, `ACCOUNT_INACTIVE` → `/account-blocked`, other `/me` errors → `/error` (manual retry), platform admin → `/platform` only, no memberships → `/no-school-access` (Q-ONB-7 text), no active school → `/select-school` (skipped with a single membership), then the active role's route group. A pending location is kept only as an internal relative path that matches the route table (no open redirect) and is honoured only if the guards allow it.
- Route groups: `/admin`, `/principal`, `/teacher`, `/staff` (NON_TEACHING_STAFF), `/student`, `/parent`, plus `/platform` for platform admins (placeholder, no school data). Every shell and error screen offers sign-out.
- The active role is a UI-only choice among the active membership's known roles (default: first in catalogue order; reset on school change). Guards are UX only; the backend authorizes every request.
- The school id is not part of the URL; `ActiveSchoolController` stays the single source (ADR-020). The only persisted preference is the last school id (secure storage on mobile, `sessionStorage` on web), honoured only if `/me` lists it and wiped on sign-out.
- `403 SCHOOL_ACCESS_DENIED` is handled centrally by an interceptor that reads the request's `X-School-Id`: it calls `onSchoolAccessDenied()` only when the header equals the current selection, never retries the request, and the denied school is excluded from auto-selection until the user selects it explicitly. Screens never re-run a request because the selection changed. It reads the header only; there is still no `X-School-Id` setter interceptor.
- School-scoped read providers are keyed by school id, so a switch refreshes `/me` (roles) and dashboards (FR-IDENT-03).
- Error screens show localized messages chosen by the problem `code` only, never the server `detail`, `title` or exception text.

**Reason:** FR-IDENT-03, Q-ID-3 and Q-ONB-7(c). Closes the deny, refetch, auto-select loop noted in M1-05.

## ADR-023 — Phone sign-in lasts up to one month; web keeps short sessions

**Status:** ACCEPTED (owner decision Q-SEC-2, 2026-12-17; implemented in M1-06). Refines ADR-021 (session lifetime); ADR-014 is unchanged (standard OIDC).

**Decision:**
- Android and iOS builds request the standard OIDC `offline_access` scope, so a phone stays signed in for at most **30 days from sign-in**, or until the user signs out. Refreshing does not extend it. After 30 days the refresh fails with `invalid_grant` and the user sees the normal "session expired, sign in again" screen; the app does not track the month itself.
- Keycloak realm: `offline_access` is an **optional** client scope of `school-platform-app` (never a default scope); `offlineSessionMaxLifespanEnabled=true`, `offlineSessionMaxLifespan=2592000`, `offlineSessionIdleTimeout=2592000`. `scripts/check-keycloak-realm.py` allows `offline_access` only as an optional scope on the app client and fails if the maximum lifespan is disabled or above 2592000.
- The web build never requests `offline_access`: it keeps the normal SSO session (30 min idle, 10 h max) and memory-only tokens (ADR-021), because browsers are often shared or public.
- Sign-out on a phone must revoke the refresh (offline) token at the server (RFC 7009 revocation, or Keycloak logout with the refresh token). Local clearing still happens first and works offline; if revocation fails, a "pending revoke" record holding only that token in secure storage is retried on the next launch and deleted after success.
- Locking a user still takes effect on the next request (ADR-016 `ACCOUNT_INACTIVE`, membership checks), whatever the token lifetime.

**Reason:** Owner decision: parents and teachers should not have to sign in (and pay for an SMS OTP after M1-08) every day, but a lost or shared phone must not stay signed in for long. One month bounds the risk; the web stays short-lived.

**Follow-ups:** lost-phone session termination by a school or platform admin (Keycloak admin console "sign out all sessions" until an in-app tool exists); Keycloak refresh-token rotation (Q-SEC-3) is more valuable with long-lived tokens.

## ADR-024 — M1-06 implementation refinements to ADR-021 and ADR-022

**Status:** ACCEPTED (Team Lead, M1-06, 2026-12-17, after independent validation and security review; reversible). Supersedes the `QueuedInterceptor` detail of ADR-021; adds to ADR-022.

**Decision:**
- `AuthInterceptor` is a plain Dio `Interceptor`. Single-flight refresh lives in `AuthController` (one shared future). A `QueuedInterceptor` deadlocks when the retried request gets a second 401. Requests carry the session generation; a request stamped by an earlier session is rejected, never re-stamped with a newer token.
- A refresh that completes after sign-out (or any session change) must not leave tokens behind: the result is discarded, local token storage is cleared again, and on phones the newly obtained refresh token is revoked or queued for revocation.
- Phone revocation queue (ADR-023): the refresh token is queued in secure storage before the revocation call and removed after success; queue updates are serialised. A session lost through `expire()` with a still-valid refresh token is revoked the same way.
- OIDC network calls have a timeout and fail as a network error; the splash screen offers sign-out after a short delay while a session exists.
- On web, the pending authorization request (state, nonce, PKCE verifier) is kept in `sessionStorage` across the top-level redirect and deleted after the callback, whether it succeeds or is rejected. Tokens stay in memory only.
- ADR-022 addition: `/select-school?schoolId=N` may pre-select a school from a link, only through `ActiveSchoolController.select()` and only when `/me` lists it; a link never lifts the denial exclusion, only an explicit choice in the switcher does.
- The realm sets `defaultDefaultClientScopes` and `defaultOptionalClientScopes` explicitly without `offline_access`, and the checker enforces it, so no built-in or future client gets offline tokens by default.

**Reason:** Findings S6-01 to S6-08 and V6-01 to V6-03 of the M1-06 review. The library saves tokens when a refresh finishes, even after sign-out, so the app must clean up after it.

## ADR-025 — Phone number + SMS OTP sign-in inside Keycloak (M1-08)

**Status:** ACCEPTED; the **Limits** and **Client IP** bullets are SUPERSEDED by ADR-026 (2026-12-18). (Team Lead, 2026-12-18, after architecture review APPROVE WITH CHANGES and security design review PASS WITH CHANGES; owner decisions Q-OTP-1, Q-OTP-3, Q-OTP-4, Q-OTP-5 on 2026-12-18). Implements the owner decisions "Student/guardian sign-in", Q-ONB-7, Q-ID-8 and the approved sign-in follow-ups (`OPEN_QUESTIONS.md`).

**Decision:**
- **Where:** a small Keycloak extension, Java 21, Maven module `keycloak-extensions/sms-otp/`, compiled against Keycloak 26.8.1 (`keycloak-server-spi`, `keycloak-server-spi-private`, `keycloak-services`, all `provided`; not stable public APIs, so every Keycloak upgrade rebuilds and retests it). Built with the committed wrapper: `backend/mvnw -f keycloak-extensions/sms-otp/pom.xml verify`. Compose builds a Keycloak image with the JAR (multi-stage `build:`: Maven stage, then `quay.io/keycloak/keycloak:26.8.1`), so a missing or broken provider fails the image build instead of starting Keycloak without it. No third-party extension. The Flutter app, the backend and the contract do not change; identity stays `(iss, sub)` (ADR-011, ADR-014).
- **Flow:** one `Authenticator` + `AuthenticatorFactory` (provider id `phone-otp`) shows both pages (phone, then OTP) and keeps its state in auth-session notes. Realm browser flow `phone-otp-browser` = Cookie ALTERNATIVE, subflow {`phone-otp` REQUIRED} ALTERNATIVE, bound as the realm `browserFlow`; the app client has no flow overrides. No password, username or email form anywhere. `loginWithEmailAllowed=false`; registration form, reset password, remember-me and direct-access grants off. All dev-user `credentials` and `KC_DEV_USER_PASSWORD` are removed.
- **Phone step:** Indian mobile only (10 digits starting 6–9, optional `+91`/`0`), normalised to E.164 `+91XXXXXXXXXX`. No user lookup happens before the OTP is verified. Every well-formed number gets the same page, text and timing ("OTP sent"), including when a limit blocks the send (the text is then the same "try again later" for every number) (Q-ONB-7a).
- **OTP:** 6 digits from `SecureRandom`. The auth session stores only `HMAC-SHA256(serverKey, authSessionId ‖ phone ‖ otp)`, the issue time and the attempt count; `serverKey` comes from the environment (`KC_SPI_..._OTP_HMAC_KEY`, required, fail at start-up if missing), never from the session store. Valid 5 minutes, only in the auth session that issued it. A failed attempt is recorded before the comparison (constant-time). 3 wrong tries or a success delete the OTP (single use, no replay).
- **Limits (owner Q-OTP-1, 2026-12-18; all in the authenticator config in the realm JSON):** per phone: at least 30 s between sends, at most 5 sends per hour and 10 per day; 10 wrong codes in 24 h block sends to that number for 24 h. Per client IP: 100 sends per hour (IPv6 counted per /64). Whole realm: 500 sends per day, after which sending stops (circuit breaker) and an error-level alert line is logged. Counters live in Keycloak's `SingleUseObjectProvider` as fixed-window slots claimed with `putIfAbsent` (no get-then-put), keyed by `HMAC(serverKey, phone)` or IP, never the plain number. OTP failures are not reported to Keycloak's brute-force detector (it would reveal accounts and adds a second lockout path); the extension's own counters are the control. Accepted trade-off: someone spamming a victim's number can block that number for up to 24 h.
- **Client IP:** `start-dev` uses the socket address. Production must set `proxy-headers=xforwarded` together with `proxy-trusted-addresses` (load balancer only); recorded for the deployment item.
- **Accounts (owner Q-OTP-3, 2026-12-18):** after the OTP is verified the user is found by the `phone_number` attribute (exact E.164). If none exists, a bare account is created: random username, `phone_number`, enabled, no email, name or password, no school data. Creation takes a lock (`putIfAbsent("create:" + HMAC(phone))`) and searches again after creating. More than one account with the number fails closed with a generic error; an admin runbook fixes duplicates. Disabled accounts cannot sign in. The bare account grants nothing until a school code links it (Q-ONB-5/7); the backend provisions the app user on first `/me` (ADR-016) and the app shows the Q-ONB-7 screen. Keycloak's registration form stays off (Q-ID-8). Accounts with no membership are deleted after N days (follow-up, Q-PRIV-2).
- **User profile:** the realm import declares the user profile: `phone_number` with pattern `^\+91[6-9]\d{9}$`, editable by admins only (users cannot view-edit it in the account console); email, first and last name not required; unmanaged attributes off; the `VERIFY_PROFILE` and `UPDATE_PROFILE` required actions disabled, so a new account gets its token straight after the OTP. The built-in `phone` client scope is never attached to the app client.
- **SMS sender interface:** a Keycloak SPI `sms-sender`, one method send(E.164 number, message). There is no default provider: if none is configured, Keycloak start-up fails and no "OTP sent" page is ever shown. Dev provider `log` writes the OTP to the Keycloak log and refuses to start unless Keycloak runs in dev mode and `KC_SPI_SMS_SENDER__LOG__ENABLED=true` (set only in Compose); when another provider is selected the `log` factory stays inactive and does not block start-up. Production uses an MSG91 provider (Q-OTP-2) built with the deployment work once DLT sender and template registration exist, with provider-side spend caps; it never logs request bodies. No real SMS is sent in M1-08.
- **Logging and privacy:** phone numbers appear in logs only as the last 2 digits (the dev `log` sender's OTP line is the only exception); OTPs are never logged otherwise; Keycloak event details must not record the phone. Error pages never reveal whether a number is registered.
- **Pages:** FreeMarker templates and `messages_en.properties` under `theme-resources/` in the JAR, on the default login theme with the app name; mobile-friendly; OTP field `inputmode="numeric"` and `autocomplete="one-time-code"`; resend with a 30 s countdown; "Change number"; the number shown masked (`+91 98xxxxxx21`).
- **Dev users:** the six synthetic users get `phone_number` `+919999900001` … `+919999900006`, no credentials.
- **Checks:** `scripts/check-keycloak-realm.py` enforces: realm `browserFlow` = `phone-otp-browser` containing the `phone-otp` provider and no password/username form; no client flow overrides; no user `credentials`; `loginWithEmailAllowed=false`; registration, reset and remember-me off; direct grants off; the user-profile rules above; `VERIFY_PROFILE`/`UPDATE_PROFILE` disabled; unique, valid `phone_number` values in the import; with self-test cases for each. Tests: JUnit unit tests (normaliser, HMAC, counters, limits under concurrency) and a Testcontainers Keycloak integration test (`com.github.dasniko:testcontainers-keycloak`) with the real realm JSON and the built provider, driving the flow over HTTP (OTP read from the container log) up to a token; it also covers same response for unknown numbers, limits, duplicates, disabled users, no password form, and no profile form after the OTP. CI gets a job running the module's `verify`.

**Owner-accepted risks (2026-12-18):** SIM swap: phone OTP is the only factor, including for Principal, School Admin and Platform Admin; a second factor for those roles is decided before the pilot (Q-OTP-4). Recycled numbers: links of an account with no sign-in for 90 days are paused until the school re-confirms with a fresh code; built in M2 (Q-OTP-5).

**Reason:** owner decisions: phone + OTP for all roles inside the IdP; OTP first, then the registration check; MSG91 behind an interface. A custom authenticator is small, keeps the app standard-OIDC and avoids a third-party extension.

**Consequences:** the Compose Keycloak is now a locally built image; after a realm change the container must be recreated. Each sign-in after sign-out (`prompt=login`) and each iOS sign-in costs an SMS, and the web costs about one SMS per working day (SSO max 10 h). Production needs MSG91 credentials, DLT registration, spend caps, trusted proxy settings and an SMS-volume alert before go-live.

## ADR-026 — SMS OTP abuse controls and sign-in lockdown (M1-08 security review)

**Status:** ACCEPTED (Team Lead, 2026-12-18; the owner approved the S8-01 proposal and asked for every security finding to be fixed). Supersedes the **Limits** and **Client IP** bullets of ADR-025. Everything else in ADR-025 stands.

**Context:** the M1-08 security review (S8-01 to S8-08) showed two problems:
- An attacker using about 5 IPs could use up the hard realm budget of 500 SMS a day in seconds. That stopped new sign-ins for every school until the UTC day reset.
- The proxy setting in ADR-025 let clients choose their own IP.

**Decision:**
- **Limits per number (unchanged from Q-OTP-1):**
  - at least 30 s between sends, 5 per hour and 10 per day;
  - 10 wrong codes in 24 h block the number for 24 h. The block now also refuses guesses on codes issued before it (S8-03).
  - 100 sends per client IP per hour (IPv6 per /64).
- **New per-prefix limit:** 300 sends per hour per IPv4 /24 or IPv6 /48.
- **Realm (S8-01):**
  - 500 sends a day is now an **alert threshold**, not a stop. It logs one error-level `ALERT` line and turns on the challenge for every send until the UTC day ends.
  - 5,000 a day is a **hard backstop** against runaway cost.
  - The SMS provider's spend cap (Q-OTP-2) is the real cost ceiling and must be set at deployment.
  - All values are in the authenticator config (`realmAlertPerDay`, `realmMaxPerDay`, `prefixMaxPerHour`, `ipChallengeAfterPerHour`, `prefixChallengeAfterPerHour`, `powBits`).
- **Challenge:**
  - A send needs a solved proof-of-work challenge when any of these holds: the realm passed its alert threshold, the client IP sent 10 or more in the current hour, or its prefix sent 30 or more.
  - The page carries a random challenge, single use and stored in the auth session. The browser finds n so that SHA-256(challenge ":" n) starts with 18 zero bits; that takes about 1 to 2 s in Chrome. The browser submits on its own. A missing or wrong solution gets the same page with a new challenge, and no SMS is sent.
  - The trigger never depends on the number, so it reveals nothing about accounts.
  - The challenge is self-hosted: no third-party CAPTCHA sees children's or parents' traffic. It raises the cost of bulk sending but does not stop a well-resourced attacker. A third-party CAPTCHA is an open option (Q-OTP-6).
- **Not done: a lower limit for numbers never seen before.** It would treat known and unknown numbers differently, which reveals which numbers are registered (Q-ONB-7a).
- **Client IP (replaces ADR-025):** production sets `proxy-headers=xforwarded` with `proxy-trusted-addresses` (load balancer only). The **edge proxy must overwrite `X-Forwarded-For` with the connecting address** (nginx: `proxy_set_header X-Forwarded-For $remote_addr;`), never append to what the client sent; Keycloak uses the leftmost value (S8-02). The deployment smoke test sends a forged `X-Forwarded-For` and confirms the address Keycloak records.
- **Other sign-in routes (S8-04):** the realm binds `registrationFlow`, `directGrantFlow`, `resetCredentialsFlow` and `firstBrokerLoginFlow` to `deny-all`, a flow with only a REQUIRED `deny-access-authenticator`. A password an admin sets can therefore never be used to get tokens, through any client including `admin-cli`. `scripts/check-keycloak-realm.py` enforces this.
- **Unique numbers (S8-05):** the user-profile validator `up-unique-phone-number` (in the extension) refuses a `phone_number` that another account holds, on every write through the user profile. Keycloak answers 400 with `phoneNumberInUse`. Sign-in still fails closed on duplicates.
- **Server key (S8-06):**
  - Outside dev mode, the HMAC key must be hex of at least 64 characters, or standard base64 of at least 32 bytes (`openssl rand -hex 32`). Values containing `dev_only`, `change_me`, `changeme` or `example` are refused at start-up.
  - Dev mode keeps accepting any value of 32 or more characters.
  - Rotating the key invalidates open codes and resets every counter and block.
- **Dev numbers (S8-07):** `+919999900000` to `+919999909999` (the synthetic dev users) get codes only through the dev `log` sender. With any other sender, the same page is shown and nothing is sent. Production and staging realms must not import the dev users.
- **Dev sender (V8-01):** the `log` provider refuses to start only when it is the selected provider; otherwise it stays inactive.

**Accepted (S8-08):**
- Counters live in Keycloak's single-use cache, so a full restart clears them; a rolling restart keeps them.
- Creating a bare account is logged but raises no Keycloak event.
- Bare accounts are kept until the Q-PRIV-2 deletion job exists.
- The SMS has no WebOTP line; that waits for the DLT template.
- The page shows whether a number is currently rate-limited (never whether it is registered).

**Reason:** owner approval of the S8-01 proposal; security review findings S8-01 to S8-07.

**Consequences:**
- Under attack, users solve a 1 to 2 s browser challenge instead of losing sign-in. Sign-in needs JavaScript and `crypto.subtle` (https or localhost) while the challenge is on.
- A determined attacker can still spend up to the hard backstop each day, so the provider spend cap and the alert are required before go-live.

## ADR-027 — M2 configuration write conventions; school profile and campuses (M2-01)

**Status:** ACCEPTED (Team Lead, 2026-12-18, after architecture review APPROVE WITH CHANGES and database design review). D1 (whether the Principal may edit) is applied with the reversible default and is pending owner confirmation (Q-M2-1).

**Context:** M2-01 is the first configuration write slice. M2-02 to M2-07 will copy its patterns, so they are fixed here once.

**Decision (conventions for every M2 configuration write):**
- **Errors:**
  - 400 `VALIDATION_FAILED`, with `Problem.fieldErrors`, for invalid fields.
  - 400 `INVALID_REQUEST` for malformed JSON.
  - 409 `DUPLICATE_CODE`, with `fieldErrors[code]`, when a code is already used in the same school. A check runs first, and a violation of the named unique key maps to the same response.
  - 409 `VERSION_CONFLICT` for a stale `version`.
  - 404 `NOT_FOUND`, identical for another school's id and a missing id.
  - 409 `CAMPUS_STATE_CONFLICT` (or a `<THING>_STATE_CONFLICT` code) for state rules.
- **Concurrency:** every editable resource returns a `version` (int64), and every PATCH must send it. A JPA `@Version` mismatch also returns 409 `VERSION_CONFLICT`.
- **PATCH:** `application/merge-patch+json`.
  - Unknown fields are ignored.
  - Read-only fields (`id`, `code`, `status` where not editable, `defaultLanguage`, `schoolId`) get 400.
  - Whitespace-only values get 400; values are never trimmed (ADR-015).
  - Clearing an optional field: JSON `null` if the generated Dart client can send it. Otherwise an empty string `""` clears it, and the contract documents which applies.
- **No hard delete:** status `ACTIVE`/`INACTIVE`. Codes are immutable after creation and stay reserved after deactivation, because CSV import (M2-06) keys on them.
- **Lists:** paged (`page`, `size` ≤ 100, `PageMeta`) with an optional `status` filter.
- **Audit:** `auditprivacy.application.AuditRecorder` writes one row per successful change in the caller's transaction. `before_json`/`after_json` use a field allowlist. Contact values (phone, email) are never recorded, only the field names. Denied attempts are not audited.

**Decision (M2-01 specifics):**
- **Profile fields:**
  - **Editable:** `name`, `shortName`, `board`, `managementType`, `affiliationNumber`, `udiseCode`, `establishedYear`, `mediumOfInstruction`, `contactPhone` (E.164), `contactEmail`, `website` (http/https), `timezone` (an exact IANA region id; offsets refused).
  - **Read-only:** `id`, `code`, `status`, `defaultLanguage` (`en`, owner decision).
  - **Deferred:**
    - grade range and academic-year start month (M2-02, derived from grade levels: one source of truth);
    - logo, facilities and home page (file assets, M3-04, Q-ONB-3);
    - subscription fields (a platform item);
    - the one-time permanent school code (its own item, M2-01b).
- **Enums:**
  - `board`: CBSE, ICSE, STATE_BOARD, IB, CAMBRIDGE, OTHER. NOT NULL, default CBSE, byte-exact CHECK.
  - `managementType`: PRIVATE_UNAIDED, PRIVATE_AIDED, GOVERNMENT, LOCAL_BODY, CENTRAL_GOVERNMENT, OTHER. Nullable, byte-exact CHECK.
  - Adding a value needs a forward migration and a contract change.
- **Address:** lives on the campus, as typed `PostalAddress` in the API (line1, line2, city, district, ISO 3166-2:IN `state`, `pinCode`, https `mapUrl`) and explicit columns in the database (filterable, CHECK-able). The school's address is its default campus's address. A registered-office address can be added later.
- **Campuses:**
  - Code `^[A-Z0-9][A-Z0-9-]{1,19}$`, unique per school, immutable.
  - Exactly one default per school once a campus exists. "At most one" and "the default is ACTIVE" are enforced in the database (functional unique key and CHECK); "at least one" is enforced in the application: the first campus becomes the default.
  - The default cannot be deactivated, and neither can the last active campus.
  - Switching the default runs in one transaction under `SELECT … FOR UPDATE` on the school row.
  - `(school_id, id)` is unique, for composite FKs from M2-02 onwards.
  - The pilot is single-campus: the campus UI stays minimal.
- **Migrations:** `V4__m2_school_profile.sql` (schools columns, plus the byte-exact `ck_schools_status` fix) and `V5__m2_campuses.sql`. There is no default-campus backfill (no deployed database exists); the dev seed adds a `MAIN` default campus per seed school, and the application accepts a school with zero campuses. UDISE codes are not unique in the database for now (Q-M2-2).
- **Permissions (D1):** `SCHOOL_PROFILE_MANAGE` (School Admin and Principal, as in ADR-017) governs the profile and campuses. `SCHOOL_PROFILE_READ` (all school roles) reads them. A Platform Admin acts through the platform item, not these endpoints.
- **Flutter:** a "School" item in the `/admin` and `/principal` route groups; the profile screen with campuses as a section edited in dialogs; edit controls shown from a UX-only role map; `/me` is refreshed after a rename.

**Reason:** the architecture and database design reviews for M2-01, the owner decisions (single-campus pilot, English only, Q-ONB-8), ADR-015, ADR-017, ADR-018 and ADR-020.

**Consequences:** the contract goes to 1.2.0. These changes are breaking, but no client uses these operations yet. M2-01 builds the first audit writer and the shared validation, JSON, optimistic-lock and duplicate mappers. The future platform school-creation item must create the default campus in the same transaction.

## ADR-028 — Platform school creation and editing (M2-01a)

**Status:** ACCEPTED (Team Lead, 2026-12-18, under the owner's instruction to apply reversible defaults without waiting; every part is reversible).

**Context:** Q-ONB-1 lets the app-owner Platform Admin create, edit, suspend and reactivate schools, with no access to student or guardian data (Q-ID-4). Q-ONB-8 lists the creation fields. ADR-027 fixed the configuration write conventions and says school creation must make the default campus in the same transaction.

**Decision:**
- Endpoints under `/api/v1/platform/schools` (`listPlatformSchools`, `createPlatformSchool`, `getPlatformSchool`, `updatePlatformSchool`) and `/api/v1/platform/schools/{schoolId}/default-campus` (`updatePlatformSchoolDefaultCampus`). All are `@WithoutSchoolContext`, pinned by the golden allowlist; `X-School-Id` is ignored.
- Authorization: a request-scoped `CurrentPlatformAdmin.require(PlatformPermission)` over `PlatformAccessResolver`. Permissions `SCHOOL_READ` (new; `RolePermissions.VERSION` 2), `SCHOOL_CREATE`, `SCHOOL_UPDATE`, `SCHOOL_STATUS_CHANGE`. Platform use cases never inject `CurrentSchool` and never read users, memberships or student and guardian data (ArchUnit rule). School endpoints keep refusing Platform Admins.
- Create inserts the school (ACTIVE, `defaultLanguage` `en`, temporary code) and its default campus `MAIN` ("Main campus", ACTIVE, default) in one transaction, with `SCHOOL_CREATED` and `CAMPUS_CREATED` audit rows whose `school_id` is the new school.
- Temporary code: `TMP-` plus 8 `SecureRandom` characters from `23456789ABCDEFGHJKLMNPQRSTUVWXYZ`, checked for uniqueness with up to 5 retries, backstopped by `uq_schools_code` → 409 `DUPLICATE_CODE` (field `code`). M2-01b reserves the `TMP-` prefix for final codes.
- Stored at creation: required `name`, `shortName`, `board` (default CBSE), `contactPhone`, `timezone` (default Asia/Kolkata), address `line1`, `city`, `state`, `pinCode`; optional `managementType`, `affiliationNumber`, `udiseCode`, `establishedYear`, `mediumOfInstruction`, `contactEmail`, `website`, address `line2`, `district`, `mapUrl`.
- PATCH reuses the ADR-027 profile rules through a shared patcher and adds `status` (ACTIVE↔SUSPENDED only; CLOSED or leaving CLOSED → 409 `SCHOOL_STATE_CONFLICT`) with optional `statusReason` (≤ 500) stored as the audit reason (`SCHOOL_STATUS_CHANGED`). Suspension takes effect on the members' next request (ADR-019).
- The platform may edit the default campus name and address only.
- Deferred: the Principal invitation and its name and phone (M2-03, Q-ID-9; data minimisation), subscription fields, classes offered and academic-year start month (M2-02), logo and home page, usage counts, search, Idempotency-Key, CLOSED status (retention questions), UDISE uniqueness (Q-M2-2 stays non-unique).
- No migration. Contract 1.3.0 (additive). Flutter: the `/platform` home becomes a school list with create, edit and suspend dialogs; no school id in routes.

**Reason:** the M2-01a architecture and database design review, Q-ONB-1, Q-ONB-8, Q-ID-4, ADR-017, ADR-019, ADR-020, ADR-027, and DPDP data minimisation.

**Consequences:** a retried create can make two schools (the client disables the button while saving). The School Admin and the Platform Admin share `schools.version`, so 409s are expected and the UI reloads. Fields required at creation can still be cleared later through the ADR-027 profile PATCH.

## ADR-029 — One-time permanent school code (M2-01b)

**Status:** ACCEPTED (Team Lead, 2026-12-18, under the owner's instruction to apply reversible defaults without waiting). The correction path is an open owner question (Q-M2-6).

**Context:** Q-ONB-2 (owner direction): the Principal chooses the school's permanent code. ADR-028 gives every new school a temporary `TMP-` code. The plan item says the code is set once, with a warning before saving.

**Decision:**
- `POST /api/v1/school/code-finalization` (`finalizeSchoolCode`), school context required, body `{code, version}`, returns the updated `SchoolProfile`. It requires the new `SCHOOL_CODE_FINALIZE` permission, held only by PRINCIPAL (`RolePermissions.VERSION` 3). A dedicated command, not a profile PATCH field: its permission differs from `SCHOOL_PROFILE_MANAGE`, it runs once, and it has its own audit action. `code` stays read-only in every PATCH.
- Rules: 4 to 20 characters matching `^[A-Z0-9][A-Z0-9-]{2,18}[A-Z0-9]$`, no `--`, at least one letter (a code must not look like a phone or UDISE number), no `TMP-` prefix, not a reserved word (ADMIN, PLATFORM, SYSTEM, SUPPORT, ROOT, API, TEST, DEMO, NULL, NONE). Upper case only; the server never trims or changes case. Unique across the platform, case-insensitively, through `uq_schools_code`; the pre-check excludes the caller's own school so it can keep its legacy code.
- Set once: any later attempt, even with the same code, gets 409 `SCHOOL_CODE_STATE_CONFLICT` (checked before uniqueness). Changing a code and the 90-day redirect are out of scope.
- Migration V6: `schools.code_finalized_at DATETIME(6) NULL` and `ck_schools_final_code`, which checks the format and the `TMP-` prefix only for finalized rows (temporary, legacy and test codes stay valid). No backfill. The dev seed gives `dev.school.admin` the PRINCIPAL role in school A so the flow can be shown.
- `SchoolProfile.codeFinalizedAt` (read-only, nullable) is also visible to the Platform Admin through `PlatformSchool.profile`. The platform cannot set or change a code. `/me` is unchanged.
- Audit action `SCHOOL_CODE_FINALIZED` (codes are not personal data). No code-availability endpoint (it would be an enumeration oracle). Optimistic `@Version` locking; the unique key catches races.
- Flutter: the profile screen shows "Temporary" or "Permanent since …"; a "Set school code" button for PRINCIPAL only (UX; the server enforces) opens a dialog with a permanence and personal-data warning that must be confirmed. The Platform Admin list shows Temporary or Permanent.
- Contract 1.4.0 (additive).

**Reason:** the M2-01b architecture and database design review, Q-ONB-2, ADR-017, ADR-027, ADR-028.

**Consequences:** until Q-M2-6 is answered, a wrong code can be corrected only by a documented support database fix. The School Admin and the Principal share `schools.version`. No real Principal exists before M2-03 invitations, so schools keep `TMP-` codes until then except in seed data. DUPLICATE_CODE reveals that a code exists to an authenticated Principal before finalization; rate limiting is deferred.

## ADR-030 — Academic structure: years, grade levels, sections, subjects (M2-02)

**Status:** ACCEPTED (Team Lead, 2026-12-19, under the owner's instruction to complete M2 with reversible defaults). Owner questions Q-M2-7 and Q-M2-8 stay open; their defaults are applied.

**Context:** FR-ORG-01 (duplicate grade and subject codes are rejected), FR-ORG-02 (sections per academic year), Q-ACAD-1 (DECIDED: sections are recreated each academic year). Contract 1.4.0 carries unimplemented pre-M2 stubs for `/academic-years`, `/grade-levels`, `/sections` and `/subjects` with no client consumers. The reference schema's `sections` table has no `academic_year_id`.

**Decision:**
- Migration V7 adds `academic_years`, `grade_levels`, `sections` and `subjects`, every table with `school_id`, `UNIQUE(school_id, id)`, `version`, `created_at` and `updated_at`. Sections carry `academic_year_id` and reference year, grade and campus through composite `(school_id, …)` foreign keys, so a section can never point at another school's rows.
- Academic years: `PLANNED`, `ACTIVE` or `ARCHIVED`; `ends_on > starts_on`; at most one current year per school, enforced by a functional unique key; setting a year current clears the old one in the same transaction; an archived year cannot be current and is read-only. Date overlap between non-archived years is checked in the application under a school row lock (MySQL cannot express range exclusion).
- Grade levels and subjects: upper-case code, unique per school, immutable after creation; `ACTIVE` or `INACTIVE`. Grade `display_order` is unique per school. Subjects keep `isActive` in the contract for compatibility and add `status`.
- Sections: name 1–40 characters, unique per (year, grade) case-insensitively; optional advisory capacity 1–200 (enforced by enrollment in M2-05); year and grade immutable; `ACTIVE` or `ARCHIVED`. A new section needs an active grade, an active campus and a non-archived year.
- No hard delete in M2-02: archive or deactivate only.
- Contract 1.5.0, additive in practice: PATCH (merge patch with `version`), set-current and archive commands are added; `listSections` stays an array bounded by an `academicYearId` filter (default: the current year); `createSection` requires `academicYearId` (the stub had no consumers).
- Permissions reuse `ACADEMIC_STRUCTURE_READ` (School Admin, Principal, teachers) and `ACADEMIC_STRUCTURE_MANAGE` (School Admin) from ADR-017. No new permission.
- Every create, update, set-current, archive and status change writes an audit event in the same transaction.
- Dev seed (fictitious): year 2026-27 (1 April 2026 to 31 March 2027, current), grades 1–12, sections A and B for grades 1–5 on campus MAIN, subjects ENG, HIN, MATH, EVS, SCI and SST.
- Flutter: an Academic structure area in the admin shell with years, grades, sections (year selector) and subjects; write actions only for roles that hold the manage permission (UX only).

**Reason:** the M2-02 architecture design review, Q-ACAD-1, FR-ORG-01/02, ADR-017, ADR-027.

**Consequences:** copying sections to a new year, subject-to-grade curriculum mapping, timetable and capacity enforcement are later work (M2-05, M2-07 or follow-ups). Year overlap correctness relies on application locking, not a database constraint.

## ADR-031 — Who manages subjects; class-wise subjects (M2-02b, M2-02a)

**Status:** ACCEPTED (owner decision, 2026-12-19). Refines the permission part of ADR-030 for subjects only; ADR-030 stays ACCEPTED for everything else.

**Context:** ADR-030 lets only the School Admin (`ACADEMIC_STRUCTURE_MANAGE`) create and edit subjects, and a subject belongs to the whole school, not to a class. The owner decided that subjects are added class-wise by the Principal or by teachers, and can be edited; asked which teachers, the owner chose the class teacher only.

**Decision:**
- New permission `SUBJECT_MANAGE`, granted to SCHOOL_ADMIN and PRINCIPAL (`RolePermissions.VERSION` bump). Creating and editing subjects requires `SUBJECT_MANAGE` instead of `ACADEMIC_STRUCTURE_MANAGE`. Reading is unchanged (`ACADEMIC_STRUCTURE_READ`). Years, grades and sections keep `ACADEMIC_STRUCTURE_MANAGE` (School Admin only). This is M2-02b, done now.
- Later (M2-02a, after M2-03): subjects are attached to a class, and the class teacher of that class may add and edit its subjects. That permission is object-scoped: the backend must check the caller is the class teacher of the target class on every request. Whether "class" means grade or section is Q-M2-9.

**Reason:** owner decision; in pilot schools the Principal and class teachers decide which subjects a class studies.

**Consequences:** contract text for subject create and update changes (no shape change). The Flutter Academic structure page shows subject write controls to the Principal; years, grades and sections stay read-only for them. M2-02a needs a migration (subject-to-class link) and a class-teacher assignment, which does not exist until M2-03/M2-07.

