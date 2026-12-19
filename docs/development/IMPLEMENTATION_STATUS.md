# Implementation Status

**Current phase:** M1 IN PROGRESS. M0 COMPLETE: tagged `milestone-m0-complete` at `9f11aefe717424902b1c3b21c3d3182c49fe8c0b` on 2026-12-16. M1-01 COMPLETE (commit `787c49b`). M1-07 COMPLETE (2026-12-17). M1-02, M1-03, ADR-018 and M1-04 COMPLETE (2026-12-17, commit `30fa071`). M1-05 COMPLETE (2026-12-17, committed on feature/m1-identity at the owner's request). M1-06 COMPLETE (2026-12-17; its known defect V6-06 was fixed by M1-06a). M1-08 IMPLEMENTED AND VALIDATED (2026-12-18, independent validator PASS WITH NOTES; V8-01 and V8-03 fixed); taken before M1-06a (the owner asked to resume M1-08). M1-06a COMPLETE (2026-12-18, independent validator PASS WITH NOTES). M1-08 security review PASS WITH NOTES (2026-12-18); S8-01 to S8-07 fixed (ADR-026). M1-08 COMPLETE (owner browser check 2026-12-18). All M1 plan items are ticked; M1 still needs its milestone review and tag (see "M1 open items"). **M2 started on 2026-12-18 by owner override** (see Prerequisite overrides). M2-01 COMPLETE (2026-12-18, validator PASS WITH NOTES, build diagnostics PASS). M2-01a COMPLETE (2026-12-18, validator and security review PASS WITH NOTES, build diagnostics PASS). M2-02 COMPLETE (2026-12-19, validator and security review PASS WITH NOTES, build diagnostics PASS). M2-02b COMPLETE (2026-12-19, owner decision ADR-031: the Principal manages subjects; validator PASS, build diagnostics PASS). M2-02a (class-wise subjects, class teacher edits) is planned after M2-03 and waits on owner question Q-M2-9.
**Application code status:** Foundation only. No school business workflows are implemented.

| ID | Status | Notes |
|---|---|---|
| M0-01 | Done (local) | Toolchain verified (see below). Maven Wrapper 3.3.4 added in `backend/`, pinning Maven 3.9.12 with `distributionSha256Sum`. The SHA-512 was cross-checked against Apache's published checksum. CI uses `./mvnw`. |
| M0-02 | Done | Quarkus 3.40.2.1 boots in dev mode against Compose MySQL. `/q/health` returns UP (including the DB check), `/q/openapi` returns 200 and serves the static contract, `/q/swagger-ui/` returns 200. `PlatformEndpointsTest` (4 tests) asserts this using Dev Services MySQL 8.4. |
| M0-03 | Done | Android/iOS/Web platform folders created (`--org com.acme.schoolplatform`). Format, analyze and test are all clean. `flutter build web` succeeds. The web dev server was started and served `index.html`. Chrome 159 is detected; an interactive Chrome window was **not** opened, and Android/iOS builds were **not** run (no emulator or Xcode in this environment). |
| M0-04 | Done | `mysql:8.4` (8.4.13, utf8mb4/utf8mb4_0900_ai_ci) and `redis:7-alpine` report healthy via `docker compose up -d --wait`. Health checks and `.env.example` already existed. |
| M0-05 | Done (re-scoped) | The review is done and the reference schema loads on MySQL 8.4. Converting it into Flyway migrations is re-scoped to **M1-07**: owner-approved on 2026-12-16 (M0-R-004), per the accepted part of ADR-013 (per-milestone migrations). Flyway stays disabled until M1-07. |
| M0-06 | Done | `/q/openapi` serves the canonical contract. Byte-equality is enforced by `contract.py check` and by `PlatformEndpointsTest`. The Dart SDK is generated with OpenAPI Generator 7.28.0 (Docker), including the `built_value` `.g.dart` files, and is committed. Regeneration was verified to be byte-identical. |
| M0-07 | Done | `.github/workflows/ci.yml` has three jobs: `backend` (`./mvnw test`), `frontend` (format, analyze, test against the committed SDK), and `contract` (verify sync, regenerate SDK, fail on any diff). Hosted CI is green on GitHub: run 49853901251 on `9f11aef` (backend, frontend, contract). _(Updated 2026-12-16 at the M0 release gate.)_ |

## Changes made in M0

- `git init`; the baseline starter was committed on `main`. M0 work was committed directly on `main` and pushed to `origin/main`. _(Corrected 2026-12-16, M0-R-005: no `m0-foundation` branch exists.)_
- **Backend:**
  - Added the Maven Wrapper.
  - `quarkus-junit5` → `quarkus-junit` (relocated artifact).
  - Removed the hard-coded weak root datasource default from `application.properties`. Dev defaults now match `.env.example`, test uses Dev Services, and prod has no defaults. _(Corrected 2026-12-16, M0-R-005/M0-R-003: the same weak default remained in the committed `compose.yaml` until the M0 review remediation. It stays in pushed history; the owner chose fix-forward.)_
  - Added `PlatformEndpointsTest`.
- **SDK generation scripts (`.sh`/`.ps1`):**
  - Docker now runs as the invoking user. Before this, the generated files were owned by root.
  - The scripts now run `dart run build_runner build`. Without it the `built_value` models do not compile.
- **Flutter:**
  - Migrated `package:flutter/material.dart` → `package:material_ui/material_ui.dart`. Flutter 3.50 deprecates the former, and `flutter analyze` failed on it.
  - Excluded the generated `packages/**` from app analysis.
  - Formatted the starter files.
  - Added `schoolApiClientProvider`, which wires the generated client to `AppConfig.apiBaseUrl`, plus a test for it.
- **Docs and scripts:** use `./mvnw`. Documented the host port-conflict workaround (`MYSQL_PORT`, `DB_URL`, `quarkus.http.port`).
- **Docs:** added `docs/architecture/m0-contract-schema-review.md` and appended 9 questions to `docs/product/OPEN_QUESTIONS.md`.

## Validation log

### 2026-12-15 — M0 (Linux, Ubuntu 26.04.1)

**Toolchain:**

| Tool | Version | Notes |
|---|---|---|
| Java | OpenJDK 21.0.13.1 | |
| Maven | 3.9.12 | system install; the wrapper pins the same version |
| Flutter / Dart | 3.50.3 stable / 3.14.3 | |
| Docker / Compose | 29.10.2 / v5.8.1 | |
| Node | v22.22.1 | |
| Python | 3 | present |
| OpenAPI Generator | 7.28.0 | no global CLI; uses the pinned Docker image `openapitools/openapi-generator-cli:v7.28.0` |
| PowerShell | — | not installed, so the `.ps1` scripts were edited but **not executed** |

**Commands and results:**

| Command | Result |
|---|---|
| `scripts/verify-all.sh` | exit 0 |
| ↳ `scripts/verify-contract-sync.sh` | `OK: Quarkus static OpenAPI copy matches canonical contract.` / `OK: Generated Dart SDK source hash matches canonical contract.` / `No validation issues detected.` |
| ↳ `cd backend && ./mvnw -B -ntp test` | `Tests run: 4, Failures: 0, Errors: 0, Skipped: 0` — `BUILD SUCCESS` (Dev Services MySQL 8.4) |
| ↳ `cd frontend && dart format --output=none --set-exit-if-changed lib test` | `Formatted 7 files (0 changed)` |
| ↳ `flutter analyze` | `No issues found!` |
| ↳ `flutter test` | `+2: All tests passed!` |
| `cd frontend && flutter test --dart-define=API_BASE_URL=https://staging.example.invalid/api/v1` | `+2: All tests passed!` |
| `cd frontend && flutter build web` | `✓ Built build/web` |
| `docker compose up -d --wait mysql redis` | both healthy. Required `MYSQL_PORT=3307` in the local `.env` because a host MySQL owns 3306. |
| `./mvnw quarkus:dev -Dquarkus.http.port=8081` with `DB_URL` → `:3307` | health UP, `/q/openapi` 200, `/q/swagger-ui/` 200. Port 8080 was in use on the host. |
| `scripts/generate-api-client.sh`, run twice | identical output (no diff against the index) |
| `cd frontend/packages/school_api_client && dart analyze` | 0 errors; 3 warnings in generated code (unused imports, unused parameter) |

**Not run:**
- GitHub-hosted CI: not run at the time. It was later verified green (run 49853901251 on `9f11aef`, 2026-12-16).
- PowerShell scripts.
- Android/iOS builds.
- An interactive Chrome window.

### 2026-12-16 — M0.1 remediation (Linux)

Scope: reference schema loads on MySQL 8.4, contract is valid OAS 3.0.3, `/me` callable before school selection, identity design recorded as PROPOSED ADR-011/012/013. No Flyway migration and no backend/frontend feature code.

| Command | Result |
|---|---|
| Throwaway `mysql:8.4` container (port 33999), load `database/reference/schema.sql` with no FK-check toggling | exit 0; information_schema: 46 tables, 119 foreign keys. Container removed. |
| Flyway upgrade test | N/A: no Flyway migrations exist and Flyway stays disabled. |
| `python3 scripts/contract.py check` on the pre-fix contract | exit 1; lint flagged `type: 'null'` (teachingAssignmentId) and numeric `exclusiveMinimum` (totalMarks). |
| `scripts/sync-openapi.sh`, `scripts/generate-api-client.sh` | exit 0 |
| `scripts/verify-contract-sync.sh` | exit 0; lint OK, copy matches, SDK hash matches, `No validation issues detected.` |
| `cd backend && ./mvnw -q test` | exit 0; `PlatformEndpointsTest` Tests run: 4, Failures: 0, Errors: 0 |
| `cd frontend && dart format --output=none --set-exit-if-changed lib test` | exit 0 (7 files, 0 changed) |
| `flutter analyze` | exit 0; `No issues found!` |
| `flutter test` | exit 0; `+2: All tests passed!` |

Generated SDK: `Membership` model exists; `getCurrentUser` has no `xSchoolId` parameter; `teachingAssignmentId` is nullable.

M0-05 (TIMESTAMP to DATETIME(6)/UTC conversion) remains: reviewed; conversion per milestone. Deferred: B3, B4 to M1-02/03; N1-N4 to the M1 V1 migration; N7 (bulk), N8 to feature slices; N9 to M3-02.

### Known issues carried into M1 (B1, B2, B5 closed in M0.1)
See `docs/architecture/m0-contract-schema-review.md` §1:
- B1: FIXED in M0.1 (the reference schema key was too long).
- B2: FIXED in M0.1 (`/me` required `X-School-Id`).
- B3: no permission model.
- B4: invites are impossible because the OIDC subject is `NOT NULL`.
- B5: FIXED in M0.1 (`type: 'null'` was used in an OAS 3.0.3 contract).

## 2026-12-16 — Claude Code agent/skill architecture refactor (configuration only)

No business code, schema, migration or OpenAPI contract was changed. The M0-specific agents were replaced by permanent specialists and reusable skills. See `docs/development/AGENT_WORKFLOW.md` for the old → new mapping. The retired files are archived verbatim in `docs/archive/claude-agents-m0/`. `/m0-remediate` is kept as a temporary, user-invoked workflow.

Validation:
- Frontmatter, name, tools and cross-reference check over `.claude/agents/*.md` and `.claude/skills/*/SKILL.md` (scratch script): exit 0. 8 agents, 8 skills.
- Fresh headless session `claude -p --model haiku "<list agents and skills>"`: discovered all 8 agents and the 7 model-invocable skills. `m0-remediate` has `disable-model-invocation: true` and runs only when the user types `/m0-remediate`.
- Backend, frontend and contract test suites: not run (no application code changed).

## Milestone Git checkpoints

Annotated `milestone-m<n>-complete` tags are created only through `/release-readiness`, after explicit approval. Existing tags are never moved without approval.

| Milestone | Tag | Commit | Approved |
|---|---|---|---|
| M0 | `milestone-m0-complete` (annotated, local, not pushed) | `9f11aefe717424902b1c3b21c3d3182c49fe8c0b` | Yes. Owner-approved on 2026-12-16 as READY WITH ACCEPTED RISKS (see below). |

2026-12-16: added the `/review-milestone` and `/remediate-review` skills (configuration only, no application changes). The definition check over all agents and skills exited 0 (8 agents, 10 skills).

## 2026-12-16 — M0 milestone review and remediation round 1

The review is in `docs/reviews/milestones/m0/2026-12-16/` (`REVIEW.md`, `REMEDIATION.md`) (round 1: FAIL, with 1 CRITICAL, 3 HIGH, 8 MEDIUM and 6 LOW findings). Remediation was done through `/remediate-review M0`, using subagents with the Team Lead relaying messages.

**Owner approvals:**
- R-001: commit on `main`, no push.
- R-003: fix forward, no history rewrite; the owner rotates the weak password.
- R-004: re-scope M0-05 to M1-07.
- R-010: deny-by-default for `/api/*` now; the management port is deferred (Q-OPS-1).

**Fixed:** R-001 to R-011 (R-010 partly, by approval), R-014, R-015, the backend part of R-016, and R-017. The Flutter part of R-016 was rejected on recheck.

**Open:**
- Needs owner decision: R-012 (Q-ID-1, Q-ID-2, Q-ID-6) and R-013 (Q-PLAN-1).
- Deferred: R-018 (to the feature slices and M1-01), plus the new LOW findings R-019 and R-020 (to M1-04).

**Main changes:**
- The committed generated SDK is now complete.
- The `compose.yaml` defaults are `school_app`.
- `contract.py check` verifies that every generated SDK file is present and git-tracked.
- CI analyzes the SDK package, and its actions are SHA-pinned.
- `/api/*` requires authentication in all profiles.
- DEBUG logging is limited to dev and test.
- The `%dev` JDBC port is back to 3306.
- `PlatformEndpointsTest` was strengthened.
- The backend placeholder tree is aligned with `backend-structure.md`.
- `AppConfig` fails fast without `API_BASE_URL`, except in debug web builds.

| Command | Exit | Result |
|---|---|---|
| `cd backend && ./mvnw -B -ntp test` | 0 | 6 tests, 0 failures (working tree and validator's clean clone) |
| `cd frontend && dart format --output=none --set-exit-if-changed lib test && flutter analyze && flutter test` | 0 | 0 changed; no issues; 7 passed |
| `cd frontend/packages/school_api_client && dart analyze --no-fatal-warnings` | 0 | clean clone |
| `scripts/verify-contract-sync.sh` | 0 | including the new SDK completeness check |
| `scripts/generate-api-client.sh` + diff + untracked check (clean clone) | 0 | byte-identical |
| `docker compose up -d --wait mysql redis` (committed defaults, no `.env`, isolated project) | 0 | healthy |
| `./mvnw quarkus:dev` (scratch) | — | `/q/health` 200 (DB UP), `/q/openapi` 200, `/q/swagger-ui/` 200, `/api/v1/me` 403 |

**Not run at remediation time:** strict 401 with OIDC; PowerShell scripts; Android/iOS builds; owner password rotation. Hosted CI and the Chrome launch were verified later, at the release gate below.

## 2026-12-16 — M0 release-readiness gate

**Verdict: READY WITH ACCEPTED RISKS.** The owner approved, and `milestone-m0-complete` was created on `9f11aefe717424902b1c3b21c3d3182c49fe8c0b` ("M0 fixes | add agent learning path"). The tag is local and not pushed. Agents ran as subagents, with the Team Lead relaying messages.

| Gate | Result | Evidence |
|---|---|---|
| Scope | PASS | M0-01…M0-07 ticked. M0-05 re-scoped to M1-07 (owner-approved). |
| Per-item evidence | PASS | Every item MET per the architecture-reviewer cross-stack review. Remediation findings FIXED-VERIFIED by independent-validator. |
| Clean-state build (fresh clone of `9f11aef`, build-diagnostics) | PASS | `./mvnw -B -ntp package`: exit 0, 6 tests. `dart format … lib test`, `flutter analyze` and `flutter test`: exit 0, 7 tests. SDK `dart analyze --no-fatal-warnings`: exit 0 (3 generator warnings). `flutter build web --dart-define=API_BASE_URL=https://staging.example.invalid/api/v1`: exit 0. Headless Chrome launch rendered the app shell with no console errors. `docker compose up -d --wait mysql redis` with committed defaults: exit 0, healthy. |
| Contract (api-contract-auditor, audit mode) | PASS | `contract.py check`: exit 0. `verify-contract-sync.sh`: exit 0. Regeneration gives no diff. Changes since the root commit break no consumer. |
| Database | N/A | No migrations in M0 (moved to M1-07). |
| Security (security-reviewer) | PASS | No OPEN CRITICAL or HIGH. |
| Cross-stack review (architecture-reviewer) | PASS | One claim about the backend folder layout was rejected: `git ls-files` shows 12 `api/rest/` and 8 `infrastructure/persistence/` packages. |
| Hygiene | PASS | No secrets or PII tracked. No `BUILD-DIAGNOSTICS.md` issue log. Q-PLAN-1 is non-blocking under its default. |
| Hosted CI | PASS | `gh run view 49853901251`: backend, frontend and contract all green on `9f11aef`. The first attempt failed on a transient Maven Central download and passed on rerun. |
| Latest milestone review | PASS | `docs/reviews/milestones/m0/2026-12-16/`: no CRITICAL or HIGH still open after `REMEDIATION.md`. |

**Accepted risks (owner, 2026-12-16):**
1. The weak dev password stays in pushed history (fix-forward). The owner rotates it wherever it was reused.
2. `/q/metrics` and `/q/health` are unauthenticated in prod until Q-OPS-1, which must be done before the first deployment.
3. The PowerShell scripts were never executed.
4. Android and iOS builds were never run.

**Carried to M1:**
- R-012 (Q-ID-1, Q-ID-2, Q-ID-6), needed before M1-07.
- R-018 and the N7 error responses, per slice.
- R-019 and R-020 (M1-04).
- Strict 401 with OIDC (M1-01).
- No token or invitation code in query strings, because the access log is on (M1-01).
- Optional: bind the Compose MySQL and Redis ports to `127.0.0.1`.
- Optional: cache the Maven wrapper distribution in CI.

## 2026-12-17 — M1-01 Keycloak OIDC provider and local auth strategy: COMPLETE

**Prerequisite gate:** M0 7/7 ticked, `milestone-m0-complete` present, no blockers. PASS.
**Mode:** Agent Teams and the project agent types were unavailable in this session (it started in the parent directory), so the Team Lead ran general-purpose subagents, each following its `.claude/agents/<role>.md`, and relayed messages.
**Design:** ADR-014 (new, ACCEPTED); ADR-004 marked ACCEPTED. Owner decisions recorded in `OPEN_QUESTIONS.md` on 2026-12-17 (identity provider, Q-ID-1..Q-ID-7, phone + SMS OTP sign-in for all roles, one phone per person, parent-phone access to a child's student view, own student login allowed in any class with guardian consent). New question Q-ID-8.

**Team Lead-approved exemptions:**
- **Frontend:** none in M1-01. The client side of FR-IDENT-01 (PKCE sign-in, secure token storage) is M1-06. The interface for it is documented in `LOCAL_SETUP.md`. The only frontend file change is the regenerated SDK hash.
- **Database:** none in M1-01. No tables are needed until M1-07.

**Changes (by owner):**
- api-contract-auditor: `bearerAuth` description in the contract (description only, `info.version` stays 1.0.1); derived files regenerated by scripts.
- quarkus-implementer: Compose `keycloak` service (26.8.1, 127.0.0.1 only; MySQL and Redis also moved to 127.0.0.1); `infra/keycloak/realm-school-platform.json`; `scripts/check-keycloak-realm.py` plus a CI step in the `contract` job; `.env.example` keys; `application.properties` (OIDC always on, audience required, WireMock in tests, dev CORS narrowed to `http://localhost:3000`, token-redaction console filter); `OidcStartupCheck` (https issuer and audience required outside dev/test); `TokenRedactingLogFilter`; tests `ApiDenyByDefaultTest` (strict 401), `OidcTokenValidationTest` (13), `OidcStartupCheckTest` (8), `TokenRedactingLogFilterTest` (8).
- Team Lead: ADR-004/ADR-014, `OPEN_QUESTIONS.md`, `LOCAL_SETUP.md`, `TOOL_VERSIONS.md`, `BUILD-DIAGNOSTICS.md`, this entry, plan tick.

**Validation evidence (commands rerun by independent-validator, cycle 2):**
| Check | Result |
|---|---|
| `cd backend && ./mvnw -B -ntp clean package` | exit 0, 35 tests, 0 failures |
| No token / malformed / wrong key / `alg=none` / expired / wrong `iss` / missing or wrong `aud` / ID token / `?access_token=` | 401 (tests; live against Compose Keycloak) |
| Real Authorization Code + PKCE S256 access token from Compose Keycloak | authenticated (404, no route until M1-05); `aud=school-platform-api`, no roles, email or username claims |
| Direct grant, implicit flow, missing/`plain` PKCE, wrong verifier, unknown redirect URI, registration | all refused |
| Prod / custom profile without issuer, without or blank audience, or with an http issuer | exit 1 (fail fast) |
| `/q/health`, `/q/openapi` | 200; static OpenAPI byte-identical to the contract |
| Tokens in logs | redacted; 0 matches for real token slices |
| `docker compose ps` | keycloak, mysql, redis healthy on 127.0.0.1 |
| `python3 scripts/check-keycloak-realm.py` | exit 0; mutated realms exit 1 |
| `scripts/verify-contract-sync.sh` | exit 0 |
| `cd frontend && dart format --output=none --set-exit-if-changed lib test && flutter analyze && flutter test` | exit 0, 7 tests |
| build-diagnostics checkpoint | PASS (`docs/reviews/BUILD-DIAGNOSTICS.md`) |
| independent-validator | cycle 1 FAIL (D1 HIGH: prod started without an audience, which disabled audience checks; D2, D3 LOW; D5); all fixed; cycle 2 PASS WITH NOTES |

**Not verified:** the CI workflow on GitHub (YAML read only); production startup against a real https IdP; the logout flow.

**Follow-ups (not blocking):**
- N1 (LOW): `check-keycloak-realm.py` treats a mapper with no `access.token.claim` key as excluded; Keycloak may default it to included. Fix in the next slice that touches the realm.
- N2 (LOW): if redaction itself throws, the record is logged unredacted (deliberate, documented).
- N3: deployment docs must forbid `SCHOOL_OIDC_ENFORCE_PRODUCTION_CHECKS=false`.
- `scripts/bootstrap-local.sh`/`.ps1` still start only MySQL and Redis; start Keycloak there too.
- Plan order: M1-02 needs the `users` table, so do M1-07 before M1-02. M1-07 must drop `uq_users_email` and the `INVITED` status (Q-ID-6, ADR-012).
- New plan item needed: phone + SMS OTP authenticator inside Keycloak, SMS provider (2Factor or MSG91 proposed) and India DLT registration.
- Self-hosted production Keycloak (TLS, database, backups, upgrades) needs its own plan item before deployment; rename the `com.acme.schoolplatform` redirect scheme before release.

## 2026-12-17 — M1-07 First Flyway migrations (identity and tenancy): COMPLETE

**Order:** done before M1-02..M1-06 (owner-approved; see Prerequisite overrides).
**Mode:** general-purpose subagents following `.claude/agents/<role>.md`, Team Lead relaying (Agent Teams unavailable).
**Design:** ADR-015 (new, ACCEPTED); ADR-011 and ADR-012 ACCEPTED (owner decisions Q-ID-1, Q-ID-2, Q-ID-6); ADR-013 M1 parts ACCEPTED with ADR-015 refinements. New question Q-ID-9 (first School Admin path, M2-03).

**Team Lead-approved exemptions:**
- **Contract:** none. No HTTP surface changes; `verify-contract-sync.sh` still passes.
- **Frontend:** none. Schema-only item with no user-visible behaviour.
- **JPA entities:** deferred to the consuming slices (M1-02 users, M1-03 memberships and roles) per ADR-015. Hibernate `validate` is configured in dev/test but is inert with zero entities; **M1-02 and M1-03 must show it passing**.

**Changes (by owner):**
- database-specialist: `db/migration/V1__m1_identity_tenancy.sql` (schools, users, platform_admins, school_memberships, membership_roles, audit_events); `db/migration/V2__m1_fix_audit_acting_for_check.sql` (fix-forward: V1's acting-for CHECK evaluated to NULL for an id without a type; V1 had already been applied to the local dev DB); `db/dev-seed/R__dev_seed.sql` (synthetic, dev only); header note in `database/reference/schema.sql`.
- quarkus-implementer: `application.properties` (Flyway in all profiles with `clean-disabled`, dev/test migrate at start, dev-only seed location, UTC JDBC session settings for every profile, Hibernate validate in dev/test); tests `FlywayMigrationTest` (4), `IdentitySchemaConstraintsTest` (24), `MeMembershipQueryTest` (3), `FlywayLocationsConfigTest` (11), `SqlFixtures`; `.env.example` (`DB_URL` quoted, `serverTimezone` removed).
- Team Lead: ADRs, `OPEN_QUESTIONS.md`, `LOCAL_SETUP.md`, `BUILD-DIAGNOSTICS.md`, this entry, plan tick.

**Validation evidence (independent-validator, rerun in a scratch copy and a throwaway MySQL 8.4.13):**
| Check | Result |
|---|---|
| `./mvnw -B -ntp clean package` | exit 0, 77 tests, 0 failures/errors/skips |
| Fresh install V1+V2, re-run, `validate` | applied; "No migration necessary"; valid; an edited V1 gives a checksum mismatch |
| Upgrade V1 (+dev seed) → V2 | applied; Compose dev DB history checksums match the files (V1 not rewritten) |
| Non-empty schema without history; `clean` | refused (CLI and prod jar, exit 1); clean disabled |
| ADR-015 rules attacked in the real DDL | duplicate identity, bad statuses/roles, `PLATFORM_SUPER_ADMIN`, cross-school role/assigner (INSERT and UPDATE), unknown platform admin, all acting-for violations rejected; case-differing subjects and NULL-school audit accepted |
| Collation and time | all tables `utf8mb4_0900_ai_ci`, ids/codes `ascii_bin`, timestamps `datetime(6)`; prod jar sets session `+00:00` on a `+05:30` server |
| Dev seed | subs and issuer match the Keycloak realm; synthetic; idempotent; not on the test or packaged prod Flyway path |
| `verify-contract-sync.sh`, realm lint, frontend format/analyze/test | all exit 0 (7 frontend tests) |
| build-diagnostics checkpoint | PASS (`docs/reviews/BUILD-DIAGNOSTICS.md`) |
| independent-validator | PASS WITH NOTES; D1 (dev default port inconsistent with `.env.example`/Compose) resolved by the owner's decision below; D3–D5 docs fixed |

**Owner decision (2026-12-17): local MySQL host port 3307 everywhere.** `.env.example` (`MYSQL_PORT`, `DB_URL`), the Compose default host port and the `%dev` JDBC default all use 3307 (container port stays 3306), so a host MySQL on 3306 never clashes. This replaces the M0-R-007 fix (back to 3306) while keeping its point: all defaults agree.

**Follow-ups (not blocking):**
- D2: `ascii_bin` is PAD SPACE: `'TEACHER '` passes the CHECKs and `'sub '` equals `'sub'`. M1-02 must reject whitespace in subjects and never trim; consider a NO PAD comparison in a later migration.
- D6: V2 has no data pre-check; a database holding a V1-accepted invalid acting-for row would fail V2 and need cleanup plus `flyway repair` (moot: the only V1 database, local dev, had 0 audit rows).
- D7: `R__dev_seed.sql` is bundled in the prod jar (not on its Flyway path); the upgrade and non-empty-schema refusal are verified by hand, not by automated tests (add an upgrade harness with V3).
- Before deployment: separate Flyway migration DB user with DDL; runtime user without DDL and INSERT/SELECT only on `audit_events`; decide how the first production `platform_admins` row is created.

## 2026-12-17 — M1-02 Global user mapping from (issuer, subject): COMPLETE

**Mode:** general-purpose subagents following `.claude/agents/<role>.md`, Team Lead relaying (Agent Teams unavailable). Specialists: architecture-reviewer and security-reviewer (design), quarkus-implementer, build-diagnostics, independent-validator.
**Design:** ADR-016 (new, ACCEPTED). Reviewer conflicts resolved by the Team Lead: account status is enforced now by an `/api` request filter (security H1) rather than waiting for M1-04; provisioning uses `INSERT ... ON DUPLICATE KEY UPDATE id = id` so no duplicate-key exception (which would log the subject) is raised (security H2).
**Not committed:** the owner asked for no commits; M1-07 and M1-02 changes are both in the working tree.

**Team Lead-approved exemptions:**
- **Contract:** none. No HTTP surface change (`GET /me` is M1-05); `verify-contract-sync.sh` passes.
- **Frontend:** none. Nothing user-visible; sign-in screens are M1-06.
- **Database:** no new migration; V1 already has `users`.
- **Audit:** no `audit_events` row on first provisioning (deferred: FR-AUD-01 does not list account creation and `users.created_at` records it).

**Changes (by owner):**
- quarkus-implementer: `identity/domain` (`User`, `UserStatus`, `OidcIdentity`, `InvalidOidcIdentityException`, `UserRepository`), `identity/application` (`ResolveCurrentUser`, `OidcPrincipalResolver`, `AccountInactiveException`), `identity/infrastructure/persistence` (`UserEntity`, `PanacheUserRepository`), `shared/auth` (`PrincipalResolver`, `CurrentPrincipal`, `ResolvedPrincipal`, `ActiveUserRequestFilter`), `shared/api` (`Problem`, `ApiProblemException`, `ApiProblemExceptionMapper`), `shared/time/ClockProducer`; `OidcStartupCheck` requires an https `quarkus.oidc.token.issuer` outside dev/test; `application.properties` (`quarkus.oidc.token.issuer=${OIDC_ISSUER}`, `%dev` default, `quarkus.oidc.token.subject-required=true`); tests `CurrentUserMappingTest` (14), `ResolveCurrentUserTest` (7), `OidcIdentityTest` (15), `ActiveUserRequestFilterTest` (1), `OidcStartupCheckTest` (+6), test support under `testsupport/`.
- Team Lead: ADR-016, `.env.example` and `LOCAL_SETUP.md` (`OIDC_ISSUER`), `OPEN_QUESTIONS.md` (Q-API-1), `BUILD-DIAGNOSTICS.md`, this entry, plan tick.

**Acceptance criteria and evidence (independent-validator reran everything in a scratch copy):**
| Criterion | Evidence | Result |
|---|---|---|
| FR-IDENT-01: valid token resolves the user by issuer+subject; invalid/expired → 401 | `CurrentUserMappingTest`; probe on GET/POST/HEAD | PASS |
| First login provisions one ACTIVE row (display_name NULL, last_login_at UTC); repeat reuses it | `firstLoginProvisionsOneActiveUserAndSecondLoginReusesIt` | PASS |
| Exact issuer/subject; whitespace, control, non-ASCII, >255, empty, numeric, missing subjects → same 401 as an invalid token, no trimming, no row, no PAD SPACE match | `OidcIdentityTest`, `CurrentUserMappingTest`, `trailingSpaceNeverResolvesToThePaddedEqualSubject` | PASS |
| LOCKED/DISABLED → 403 problem+json `ACCOUNT_INACTIVE` on every `/api` resource; unlock effective next request | tests + validator probe resource that never calls `CurrentPrincipal`; path tricks (`//api`, `/%61pi`, `;params`, `..`) all enforced | PASS |
| `last_login_at` throttled to 15 min, no version bump, status never overwritten | mutable-clock test | PASS |
| Concurrent first logins → one row, no 500 | 10-way suite test; validator 40-way run `{200=40}`, 1 row | PASS |
| No sub/token/Authorization in logs from our code; no contact data stored | log-capture test; build log review | PASS |
| Hibernate `validate` passes with `UserEntity`; no new migration | every `@QuarkusTest` boot; migration folder V1, V2 only | PASS |
| `shared` never imports `identity` | grep: no matches | PASS |
| Prod start fails without an https `OIDC_ISSUER` | prod jar exit 1 (missing), fails for http | PASS |
| No contract or Flutter change | `verify-contract-sync.sh` exit 0; format/analyze/test exit 0 (7 tests) | PASS |
| Existing tests not weakened | diff against HEAD: only constructor argument added | PASS |

**Commands (real exit codes):** `cd backend && ./mvnw -B -ntp clean package`: exit 0, 120 tests, 0 failures/errors/skips (build-diagnostics and independent-validator, separately). `scripts/verify-contract-sync.sh`: exit 0. `cd frontend && dart format --output=none --set-exit-if-changed lib test && flutter analyze && flutter test`: exit 0, 7 tests. Dev mode against Compose MySQL/Keycloak: started, `/q/health` UP, `/api/v1/me` 401 without a token. Prod jar without `OIDC_ISSUER`: exit 1 with the issuer message.
**Not run:** a request with a real Keycloak access token in dev (direct grants are disabled in the realm; covered by WireMock tokens in tests).

**Verdicts:** build-diagnostics PASS; independent-validator PASS WITH NOTES (no FAIL).

**Follow-ups (not blocking):**
- V-D1 (LOW): automatic OPTIONS responses skip `ActiveUserRequestFilter`; a LOCKED token gets 200 with an `Allow` list (no resource code runs). Decide in M1-04.
- V-D2 (LOW): a `users` row with a trailing space inserted directly by SQL would make the padded-equal subject fail with 500 (fails closed). Add a CHECK or BINARY comparison in a later migration.
- V-D3 (INFO): a second deadlock or a failed throttled `last_login_at` write fails the request with 500.
- V-D4 (INFO): add a committed regression test with a resource that never calls `CurrentPrincipal` (validator proved enforcement with a throwaway probe). Do in M1-04, which touches the filter.
- BD P3: deprecated-API note in `ResolveCurrentUserTest`; fixed test port 8081 collides when runs overlap (consider `%test.quarkus.http.test-port=0`).
- Security: Quarkus OIDC logs a non-string `sub` value at WARN (outside our code); consider redaction or a log level for `io.quarkus.oidc.runtime.OidcProvider`. Consider requiring `azp = school-platform-app` (security L3).
- Provisioning-rate alert on `identity.users.provisioned`; retention for users with no memberships under Q-PRIV-2 (security M5).
- Contract: OIDC 401s have no problem+json body although the contract declares one; `ACCOUNT_INACTIVE` not yet listed in the contract. Q-API-1 must be settled before M1-05.

## 2026-12-17 — M1-03 School membership, role and permission resolution: COMPLETE

**Mode:** general-purpose subagents following `.claude/agents/<role>.md`, Team Lead relaying (Agent Teams unavailable). Specialists: architecture-reviewer + database-specialist (design), security-reviewer (design), database-specialist (V3), quarkus-implementer, build-diagnostics, independent-validator.
**Design:** ADR-017 (new, ACCEPTED; supersedes ADR-015's role-list bullet). Owner decisions: Q-ROLE-1 (only the Platform Admin appoints a Principal; Platform Admin or Principal appoints a School Admin), Q-ROLE-2 (platform admins hold no school roles), Q-ROLE-3 (non-teaching staff: school profile and own notifications only). Stale Q-ONB-6 recommendation row marked superseded.
**Not committed:** owner's request.

**Team Lead-approved exemptions:** no contract change (no endpoint; `/me` is M1-05; `roles` is a free-form string array, so the new role needs no contract change); no frontend change (nothing user-visible until M1-05/M1-06); no audit writes (M1-03 changes nothing; action codes defined for M2-03).

**Changes (by owner):**
- database-specialist: `db/migration/V3__m1_non_teaching_staff_role.sql` (one atomic ALTER: role CHECK now `CAST(role_code AS BINARY) IN (...)` with `NON_TEACHING_STAFF`); role comment in `database/reference/schema.sql`.
- quarkus-implementer: `shared/auth` (`Permission`, `PlatformPermission`, `PermissionDeniedException` → 403 `PERMISSION_DENIED`, `SchoolAccess`, `SchoolAccessResolver`, `PlatformAccess`, `PlatformAccessResolver`); `identity/domain` (`RoleCode`, `MembershipStatus`, `RolePermissions` v1, `RoleAssignmentPolicy`, `ActiveMembershipRoles`, repository ports, `MembershipAuditActions`); `identity/application` (`ResolveSchoolAccess`, `ResolvePlatformAccess`, `Ids`); `identity/infrastructure/persistence` (membership, role and platform-admin entities and adapters); tests `RoleAssignmentPolicyTest` (43), `RolePermissionsTest` (17), `SchoolAccessResolverTest` (14), `SchoolAccessMappingTest` (8), `SchoolAccessTest` (4), `IdentitySchemaConstraintsTest` (24 → 36), `FlywayMigrationTest` (4 → 5); M1-02 P3 fixes: `%test.quarkus.http.test-port=0`, deprecated API removed from `ResolveCurrentUserTest`.
- Team Lead: ADR-017, `OPEN_QUESTIONS.md` (Q-ROLE-1..3), `BUILD-DIAGNOSTICS.md`, this entry, plan tick.

**Implementation is stricter than ADR-017 in three places (accepted by the Team Lead):** only the Platform Admin touches a target holding `PRINCIPAL`, and only the Platform Admin or a `PRINCIPAL` touches a target holding `SCHOOL_ADMIN`, for every action; `STUDENT` is never granted through `GRANT_NEW_STAFF`; the Platform Admin cannot grant or revoke `STUDENT`/`PARENT` (Q-ONB-1). Permissions needing an object check are flagged explicitly (`requiresObjectCheck()`), covering names that contain `ASSIGNED`, `LINKED` or `OWN`.

**Acceptance criteria and evidence (independent-validator, scratch copy + throwaway MySQL 8.4):**
| Criterion | Evidence | Result |
|---|---|---|
| Catalogue matches ADR-017, `VERSION = 1` pinned, no wildcard | `RolePermissionsTest` golden matrix | PASS |
| Teacher and non-teaching staff have no school-wide student/guardian read; platform permissions separate and touch no student data | code + tests | PASS |
| Union of roles for one ACTIVE membership in an ACTIVE school; empty for suspended/removed membership, suspended/closed school, other school, unknown or malformed id, no roles, platform admin; next-call status changes; bound parameters | `SchoolAccessResolverTest`, `SchoolAccessMappingTest` | PASS |
| Role-assignment policy (Q-ROLE-1, Q-ONB-6): no escalation, no self-change, no cross-school, last leader kept, no roles to platform admins | `RoleAssignmentPolicyTest` (43) + validator's own 8 escalation tests, all denied | PASS (notes N1, N2) |
| V3 fresh install, upgrade from V1+V2+seed, byte-exact CHECK, V1/V2 unchanged | Flyway runs exit 0; manual inserts rejected with 3819; sha256 unchanged; local dev DB migrated to V3 and validates | PASS |
| Hibernate `validate` with new entities; `shared` never imports `identity`; no endpoint; no contract/frontend change | Quarkus test boot; grep; git status | PASS |
| Existing tests not weakened | diff against pre-M1-02 snapshot | PASS |

**Commands (real exit codes):** `cd backend && ./mvnw -B -ntp clean package`: exit 0, 219 tests, 0 failures/errors/skips (build-diagnostics and validator separately). `scripts/verify-contract-sync.sh`: exit 0. Frontend format/analyze/test: exit 0 (7 tests). Dev mode: Flyway applied V3 to the local dev DB ("Successfully applied 1 migration ... now at version v3"), `/q/health` UP, `/api/v1/me` 401.

**Verdicts:** build-diagnostics PASS; independent-validator PASS WITH NOTES (no FAIL).

**Follow-ups:**
- **N1 (MEDIUM, mandatory in M2-03):** the policy treats a membership with no roles as "new", so a teacher's `GRANT_NEW_STAFF` would be allowed on an ACTIVE membership whose roles a Principal revoked, or on a REMOVED one. M2-03 must call `GRANT_NEW_STAFF` only inside the transaction that creates the membership, and the policy should also require the target to be newly created (add a flag) before M2-03 ships.
- **N2 (LOW, decide in M2-03):** the Platform Admin may suspend or remove a `STUDENT`/`PARENT` membership but may not revoke those roles. Team Lead default for M2-03: deny both, consistent with Q-ONB-1.
- N3 (INFO): `PRINCIPAL` has `STUDENT_MANAGE`, `GUARDIAN_MANAGE` and `SCHOOL_PROFILE_MANAGE` (PRD table says view/approve); consistent with Q-ONB-6, Q-ROLE-1 and Q-ONB-2. The golden test is the per-permission spec.
- N4 (INFO): ADR-017 says names "ending" in the object-check suffixes; code uses "contains" (stricter, correct).
- M1-04: pass the raw `X-School-Id` to `SchoolAccessResolver.resolve`; same 403 whether the school is unknown or the caller is not a member; filter priority above `ActiveUserRequestFilter.PRIORITY`; add the V-D4 regression test from M1-02.
- M2-03: load roles, status and the ACTIVE leader count under a school-row lock, call `RoleAssignmentPolicy.decide`, write `MembershipAuditActions` events (including denied attempts); clear role rows when a membership is REMOVED.
- P3: remaining test-source deprecated API (`PlatformEndpointsTest`, `TokenRedactingLogFilterTest`, `FlywayLocationsConfigTest`); `platform_admins` has no revoke/audit path yet (security M6).

## 2026-12-17 — ADR-018 BIGINT ids (owner request): DONE

**Mode:** Team Lead alone (no subagents); not independently validated yet. **Not committed.**
**Decision:** every primary key is `BIGINT AUTO_INCREMENT`, every foreign key `BIGINT`, Java `Long`, API `int64` with maximum 2^53 - 1 (ADR-018). The owner chose to expose these ids directly in the API.

**Changes:**
- SQL: `V1__m1_identity_tenancy.sql` edited in place (never committed or deployed; ADR-018); `db/dev-seed/R__dev_seed.sql` ids 1..7; `database/reference/schema.sql` (46 tables, no `CHAR(36)` left). V2 and V3 unchanged (no id columns).
- Backend: entities `Long` + `IDENTITY`; domain/auth records `Long`; `Ids.canonicalId` (strict decimal, 1..2^53 - 1) replaces `canonicalUuid`; provisioning is `INSERT ... SELECT ... WHERE NOT EXISTS ... ON DUPLICATE KEY UPDATE` and the provisioned counter uses its row count.
- Tests: fixed UUIDs replaced by numbers; resolver and user fixtures use generated keys; the id-collision test replaced by an increasing-id test; the id parser test rewritten (signs, leading zeros, whitespace, 2^53 overflow, non-ASCII digits).
- Contract: schema `Uuid` replaced by `Id` (113 references, including `X-School-Id`); synced; Dart SDK regenerated (ids are `int`).
- Docs: ADR-018, PRD §19 and the school-context row, `.claude/rules/backend.md`, `.claude/agents/database-specialist.md`, `backend-structure.md`.

**Commands (real exit codes):**
- `cd backend && mvn -q test`: exit 0, 219 tests, 0 failures/errors/skips (MySQL 8.4 Dev Services).
- `scripts/sync-openapi.sh`: exit 0. `scripts/generate-api-client.sh` (with `~/flutter/bin` on PATH): exit 0.
- `scripts/verify-contract-sync.sh`: exit 0 (hash matches; OpenAPI validation: no issues).
- `cd frontend && dart format --output=none --set-exit-if-changed lib test`: exit 0; `flutter analyze`: no issues; `flutter test`: 7 passed.
- Throwaway MySQL 8.4: reference schema loads (46 tables, 0 `char(36)` columns); V1+V2+V3+dev seed load (6 users, 8 role rows).

**Pending:**
- Done (owner-approved, 2026-12-17): the local dev schema `school_platform` was dropped and recreated (synthetic seed data only). `mvn quarkus:dev` then applied V1, V2, V3 and the dev seed (Flyway: 4 migrations, success); `users.id` is `bigint` and the seed users have ids 1 to 6.
- Independent validation and a security review of the id change (IDOR tests become mandatory in every slice with id path parameters).

## 2026-12-17 — M1-04 Tenant context (X-School-Id) for all protected endpoints: COMPLETE

**Mode:** general-purpose subagents following `.claude/agents/<role>.md`, Team Lead relaying (Agent Teams unavailable). Specialists: architecture-reviewer + security-reviewer (design, parallel), api-contract-auditor (contract), quarkus-implementer (backend, 2 fix rounds), build-diagnostics, independent-validator (3 runs).
**Design:** ADR-019 (new, ACCEPTED). Reviewer conflicts resolved by the Team Lead: opt-out is method-level only (security); no `@PlatformScoped` yet (architecture); the denial counter has no tags (security); `Cache-Control: no-store`, a reactive-method architecture test and a user-match assertion adopted (security).
**Not committed:** owner's request.

**Team Lead-approved exemptions:** no database change (M1-04 only reads the V1 tables); no hand-written Flutter change (the school switcher and the Dio `X-School-Id` interceptor are M1-06). The generated Dart SDK was regenerated through the script (comment-only changes).

**Changes (by owner):**
- quarkus-implementer: `shared/auth` `WithoutSchoolContext` (method-level), `SchoolContextRequestFilter` (priority `ActiveUserRequestFilter.PRIORITY + 100`, fail closed), `CurrentSchool`, `SchoolContextRequiredException` (400), `SchoolAccessDeniedException` (403), `MethodNotAllowedException` + `ApiOptionsRejectFilter` (405 for OPTIONS on /api, closes V-D1), `ApiNoStoreResponseFilter` plus `quarkus.http.filter.api-no-store` (`/api([;/].*)?`) in `application.properties`. Tests: `SchoolContextRequestFilterTest`, `SchoolContextWrongUserTest`, `ApiOptionsRejectFilterTest`, `ApiCorsPreflightTest`, `ApiNoStoreTest`, `CurrentSchoolTest`, `architecture/SchoolContextExemptionsTest` (golden opt-out allowlist, no sub-resource locators, no reactive/@NonBlocking/@RunOnVirtualThread /api methods, root-path guard), `ApiDenyByDefaultTest` extended (M0-R-019), test resources in `testsupport` (V-D4 `NoPrincipalTestResource`). `PrincipalTestResource` GET gained `@WithoutSchoolContext` (user-level, like /me).
- api-contract-auditor: contract v1.0.2: `SchoolContext` rules, `BadRequest`/`Forbidden` and `Problem.code` describe the codes (open set, no enum), 400 and 403 added to 61 school-scoped operations, `/me` ignores `X-School-Id`; synced; Dart SDK regenerated (no API surface change).
- Team Lead: ADR-019, this entry, plan tick, `OPEN_QUESTIONS.md` (Q-SEC-1).

**Acceptance criteria and evidence:**
| Criterion | Evidence | Result |
|---|---|---|
| FR-IDENT-02: no ACTIVE membership in the requested school gives 403 | `SchoolContextRequestFilterTest` + validator probes: unknown, other, SUSPENDED/CLOSED school, SUSPENDED/REMOVED membership, no or unknown roles, platform admin, malformed and 5000-digit ids all give one byte-identical 403 | PASS |
| Deny by default; only reviewed method-level opt-outs | golden allowlist (empty in production); interface-declared opt-out ignored (validator probe) | PASS |
| Header handling | missing/empty/repeated (also case-variant duplicates) give 400; `a,b` gives 403; surrounding spaces stripped by Vert.x (documented) | PASS |
| Order and fail-closed | anonymous 401, LOCKED 403 `ACCOUNT_INACTIVE` before the tenant check; body not read before denial (20 MB invalid JSON gives 403); HEAD and sub-resource paths checked; 400 parallel mixed calls correct | PASS |
| No ids in bodies, logs or metrics | fixed detail, DEBUG log without ids, counter without tags | PASS |
| V-D1, V-D4, M0-R-019 | OPTIONS 405 without `Allow` (LOCKED included), CORS preflight still 200; untouched-resource test; `/api`, deep path and POST give 401 | PASS |
| `Cache-Control: no-store` on every /api response | exactly one header on 200/400/401/403/404/405/500 including `/api;x=1/...`; none outside /api | PASS (note I1) |
| Contract matches behaviour | `verify-contract-sync.sh`; validator scan of 61 operations | PASS |

**Commands (real exit codes):** `cd backend && ./mvnw -B -ntp clean package`: exit 0, 260 tests, 0 failures/errors/skips (Team Lead final run; also build-diagnostics at 254 and validator at 259/260). `scripts/verify-contract-sync.sh`: exit 0. Frontend `dart format --output=none --set-exit-if-changed lib test`, `flutter analyze`, `flutter test`: exit 0, 7 tests (build-diagnostics). Dev mode against Compose MySQL/Keycloak: Flyway up to date, Hibernate validate clean, started; CORS preflight 200.

**Verdicts:** build-diagnostics PASS; independent-validator round 1 PASS WITH NOTES (D1, D2 LOW fixed; D3, D4 INFO fixed), round 2 FAIL (N1 LOW: matrix path escaped no-store; fixed), round 3 PASS WITH NOTES.

**Follow-ups:**
- I1 (INFO): an encoded semicolon (`/api%3Bx=1/...`) gives 401/404 without `Cache-Control` (no handler runs, no data). Optional: case-insensitive pattern covering `%3B`.
- Q-SEC-1: per-user rate limit on `SCHOOL_ACCESS_DENIED` (ids are sequential, ADR-018) in M1-05 or infrastructure.
- M1-05: `/me` gets `@WithoutSchoolContext` and joins the golden allowlist; it must reveal nothing about schools the caller is not in.
- `/devices` has no `SchoolContext` in the contract; decide opt-out or contract change in its slice. M0-R-020 stays conditional on Q-OPS-1.
- The D4 guard does not see a root path set through environment variables or profile files.
- P3 (build-diagnostics): deprecation notes in `TokenRedactingLogFilter` and `PlatformEndpointsTest`.

## 2026-12-17 — M1-05 GET /me, memberships and school switching: COMPLETE

**Mode:** general-purpose subagents following `.claude/agents/<role>.md`, Team Lead relaying (the project agents were not loaded as agent types in this session; Agent Teams unavailable). Specialists: build-diagnostics, api-contract-auditor, quarkus-implementer (4 fix rounds), flutter-implementer, security-reviewer, independent-validator (2 rounds). Design, contract, backend and the first Flutter code were written in an earlier session (ADR-020) and validated here.
**Design:** ADR-020 (ACCEPTED). Owner decisions: Q-API-1 (CurrentUser without email/phone, nullable fullName); Q-SEC-1 DEFERRED to M5-03 or infrastructure (2026-12-17). Team Lead decision: every 401 under /api carries a problem+json body with code `UNAUTHENTICATED` (BD-001; additive change to an open code set).
**Committed:** on the owner's request (2026-12-17), branch `feature/m1-identity`.

**Team Lead-approved exemptions:** no database change (the `/me` read uses the V1 tables through native queries, no new entities). No screens: the sign-in, school switcher and role-aware shell are M1-06; M1-05 delivers the Flutter data layer (`CurrentUserRepository`, `ActiveSchoolController`, `ApiProblem`).

**Changes (by owner):**
- api-contract-auditor: contract 1.0.2 → 1.1.0 (pre-pilot rule, ADR-020): `CurrentUser` = `{userId, fullName (nullable), platformAdmin, memberships}`; `/me` 403 only `ACCOUNT_INACTIVE`; `ACCOUNT_INACTIVE` and `UNAUTHENTICATED` in `Problem.code`; `Unauthorized` documents the fixed body and declares `WWW-Authenticate`. Synced; Dart SDK regenerated.
- quarkus-implementer: `identity/api` `CurrentUserResource` (`@WithoutSchoolContext`, golden allowlist), `CurrentUserResponse`; `identity/application` `GetCurrentUser`, `SchoolAccessRule` (shared with `ResolveSchoolAccess`); `identity/domain` `CurrentUserReadRepository`, `MembershipSummary`; `PanacheCurrentUserReadRepository`. BD-001: `shared/auth` `UnauthenticatedProblem`, `ApiUnauthenticatedChallenge` (decorator on `HttpAuthenticationMechanism.sendChallenge`), `ApiUnauthenticatedResponseFilter`. `ActiveUserRequestFilter.isApiPath` is the single /api predicate `(?s)/api([;/].*)?` (S-01, V-02); `quarkus.http.filter.api-no-store.matches` aligned. Tests: `CurrentUserResourceTest`, `GetCurrentUserTest`, `MeMembershipQueryTest`, `UnauthenticatedResponses` helper applied in `ApiDenyByDefaultTest`, `OidcTokenValidationTest`, `CurrentUserMappingTest`; `ActiveUserRequestFilterTest`, `SchoolContextExemptionsTest`.
- flutter-implementer: `core/tenancy/current_user_repository.dart`, `core/tenancy/active_school_controller.dart` (no auto-select from stale `/me`, V-01; refetch flag re-armed by fresh `/me`, S-04), `core/errors/api_problem.dart`, `core/network/api_client_provider.dart` (no `X-School-Id` interceptor). Tests in `test/core/tenancy/` and `test/support/`.
- Team Lead: this entry, plan tick, `OPEN_QUESTIONS.md` (Q-SEC-1 deferred), `docs/reviews/BUILD-DIAGNOSTICS.md` (BD-001).

**Acceptance criteria and evidence:**
| Criterion | Evidence | Result |
|---|---|---|
| `CurrentUser` shape per Q-API-1 / ADR-020 | contract + `CurrentUserResponse`; tests assert no email/phone, nullable `fullName` from `users.display_name` | PASS |
| `/me` ignores `X-School-Id`, query and body; only 403 is `ACCOUNT_INACTIVE` | `schoolIdHeaderIgnored`, `queryAndBodyIgnored`, locked/disabled tests | PASS |
| Lists a membership only when the X-School-Id check would grant access | shared `SchoolAccessRule`; tests for SUSPENDED/REMOVED memberships, SUSPENDED/CLOSED schools, no/unknown roles, other users; `listedMembershipsMatchSchoolAccessResolver` | PASS |
| Platform admins: `platformAdmin=true`, no memberships | `platformAdminFlagTrueAndNoMembershipsEvenWithStrayMembership` | PASS |
| `/me` opt-out cannot reach school data | golden allowlist = `CurrentUserResource#getCurrentUser`; anonymous check before opt-out | PASS |
| Client selection (ADR-020) | `ActiveSchoolController` tests (14), validator V-01 probe `DURING_REFETCH=null` | PASS |
| One `X-School-Id` source on the client | no interceptor; `getCurrentUser()` has no header param (`sendsNoSchoolHeader`) | PASS |
| Every 401 under /api: same problem+json, `UNAUTHENTICATED`, `WWW-Authenticate: Bearer`, `no-store`; `/q/*` unchanged | 13 OIDC rejection causes + path variants over raw sockets; validator runtime probe against Compose (no token, junk token, POST) | PASS |
| Contract-first sync; SDK not hand-edited | `verify-contract-sync.sh`; validator regenerated the SDK in a scratch copy: identical | PASS |
| Authenticated 200 `/me` at runtime against Keycloak | realm has direct grants disabled; covered by QuarkusTest with WireMock tokens | NOT VERIFIED (runtime) |

**Commands (real exit codes, Team Lead final run):** `scripts/verify-contract-sync.sh`: exit 0. `cd backend && ./mvnw -B -ntp clean test`: exit 0, 286 tests, 0 failures/errors/skips. `cd frontend && dart format --output=none --set-exit-if-changed lib test`, `flutter analyze`, `flutter test`: exit 0, 26 tests (Flutter needs `PATH=/home/waralgorithm/flutter/bin:$PATH` in non-interactive shells). Validator: dev mode against Compose MySQL/Keycloak/Redis, Flyway up to date, 401 probes as above.

**Verdicts:** build-diagnostics PASS (BD-001 P3, fixed). security-reviewer PASS WITH NOTES (S-01, S-02 LOW fixed; S-03 LOW to M1-06; S-04, S-05 INFO fixed; S-06, S-07 INFO open). independent-validator round 1 PASS WITH NOTES (V-01 LOW fixed), round 2 PASS WITH NOTES (V-02 LOW fixed; Team Lead verified with the final run above).

**Follow-ups:**
- M1-06 (S-03): reset the school selection and invalidate `currentUserProvider` on sign-out and on a token-subject change, with a test.
- M1-06: screens must not auto-retry a school-scoped request because the selection changed after `SCHOOL_ACCESS_DENIED` (residual denial → refetch → auto-select loop if `/me` and the tenant filter ever disagree); optionally cap consecutive denial refetches per school.
- INFO-01: the membership/school status and platform-admin SQL clauses are copied in `PanacheCurrentUserReadRepository` and `PanacheSchoolMembershipRepository` (guarded by the consistency test); consider a shared fragment.
- INFO-02: recheck explicit `xSchoolId` passing when the first school-scoped Flutter repository lands.
- S-06 (INFO): a future non-bearer auth mechanism (code flow) could produce a 401 without the problem body; revisit then.
- S-07 (INFO): document `Cache-Control: no-store` on the `Unauthorized` response in the contract.
- Q-SEC-1 rate limit: deferred to M5-03 or infrastructure (owner).

## 2026-12-17 — M1-06 Flutter sign-in, school switcher, role-aware shell, session expiry and logout: COMPLETE (known defect V6-06 fixed by M1-06a on 2026-12-18)

**Mode:** general-purpose subagents following `.claude/agents/<role>.md`, Team Lead relaying (project agent types not loaded in this session; Agent Teams unavailable). Specialists: flutter-implementer (build + 3 fix rounds), build-diagnostics, security-reviewer, independent-validator (3 rounds, the maximum).
**Design:** ADR-021 (OIDC client, token storage, AuthInterceptor), ADR-022 (routing and guards), ADR-023 (owner decision Q-SEC-2: phones request `offline_access`, up to 30 days; web keeps short sessions), ADR-024 (refinements after review). Library pin: `oidc` 5.0.2 (`pubspec.lock`; `oidc_core` 4.0.0, `oidc_web_core` 1.2.2).
**Owner decision on closure (2026-12-17):** after the third and final validation cycle failed on V6-06, the owner chose "commit now, fix later". M1-06 is committed with V6-06 open as follow-up item M1-06a.

**Team Lead-approved exemptions:** no contract, backend or database change (M1-06 consumes `GET /me` from M1-05 through the generated SDK). Changes outside `frontend/`: `infra/keycloak/realm-school-platform.json` (ADR-023 offline sessions, explicit realm default scopes) and `scripts/check-keycloak-realm.py` (enforces them).

**Changes (by owner):**
- flutter-implementer: `lib/app/` (routes, route guards, role navigation, pending location, router); `lib/core/auth/` (config, state, controller, providers, `OidcClient` port, `oidc` library adapter, token store, web callback); `core/storage`, `core/platform`, `core/network/auth_interceptor.dart`, `core/network/school_access_denied_interceptor.dart`, `core/tenancy/active_role_controller.dart`, `core/tenancy/school_preference_store.dart`, `core/errors/error_messages.dart`, `core/l10n/strings.dart`; features sign_in, school_switcher, shell, dashboard, platform_admin; welcome feature removed. Android: manifest (no backup, data extraction rules), gradle, `MainActivity` → `FlutterFragmentActivity`. `web/index.html` no-referrer meta. Realm and checker as above. Tests in `test/app`, `test/core/auth`, `test/core/network`, `test/security`, `test/support`.
- Team Lead: ADR-021..024, `OPEN_QUESTIONS.md` (Q-SEC-2 decided; Q-SEC-3/4/5, Q-OPS-2 open), `LOCAL_SETUP.md`, `flutter-structure.md`, `BUILD-DIAGNOSTICS.md` (BD-002), PRD §22.2.1 (environment files, owner request), this entry, plan tick.

**Acceptance criteria and evidence:**
| Criterion | Evidence | Result |
|---|---|---|
| FR-IDENT-01: OIDC Code + PKCE, no password storage, system browser only | adapter config; `security/no_secret_logging_test.dart`; validator scripted flow against Compose Keycloak (PKCE S256 required, password/implicit grants refused, code replay `invalid_grant`) | PASS |
| FR-IDENT-03: role-aware UI; school switch refreshes `/me` and dashboard | `app_flow_test.dart`, `active_school_controller_test.dart` | PASS |
| ADR-021 token storage (secure storage on phones, memory on web) | `token_store.dart`; compiled web JS has 0 `localStorage` / `offline_access` references | PASS |
| ADR-021 AuthInterceptor and 401/refresh rules | `auth_interceptor_test.dart` (single shared refresh, one retry, stale-generation reject) | PASS |
| ADR-021 sign-out and `SessionKey` reset (M1-05 S-03) | `auth_controller_test.dart`; race probes P1–P4 | PASS |
| ADR-022 redirect order, route groups, pending-location sanitising, error UI by code | `route_guards_test.dart`, `app_flow_test.dart` | PASS |
| `SCHOOL_ACCESS_DENIED` handling, no auto-retry loop (M1-05 follow-up) | `app_flow_test.dart`, `denialThenFreshMeReArmsTheRefetchWithoutSelect`, `aLinkNeverLiftsADenial` | PASS |
| ADR-023 phone/web sessions and realm | realm checker + self-test (13 negative cases); live Keycloak: web refresh 1800 s, phone offline 2592000 s, no client gets `offline_access` by default | PASS |
| ADR-024: no tokens survive a refresh that lands after any session change | V6-04 fixed (sign-out case); V6-06 fixed by M1-06a (2026-12-18, validator PASS WITH NOTES) | PASS |
| Browser end-to-end sign-in (web) | no browser in this environment | NOT VERIFIED |
| Android / iOS build and sign-in | no Android SDK; no macOS (BD-002) | NOT VERIFIED |

**Commands (real exit codes, Team Lead final run, 2026-12-17):** `scripts/verify-contract-sync.sh`: exit 0. `python3 -I scripts/check-keycloak-realm.py`: exit 0; `--self-test`: exit 0. `cd frontend && dart format --output=none --set-exit-if-changed lib test`: exit 0; `flutter analyze`: exit 0; `flutter test`: exit 0, 157 tests. Validator round 3: release web build with the five https defines exit 0. Backend `mvnw test` not rerun: no backend, contract or database file changed (last run 286 tests, exit 0, M1-05).

**Verdicts:** build-diagnostics PASS (BD-002 P3 BLOCKED: Android/iOS not built). security-reviewer PASS WITH NOTES (S6-01 MEDIUM and S6-02..S6-06, S6-08 fixed; S6-07 INFO noted). independent-validator round 1 PASS WITH NOTES (V6-01..V6-03 fixed), round 2 PASS WITH NOTES (V6-04, V6-05 fixed), round 3 FAIL (V6-06 MEDIUM, owner accepted as follow-up; V6-07 LOW open).

**Follow-ups:**
- **M1-06a (V6-06, MEDIUM, owner-accepted known defect):** if a token refresh hangs for more than 20 s across a sign-out and a full interactive sign-in by another user on the same device, the late response makes the library store the previous user's session; the new session then sends the previous user's access token until its next refresh, and the late refresh token is not revoked. Fix: `signIn()` must not start while a library refresh is still running after `waitForPendingRefresh()` times out (show the failure banner), and `_onSessionStored` must also act while signed in, discarding and revoking any stored session that is not the current one. Make the test fake's `waitForPendingRefresh` time-limited like the real client. ADR-024's second bullet is not met for this case until then.
  - **Implemented 2026-12-18, independent validation pending:** `waitForPendingRefresh()` now returns whether the client is idle, and `signIn()` shows the failure banner instead of signing in while a refresh is still running. `OidcLibraryClient` keeps a session counter, raised by `clearLocal` and `signIn`, and reports a refresh that finishes under an older counter on `staleSessionStored`. `AuthController` discards and revokes such a session in every state. The test fake now has a time-limited wait like the real client. Checks run: `cd frontend && dart format --output=none --set-exit-if-changed lib test` (0 changed), `flutter analyze` (no issues), `flutter test` (159 passed).
- V6-07 (LOW): DONE 2026-12-18. Test "sign-in waits until a late session is fully discarded before the new interactive sign-in starts (V6-07)".
- BD-002: build and sign in on Android (SDK host or CI) and iOS (macOS).
- Browser end-to-end sign-in on web (manual steps in `LOCAL_SETUP.md`).
- S6-07 (INFO): web/phone `offline_access` split is client-enforced; a separate web client would enforce it server-side (new ADR if wanted).
- Owner questions open: Q-SEC-3 (rotation), Q-SEC-4 (app lock), Q-SEC-5 (production redirect scheme), Q-OPS-2 (web hosting headers).
- DONE (2026-12-17, Team Lead, config only, no code): environment files per PRD §22.2.1: `frontend/config/{local.web,local.mobile,prod.web.example,prod.mobile.example}.json` + README, `.env.prod.example`, `.gitignore` (real prod files ignored). Check: `flutter build web --release --dart-define-from-file=config/prod.web.example.json`: exit 0; `flutter run -d chrome` with `config/local.web.json` used for the owner's manual test.

## 2026-12-18 — M1-08 Phone number + SMS OTP sign-in inside Keycloak: COMPLETE

**Design:** ADR-025 (ACCEPTED 2026-12-18 after architecture review APPROVE WITH CHANGES and security design review PASS WITH CHANGES; owner decisions Q-OTP-1, Q-OTP-3, Q-OTP-4, Q-OTP-5). Q-OTP-2 (production SMS provider, MSG91) stays open until deployment; no real SMS is sent.

**Team Lead-approved exemptions:** no contract, backend, database or Flutter change. The app stays standard OIDC (Code + PKCE); identity stays `(iss, sub)` (ADR-011, ADR-014). Only the Keycloak page the app opens changes.

**Changes:**
- `keycloak-extensions/sms-otp/` (new Maven module, Java 21, Keycloak 26.8.1 `provided`): `phone-otp` authenticator and factory, `sms-sender` SPI with the dev-only `log` provider, phone normaliser, HMAC OTP hashing, limits and counters (`OtpLimiter`, `SlotCounter`), account find/create (`PhoneAccounts`), FreeMarker pages and messages; Dockerfile (Maven stage, then Keycloak with the JAR and `kc.sh build`).
- `infra/keycloak/realm-school-platform.json`: browser flow `phone-otp-browser` with the limits config, login with email / reset password / remember-me off, declarative user profile with admin-only `phone_number`, VERIFY_PROFILE and UPDATE_PROFILE disabled, dev users with `+919999900001..06` and no credentials.
- `compose.yaml` builds the Keycloak image; `.env.example`: `KC_DEV_USER_PASSWORD` replaced by `KC_OTP_HMAC_KEY`.
- `scripts/check-keycloak-realm.py`: ADR-025 rules (browser flow, no password forms, no client flow overrides, no credentials, realm flags, user profile, required actions, unique valid dev numbers, no `phone` scope); 18 new self-test cases (31 in total).
- `.github/workflows/ci.yml`: new `keycloak-extension` job (module `verify` incl. the integration test, and the Compose image build); the realm self-test now runs in the `contract` job.
- Docs: ADR-025, `OPEN_QUESTIONS.md` (Q-OTP-1..5), `LOCAL_SETUP.md` (phone sign-in in dev), this entry.

**Acceptance criteria and evidence:**
| Criterion | Evidence | Result |
|---|---|---|
| Phone + OTP is the only sign-in; no password/username/email form | `PhoneOtpFlowIT.devUserSignsInWithPhoneAndOtpAndGetsTokens` (no password or username field); realm checker | PASS |
| Dev user signs in and gets tokens with the fixed `sub` (Code + PKCE) | same test: token exchange, `sub` `...0003` | PASS |
| Same page for known and unknown numbers (Q-ONB-7a) | `unknownNumberGetsTheSamePagesAndABareAccount` (pages equal after removing per-session ids) | PASS |
| Unknown number gets a bare account after the OTP, no profile form (Q-OTP-3) | same test: redirect with code straight after the OTP; `u-` username, only `phone_number`, no email, no credentials, one account per number | PASS |
| Invalid number refused without sending | `invalidNumberIsRejectedWithoutSending`; `PhoneNumbersTest` (28) | PASS |
| 3 wrong codes delete the OTP; single use | `threeWrongCodesDeleteTheOtp`; `OtpLimiterTest` | PASS |
| Limits (Q-OTP-1): 30 s resend, per phone/IP/realm, generic text | `resendWithinThirtySecondsIsRefusedWithTheGenericText` (no second SMS); `OtpLimiterTest` (13), `SlotCounterTest` (24, incl. concurrency) | PASS |
| Disabled accounts and duplicate numbers fail closed | `disabledAccountCannotSignIn`, `twoAccountsWithOneNumberFailClosed` | PASS |
| OTP stored only as HMAC; key required | `OtpHasherTest` (6); start-up refuses without the key / sender | PASS |
| Compose Keycloak builds and loads the extension | `docker compose build keycloak` + `up --wait`: healthy; login page shows the phone form, no password field; log shows the dev sender warning | PASS |
| Browser end-to-end sign-in from the Flutter app | owner manual check 2026-12-18 (dev.school.admin, phone OTP, /me 200) | PASS |

**Commands (real exit codes, Team Lead, 2026-12-18):** `backend/mvnw -B -ntp -f keycloak-extensions/sms-otp/pom.xml verify`: exit 0 (74 unit tests, 7 integration tests against Keycloak 26.8.1 in Testcontainers). `python3 scripts/check-keycloak-realm.py`: exit 0; `--self-test`: exit 0 (31 negative cases). `docker compose build keycloak && docker compose up -d --force-recreate --wait keycloak`: exit 0, healthy. Backend, frontend and contract checks not rerun: no file under `backend/`, `frontend/` or `contracts/` changed.

**Independent validation (2026-12-18, read-only validator; it reran every check itself):**
- Results: frontend format, analyze and test exit 0. `./mvnw -q test` exit 0. Keycloak module `verify` exit 0 (74 unit and 7 integration tests). Docker image build exit 0. `verify-contract-sync.sh` exit 0. Realm checker and its self-test exit 0.
- **M1-08: PASS WITH NOTES.** Browser sign-in NOT VERIFIED. DLT provider deferred by ADR-025 (Q-OTP-2).
- **M1-06a: PASS WITH NOTES.** No cross-user race left.

Findings:
- **V8-01 MEDIUM, FIXED.** `LogSmsSenderFactory` refused to start whenever `KC_SPI_SMS_SENDER__LOG__ENABLED` was not `true`, even when another provider was selected. Keycloak loads every provider factory, so a production start with a real provider would have aborted. Now it refuses only when `log` is the selected provider; otherwise it stays inactive and `create()` throws. Test: `LogSmsSenderFactoryTest` (5 cases: other provider, no provider, selected in production, selected in dev without the flag, selected in dev with the flag).
- **V8-02 LOW, open.** No automated test for the 5-minute expiry or for full numbers absent from logs. Both are covered only by code review.
- **V8-03 LOW, FIXED.** ADR-025 named the flag `KC_SPI_SMS_SENDER_LOG_ENABLED`. It is now `KC_SPI_SMS_SENDER__LOG__ENABLED`, with a note on the inactive factory.
- **V8-04 INFO.** After the 10-failure block, the current OTP keeps its remaining tries (at most 2).
- **V6a-01 LOW, partly addressed.** Added a real-client test showing `waitForPendingRefresh()` reports idle with no refresh running. The epoch and stale-store path of the real `OidcLibraryClient` is still covered only through the test fakes: driving a real library refresh needs a validly signed ID token.
- **V6a-02 LOW, accepted.** The fake's wait limit is an opt-in hook (`waitLimitFires`), so tests stay fast. The controller test for the limit uses it.
- **V6a-03 LOW, by design.** A refresh that never finishes blocks sign-in (failure banner) until the app restarts.
- **V6a-04 INFO.** A stale event while Authenticating would fail safe as a sign-out. It cannot happen today because of the idle check.

**Commands after the fixes (Team Lead, 2026-12-18):**
- `cd frontend && dart format --output=none --set-exit-if-changed lib test && flutter analyze && flutter test`: exit 0, 160 tests.
- `backend/mvnw -B -ntp -f keycloak-extensions/sms-otp/pom.xml verify`: exit 0.
- A Docker production start with `KC_SPI_SMS_SENDER__PROVIDER=msg91` was attempted. It stops earlier, at Keycloak's own "Failed to find provider msg91", because no MSG91 provider exists yet. The V8-01 fix is therefore proven by the unit test, not by a container start.

**Security review (2026-12-18, read-only security reviewer):**
- What it ran: `keycloak-extensions/sms-otp` `verify`, exit 0 (86 tests). It also probed a throwaway Keycloak built from the dev image over HTTP.
- **Verdict: PASS WITH NOTES. Not production-ready until S8-01 and S8-02 are fixed.**
- **Found sound:** OTP generation, storage and comparison; binding to the session, tab and phone; atomic tries across a cluster; no account enumeration; template escaping; reset, registration and account console closed; no full numbers or OTPs in logs; secrets and start-up checks.

| ID | Severity | Finding | Status |
|---|---|---|---|
| S8-01 | HIGH | The realm-wide limit of 500 SMS a day can be used up from about 5 IPs in seconds. That stops new SMS sign-ins for every school for the rest of the UTC day. Proposed: a soft threshold with an alert and a challenge, plus limits per prefix (/24, /48) and for numbers not seen before. | FIXED (ADR-026): 500/day is now an alert plus a challenge for every send, with a 5,000 hard backstop; 300/h per /24 or /48; challenge after 10/h per IP or 30/h per prefix |
| S8-02 | MEDIUM | ADR-025's proxy setting (`xforwarded` + trusted proxies) still takes the leftmost X-Forwarded-For value, which the client controls, when the load balancer appends to the header. The per-IP limit can then be bypassed. Fix: the edge proxy must overwrite the header; add a smoke test. | FIXED in the decision (ADR-026: the edge proxy must overwrite X-Forwarded-For; deployment smoke test). Applied at deployment |
| S8-03 | LOW | The 10-failure block stops sends but not guesses on codes already issued: about 30 guesses a day per number instead of about 12. | FIXED: a blocked number takes no more guesses |
| S8-04 | LOW | Direct grant, reset, first-broker and registration flows are left on Keycloak defaults, and `admin-cli` allows password grants. A password set by an admin would bypass phone OTP. | FIXED: the four flows are bound to `deny-all`; checker enforced; IT shows password grants are denied for `admin-cli` and the app |
| S8-05 | LOW | `phone_number` is not checked for uniqueness on write. Duplicates lock both accounts out. | FIXED: `up-unique-phone-number` validator; IT shows create and update are refused (400 `phoneNumberInUse`) |
| S8-06 | LOW | The published dev HMAC key is accepted outside dev, and the key check counts characters, not entropy. | FIXED: outside dev mode the key must be 32+ random bytes (hex/base64), and example values are refused |
| S8-07 | LOW | The dev users have real-format Indian numbers; nothing stops them being used with a real SMS provider. | FIXED: the dev range gets codes only through the `log` sender |
| S8-08 | INFO | Counters are lost on a full restart; no audit event when a bare account is created; bare accounts are kept until Q-PRIV-2; no WebOTP line in the SMS; the page shows whether a number is rate-limited. | ACCEPTED in ADR-026 |

**Security fixes (2026-12-18, Team Lead; the owner approved the S8-01 proposal and asked for all findings to be fixed):** see ADR-026.
- New code: `ProofOfWork`, `UniquePhoneNumberValidator`, the `phone-otp-pow.ftl` challenge macro, prefix and alert logic in `OtpLimiter`, the strict key check in `OtpHasher`, and the dev-range guard.
- The IT `twoAccountsWithOneNumberFailClosed` is replaced by `aSecondAccountWithTheSameNumberIsRefusedOnWrite`. Duplicates can no longer be created through the admin API, so the fail-closed sign-in path for duplicates stays as defence in depth and is covered by code review only.

Commands:
- `backend/mvnw -B -ntp -f keycloak-extensions/sms-otp/pom.xml verify`: exit 0. That is 89 unit tests (new `ProofOfWorkTest`; prefix, alert, challenge and block tests in `OtpLimiterTest`; key tests in `OtpHasherTest`; dev range) and 9 ITs against Keycloak 26.8.1. New ITs: the challenge after the IP threshold (no SMS without a solution, a wrong solution refused, a solved one sent), duplicate numbers refused on write, and password grants denied for `admin-cli` and the app.
- `python3 scripts/check-keycloak-realm.py`: exit 0. `--self-test`: exit 0 (37 negative cases).
- Browser solver: the rendered `phone-otp-pow.ftl` script ran in headless Google Chrome against a local test server. It solved an 18-bit challenge and auto-submitted `phone`, `pow` and `send` in about 2 s, Chrome start-up included. The solution was checked independently: 19 zero bits.

**Owner manual check (2026-12-18):** Flutter web sign-in through the phone OTP pages works (see M1 open items, item 1). **M1-08 COMPLETE.** Previously still to do: a Flutter web sign-in through the new pages; production items stay with deployment (MSG91 provider, DLT, spend caps, `proxy-headers`/trusted proxies, SMS-volume alert).

## 2026-12-18 — M2-01 School and campus profile: COMPLETE

**Design:** ADR-027 (configuration write conventions; school profile and campuses). Contract 1.2.0. Migrations V4 (schools: board/status CHECKs, `ck_schools_status` fix) and V5 (campuses: one ACTIVE default per school, codes reserved per school, RESTRICT FK). Dev seed adds a MAIN default campus per dev school. Owner decisions applied: single-campus pilot, English only, Q-ONB-8. Q-M2-1 (Principal may edit) stays OPEN with the reversible default from ADR-017.
**Scope:** GET/PATCH `/school/profile`; GET/POST `/campuses`, PATCH `/campuses/{campusId}` (merge patch, optimistic `version`, no hard delete); shared problem mappers (validation, invalid JSON, 415, duplicate code, version conflict, persistence races); first audit writer (`AuditRecorder`, same transaction, allowlisted fields, contact values never recorded); Flutter School page for School Admin and Principal with campus list and dialogs. Out of scope: M2-01a (platform creates a school; delivered separately, see its entry below) and M2-01b (permanent school code).

**Build diagnostics (2026-12-18, at `5a916cb`): PASS.** Clean compile; Flyway fresh install and upgrade from V3 on MySQL 8.4.13 give identical schemas; constraint probes rejected each bad write with the intended constraint; Hibernate `validate` passes (negative control fails as expected); packaged jar starts, `/q/health` UP, unauthenticated `GET /api/v1/school-profile` 401.

**Independent validation (2026-12-18, at `5a916cb`): PASS WITH NOTES.** AC1 to AC15 PASS with test evidence; AC16 (live Flutter against Quarkus) NOT VERIFIED; AC17 (this entry) now done. Findings:
- V1-01 (LOW) time zone check accepted legacy and POSIX ids (`SystemV/EST5`, `EST5EDT`, `GMT0`, `Etc/GMT0`): **FIXED**. Only `Area/Location` region ids plus `UTC` and `Etc/UTC` are accepted; `SchoolConfigRulesTest` covers the refused ids.
- V1-02 (LOW) contract gaps: **FIXED**. `createCampus` documents 415 and `Problem.code` lists `UNSUPPORTED_MEDIA_TYPE`; contract re-synced and SDK regenerated (docs only change in the generated `Problem`).
- V1-03 (LOW) Flutter reads one page of 100 campuses: **ACCEPTED** for the single-campus pilot; revisit when multi-campus is enabled.
- V1-04 (LOW) no status entry: **FIXED** (this section).
- V1-05 (INFO) a wrong Content-Type returns 415 before the tenant and permission checks: accepted, no data is exposed.
- V1-06 (INFO) `managementType` and `establishedYear` cannot be cleared once set: accepted, documented in the contract.
- V1-07 (INFO) Principal edit rights depend on Q-M2-1 (OPEN, default applied).

**Commands after the V1-01/V1-02 fixes:**

| Command | Result |
|---|---|
| `scripts/sync-openapi.sh`, `scripts/generate-api-client.sh` (Flutter on PATH) | exit 0 |
| `scripts/verify-contract-sync.sh` | exit 0, `No validation issues detected.` |
| `cd backend && ./mvnw -B -ntp test` | exit 0, 641 tests, 0 failures, 0 errors, 0 skipped (9 new time zone cases) |
| `cd frontend && dart format --output=none --set-exit-if-changed lib test && flutter analyze && flutter test` | exit 0 each: 84 files, 0 changed; `No issues found!`; 243 tests passed |

**Not run:** a live end-to-end run of the Flutter app against Quarkus (AC16); Android and iOS builds (BD-002).

## 2026-12-18 — M2-01a Platform Admin creates and edits a school: COMPLETE

**Design:** ADR-028 (ACCEPTED by the Team Lead under the owner's "apply reversible defaults, do not wait" instruction). Contract 1.3.0 (additive): `listPlatformSchools`, `createPlatformSchool`, `getPlatformSchool`, `updatePlatformSchool`, `updatePlatformSchoolDefaultCampus` under `/api/v1/platform/schools`, all `@WithoutSchoolContext`. No migration (every field exists since V4/V5). New open-question defaults Q-M2-4 (no CLOSED status) and Q-M2-5 (Principal name and phone not stored until M2-03).
**Scope:** create a school and its default campus `MAIN` in one transaction with a temporary `TMP-` code; paged list; get; merge-patch profile edit with ACTIVE↔SUSPENDED status and an audited reason; default-campus name and address edit. Request-scoped `CurrentPlatformAdmin`; `PlatformPermission.SCHOOL_READ` added (`RolePermissions.VERSION` 2). Shared `SchoolProfilePatcher` (M2-01 behaviour unchanged). Flutter: `/platform` is the school list with add, edit and suspend/reactivate dialogs; shared form code moved to `shared/forms` and `shared/school_config`. Out of scope: M2-01b, the Principal invitation (M2-03), subscription, CLOSED status, search, Idempotency-Key.

**Build diagnostics (2026-12-18, at `57081cb`): PASS.** Clean compile, 791 backend tests, package; prod-profile jar on a throwaway MySQL 8.4.13 passes Hibernate `validate` with the `SchoolEntity` IDENTITY id (negative control fails as expected); unauthenticated `GET /api/v1/platform/schools` 401; `/q/health` UP. **Live run against the local Keycloak:** `dev.platform.admin` signed in through PKCE + phone OTP; create 201 (id after the seeded ids, code `TMP-…`, default campus MAIN), list 200, PATCH 200, stale PATCH 409 `VERSION_CONFLICT`, audit rows written with the right actor and school.

**Security review (2026-12-18, at `57081cb`): PASS WITH NOTES.** No Critical, High or Medium findings.
- S1a-01 (LOW) allowlist keyed by method name only, rule checks structure not behaviour: **FIXED**: allowlist keyed by class, method, parameter types, HTTP method and path; runtime guard (`PlatformAccessGuardResponseFilter`) turns a 2xx from an opted-out platform method that never resolved platform access into a 500; `/me` is marked `@WithoutSchoolContext(userLevel = true)` and is the only allowlisted user-level opt-out. The guard blocks the response, not side effects already done.
- S1a-02 (LOW) platform dependency rule allowed all of `schoolconfig`: **FIXED**: explicit type allowlist.
- S1a-03 (LOW) status reason could hold personal data: **FIXED**: the helper text warns against names and phone numbers.
- S1a-04 (INFO) stale `WithoutSchoolContext` Javadoc: **FIXED**.
- S1a-05 (INFO) `SCHOOL_STATUS_CHANGE` separation untested: **FIXED** (test added).

**Independent validation (2026-12-18, at `57081cb`): PASS WITH NOTES.** AC1 to AC14 PASS with test evidence; SDK regenerated in scratch and byte-identical; M2-01 not regressed.
- V1a-01 (LOW) no status entry: **FIXED** (this section).
- V1a-02 (LOW) Flutter list stale after a partial save: **FIXED**: the list reloads after any successful profile save.
- V1a-03 (INFO) rollback test did not cover a failure after an audit write: **FIXED** (test added).
- V1a-04 (INFO) fields required at creation can be cleared later: accepted (ADR-028 consequences).

**Commands after the review fixes:**

| Command | Result |
|---|---|
| `scripts/verify-contract-sync.sh` | exit 0, `No validation issues detected.` |
| `cd backend && ./mvnw -B -ntp test` | exit 0, 803 tests, 0 failures, 0 errors, 0 skipped |
| `cd frontend && dart format --output=none --set-exit-if-changed lib test && flutter analyze && flutter test` | exit 0 each: 100 files, 0 changed; `No issues found!`; 300 tests passed |

**Not run:** Android and iOS builds (BD-002); a live Flutter UI session against Quarkus (the API was exercised live with a real token; the UI is covered by widget and app-flow tests).

## 2026-12-19 — M2-01b The Principal sets the permanent school code once: COMPLETE

**Design:** ADR-029 (ACCEPTED). Contract 1.4.0 (additive): `finalizeSchoolCode` (`POST /api/v1/school/code-finalization`, school context, body `{code, version}`). Migration V6: `schools.code_finalized_at` and `ck_schools_final_code`. New permission `SCHOOL_CODE_FINALIZE`, PRINCIPAL only (`RolePermissions.VERSION` 3). Open owner question Q-M2-6 (correction path; default: support database fix).
**Scope:** set-once code with format, reserved-word, `TMP-` and at-least-one-letter rules; platform-wide case-insensitive uniqueness; 409 `SCHOOL_CODE_STATE_CONFLICT` on any second attempt; audit `SCHOOL_CODE_FINALIZED` in the same transaction; `codeFinalizedAt` visible in the school profile and to the Platform Admin; Flutter "Temporary" / "Permanent since …" chip, a Principal-only "Set school code" button and a warning dialog that must be confirmed. Commits `d3ec4fd`, `ceef543`.

**Build diagnostics (2026-12-19, at `ceef543`): PASS.** See `docs/reviews/BUILD-DIAGNOSTICS.md`. The Flyway-driven V5→V6 upgrade was replaced by the same SQL through the `mysql` CLI; fresh and upgraded schemas identical.

**Security review (2026-12-19, at `ceef543`): PASS WITH NOTES.** No Critical, High or Medium findings.
- S1b-01 (LOW) a Principal can probe which codes exist through DUPLICATE_CODE, without a rate limit: **ACCEPTED** (ADR-029). Follow-up before M2-03 creates real Principals: a per-user rate limit. A school code must never become a secret or a sign-in factor.
- S1b-02 (LOW) a misleading code is permanent until Q-M2-6 is answered: **ACCEPTED**, owner decision pending (Q-M2-6).
- S1b-03 (LOW) the at-least-one-letter and reserved-word rules are application-only: **ACCEPTED** (only `FinalizeSchoolCode` writes the code; the database enforces the format).
- S1b-04 (INFO) School Admin and Principal share `schools.version`: accepted (ADR-029).
- S1b-05 (INFO) the unmapped persistence log line could leak the code: **checked by the Team Lead**, it logs only the exception class, SQL state and error code.

**Independent validation (2026-12-19, at `ceef543`): PASS.** Every criterion PASS with test evidence; SDK regenerated with the pinned generator in a scratch folder, non-`.g.dart` files and `doc/` identical, `.openapi-source.sha256` matches. V1b-01 and V1b-02 (LOW) are the same as S1b-03 and S1b-01.

**Commands (Team Lead, 2026-12-19, at `ceef543`):**

| Command | Result |
|---|---|
| `scripts/verify-contract-sync.sh` | exit 0, `No validation issues detected.` |
| `cd backend && ./mvnw -B -ntp test` | exit 0, 950 tests, 0 failures, 0 errors, 0 skipped |
| `cd frontend && dart format --output=none --set-exit-if-changed lib test && flutter analyze && flutter test` | exit 0 each: 103 files, 0 changed; `No issues found!`; 341 tests passed |

**Not run:** Android and iOS builds (BD-002); a live Flutter UI session against Quarkus (the flow is covered by widget and app-flow tests).

## 2026-12-19 — M2-02 Academic years, grade levels, sections and subjects: COMPLETE

**Design:** ADR-030 (ACCEPTED). Contract 1.5.0 (additive in practice): list/get/create/PATCH for `/academic-years`, `/grade-levels`, `/sections`, `/subjects`, plus set-current and archive commands for years and sections; `listSections` is bounded by `academicYearId` (default: the current year). Migration V7: `academic_years`, `grade_levels`, `sections`, `subjects`, each with `school_id`, `UNIQUE(school_id, id)`, `version`; sections reference year, grade and campus through composite `(school_id, …)` foreign keys. No new permission: `ACADEMIC_STRUCTURE_READ` (School Admin, Principal, teachers) and `ACADEMIC_STRUCTURE_MANAGE` (School Admin). Open owner questions Q-M2-7 (Principal manages structure? default: no) and Q-M2-8 (pilot subject list, dev seed only).
**Scope:** year lifecycle PLANNED → ACTIVE → ARCHIVED with at most one current year per school (functional unique key; set-current moves the flag in one transaction under the school row lock; archived years are read-only; the current year cannot be archived; date overlap between non-archived years checked under the lock); grade levels and subjects with per-school unique, immutable upper-case codes and ACTIVE/INACTIVE status; sections per (year, grade), name unique case-insensitively, optional advisory capacity, ACTIVE/ARCHIVED; no hard delete; audit event for every change in the same transaction. Flutter: Academic structure area (years, grades, sections with a year selector, subjects), write actions only for School Admin (UX only). Commits `9f046f4`, `ac33d5e`, plus the review-fix commit.
**Note for later modules (V2-02):** "current" and "ACTIVE" are different. Several years can be ACTIVE; exactly one (or none) is current. Enrollment, attendance and timetable must select the working year by `isCurrent`, not by `status = ACTIVE`.

**Build diagnostics (2026-12-19, at `ac33d5e`): PASS.** See `docs/reviews/BUILD-DIAGNOSTICS.md`. Flyway fresh install and V6→V7 upgrade give identical schemas; 29/29 V7 constraint probes behave as designed (cross-school section references rejected by the composite foreign keys); prod-profile jar passes Hibernate `validate`; unauthenticated academic endpoints 401. BD2-01 (P3, process) resolved by the full rerun below.

**Security review (2026-12-19, at `ac33d5e`): PASS WITH NOTES.** No Critical, High or Medium findings.
- S2-01 (LOW) subject descriptions (free text) were copied into the audit log: **FIXED**: `description` is a name-only audit field; the audit records that it changed, never its value. `SubjectResourceTest.updatesNameDescriptionAndStatus` asserts it.
- S2-02 (INFO) malformed JSON returns 400 before the permission 403: **ACCEPTED**, same as campuses; no data exposed, school context is still checked first.
- S2-03 (INFO) the previous current year gets no audit row of its own when another year becomes current: **ACCEPTED**; the new year's row carries `previousCurrentYearId`, search both.

**Independent validation (2026-12-19, at `ac33d5e`): PASS WITH NOTES.** All three acceptance criteria PASS with test evidence (no orphaned or cross-school references; active-year rules match ADR-030; admin CRUD and lifecycle tests pass); end-to-end layers present; SDK regenerated with generator v7.28.0 in scratch and identical.
- V2-01 (LOW) no status entry, plan unticked: **FIXED** (this section, plan ticked).
- V2-02 (LOW) "ACTIVE" vs "current" could mislead later modules: **FIXED** (note above).
- V2-03 (LOW) a foreign `gradeLevelId` filter on `listSections` returns `[]` while a foreign `academicYearId` returns 404: **ACCEPTED**; no data leaks, the query stays school-scoped.
- V2-04 (INFO) the validator ran only the M2-02 test classes: the Team Lead ran the full suite (below).

**Commands (Team Lead, 2026-12-19, after the S2-01 fix):**

| Command | Result |
|---|---|
| `scripts/verify-contract-sync.sh` | exit 0, `No validation issues detected.` |
| `cd backend && ./mvnw -B -ntp test` | exit 0, 1161 tests, 0 failures, 0 errors, 0 skipped |
| `cd frontend && dart format --output=none --set-exit-if-changed lib test && flutter analyze && flutter test` | exit 0 each: 116 files, 0 changed; `No issues found!`; 442 tests passed |
| GitHub Actions CI on PR #3 at `ac33d5e` | success |

**Not run:** Android and iOS builds (BD-002); a live Flutter UI session against Quarkus (covered by widget and app-flow tests).

## 2026-12-19 — M2-02b The Principal may add and edit subjects: COMPLETE

**Design:** ADR-031 (ACCEPTED, owner decision; settles Q-M2-7 for subjects). New permission `SUBJECT_MANAGE`, granted to SCHOOL_ADMIN and PRINCIPAL (`RolePermissions.VERSION` 4; the Principal's set changes by exactly this permission). Subject create and update require it instead of `ACADEMIC_STRUCTURE_MANAGE`; years, grades and sections stay School Admin only. Contract 1.5.1: text of `createSubject` and `updateSubject` only, no shape change. No migration (permissions live in code). Follow-up M2-02a (class-wise subjects, class teacher may edit) is planned after M2-03; owner question Q-M2-9 (per class or per section) is open.
**Scope:** backend `Permission`, `RolePermissions`, `ManageSubjects`, tests `RolePermissionsTest` (golden matrix v4, delta test) and `SubjectResourceTest` (Principal creates and updates, audit actor is the Principal; teacher, non-teaching staff, student and parent get 403). Flutter: `canManageSubjectsProvider` (School Admin, Principal) gates the Subjects tab; years, grades and sections still use the School Admin-only provider; view-model and widget tests. SDK regenerated (comments only).

**Build diagnostics (2026-12-19, uncommitted tree on `ab11b46`): PASS.** `./mvnw package`: 1162 tests, 0 failures, BUILD SUCCESS; Flyway V1–V7 applied, no new migration; contract sync OK; frontend format, analyze and 443 tests pass. Not run: standalone `quarkus:dev`.

**Independent validation (2026-12-19): PASS.** Principal's permission delta is exactly `SUBJECT_MANAGE`; other roles unchanged; year, grade and section writes unchanged; tenant isolation and audit actor checked; contract text-only and in sync; SDK consistent with regeneration.
- V2b-01 (LOW) plan unticked, no status entry: **FIXED** (this section, plan ticked).
- V2b-02 (LOW) odd line wrapping in the `RolePermissions.VERSION` javadoc: **ACCEPTED** (cosmetic).

**Security review:** not run separately. The change widens one permission to one role, as the owner decided; the validator checked the exact permission delta and the 403 tests for every other role.

**Commands (Team Lead, 2026-12-19):**

| Command | Result |
|---|---|
| `scripts/verify-contract-sync.sh` | exit 0, `No validation issues detected.` |
| `cd backend && ./mvnw test` | exit 0, 1162 tests, 0 failures, 0 errors, 0 skipped |
| `cd frontend && dart format --output=none --set-exit-if-changed lib test && flutter analyze && flutter test` | exit 0 each: 116 files, 0 changed; `No issues found!`; 443 tests passed |

**Not run:** Android and iOS builds (BD-002); a live Flutter UI session against Quarkus; CI (not pushed).

## M1 open items (deferred by the owner, 2026-12-18)

The owner chose to start M2 now and do these later. M1 is not closed and not tagged until items 1 to 3 are done.

1. ~~Manual browser sign-in on Flutter web~~ **DONE 2026-12-18 by the owner.** Phone OTP sign-in as `dev.school.admin` (+919999900002) through the new pages at http://localhost:3000, against the Keycloak image with all S8 fixes; `/me` returned 200 and the admin shell loaded. The owner confirmed "it's working".
2. ~~Tick M1-08~~ **DONE 2026-12-18.**
3. **M1 milestone review and release check** (`/review-milestone M1`, `/release-readiness M1`). Then, with owner approval, the `milestone-m1-complete` tag. PR #2 merge by the owner.
4. **V8-02 (LOW):** an automated test for the 5-minute OTP expiry (e.g. an IT that lowers `otpTtlSeconds`), and a log scan showing no full numbers outside `[DEV SMS]` lines.
5. **V6a-01 (LOW):** a real-client test for the `OidcLibraryClient` epoch and stale-store path.
6. **BD-002:** build and sign in on Android (an SDK host or CI) and iOS (macOS).
7. **Owner questions:** Q-SEC-3 (token rotation), Q-SEC-4 (app lock), Q-SEC-5 (production redirect scheme) and Q-OPS-2 (web hosting headers). None of them blocks M2.
8. **Before go-live** (deployment items, ADR-026): the MSG91 provider with a spend cap, the SMS alert routing, and an edge proxy that overwrites `X-Forwarded-For`, checked by a smoke test.

## Prerequisite overrides

| Date | Target | What was missing | Owner's reason |
|---|---|---|---|
| 2026-12-17 | M1-07 (before M1-02..M1-06) | M1-02..M1-06 not ticked (plan order) | Owner chose "skip the review and continue" with M1-07 next, because M1-02 needs the `users` table that M1-07 creates. Not a milestone-gate override: M0 is complete and tagged. |
| 2026-12-18 | M2 (before M1 is closed) | M1-08 not ticked (manual browser sign-in pending); no M1 milestone review; no `milestone-m1-complete` tag | Owner said "continue with M2" and deferred the remaining M1 items (listed under "M1 open items"). M1-01 to M1-07 and M1-06a are ticked; M1-08 is validated and security-fixed. |

