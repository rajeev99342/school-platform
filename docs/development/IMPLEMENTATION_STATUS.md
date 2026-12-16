# Implementation Status

**Current phase:** M0 COMPLETE: tagged `milestone-m0-complete` at `9f11aefe717424902b1c3b21c3d3182c49fe8c0b` on 2026-12-16 (READY WITH ACCEPTED RISKS). Next: M1, starting with `/implement-feature M1`.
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

