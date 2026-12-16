# M0 Milestone Review

## Review round 1 — 2026-12-16

### 1. Header

| Field | Value |
|---|---|
| Milestone | M0, Repository and local foundation (`IMPLEMENTATION_PLAN.md` M0-01…M0-07) |
| Date | 2026-12-16 |
| Mode | Subagents, not an Agent Team. Agents could not message each other directly, so the Team Lead relayed all communication. |
| Reviewer agents | `architecture-reviewer`, `database-specialist` (review-only), `api-contract-auditor` (audit mode), `security-reviewer`, `quarkus-implementer` (review-only), `flutter-implementer` (review-only), `build-diagnostics`, `independent-validator` |
| Checkpoint | **NONE.** There is no `milestone-m0-complete` tag, and `IMPLEMENTATION_STATUS.md` records no completion commit ("M0 \| not created \| —"). |
| Predecessor | Root commit `1fd2d79fc12d5331c27e8b214acee3be41296b2e` |
| HEAD | `f6373561a3cac374a3da91c7729381faafa38a3c` (`main`). `origin/main` points at the same commit, so HEAD is pushed to GitHub. |
| Dirty tree | 34 entries in `git status --short`. Uncommitted changes relevant to findings: `compose.yaml` (credential defaults), `backend/src/main/resources/application.properties` (dev port 3307), `IMPLEMENTATION_STATUS.md`, `CLAUDE.md`, and `.claude/**`. Untracked generated SDK files: `membership.dart`, `membership.g.dart`, `doc/Membership.md`, `test/membership_test.dart`. |

Because no checkpoint exists, every finding's provenance is **UNDETERMINED**. The review covers committed HEAD (in a clean throwaway worktree) and the working tree.

### 2. Verdict

**FAIL**

| Severity | Count | Provenance |
|---|---|---|
| CRITICAL | 1 | UNDETERMINED |
| HIGH | 3 | UNDETERMINED |
| MEDIUM | 8 | UNDETERMINED |
| LOW | 6 (not validated) | UNDETERMINED |

All 12 CRITICAL, HIGH and MEDIUM findings were sent to `independent-validator`, and all were **CONFIRMED**. None was rejected.

The working tree passes every suite. The committed, pushed HEAD does not, because the Flutter app and SDK fail to build from a clean checkout, and MySQL does not start with the committed Compose defaults.

### 3. Requirements coverage

The PRD defines no acceptance criteria for these items. In the PRD, M0 is "Discovery and design sign-off" (`PRD.md:1237`), and the foundation work falls under M1 (`PRD.md:1239`). Coverage is therefore judged against the plan item text (see M0-R-013).

| Item | Plan | Status | Evidence |
|---|---|---|---|
| M0-01: Maven Wrapper (3.9.x) and CI pins | [x] | **MET** | `backend/.mvn/wrapper/maven-wrapper.properties` pins 3.9.12 with `distributionSha256Sum`. CI uses `./mvnw`. `./mvnw -B -ntp test` exit 0. |
| M0-02: `/q/health`, `/q/openapi`, Swagger UI in dev mode | [x] | **MET**, with test gaps (M0-R-009) | build-diagnostics started `quarkus:dev` on :18081 against scratch Compose MySQL: health 200 (UP, DB check UP), openapi 200, swagger-ui 200. `PlatformEndpointsTest`: 4/0/0. |
| M0-03: Android, iOS and Web platforms; analyze, test, Chrome launch | [x] | **PARTIAL** | Platform folders exist. Working tree: format, analyze and test all exit 0. On a clean HEAD checkout, `flutter test` exits 1 (M0-R-001). Chrome launch and Android/iOS builds are NOT VERIFIED (the status doc says so too). |
| M0-04: MySQL 8.4 and Redis via Compose, health checks, `.env.example` | [x] | **NOT MET at HEAD**, met in the working tree | Committed defaults put MySQL into a restart loop: `MYSQL_USER="root" … cannot be used for the root user` (M0-R-002). Working-tree compose: `up -d --wait` exit 0, both services healthy. |
| M0-05: reference schema converted into ordered, tested Flyway migrations | [ ] | **NOT MET** | `db/migration/` is empty and Flyway is disabled (M0-R-004). The reference schema loads on a fresh `mysql:8.4` (exit 0, 46 tables, 119 FKs). |
| M0-06: static OpenAPI in Quarkus, generated Dart SDK, hash/sync checks | [x] | **PARTIAL** | `scripts/verify-contract-sync.sh` exit 0, and the static copy is byte-identical. The committed SDK is incomplete and does not compile (M0-R-001), and the gates do not detect that (M0-R-006). |
| M0-07: CI for backend, Flutter and contract | [x] | **PARTIAL / NOT VERIFIED** | `.github/workflows/ci.yml` has 3 jobs. At HEAD, the frontend job (`flutter test`, line 49) and the contract job (untracked-files check, line 73) would fail. The hosted run is NOT VERIFIED because `gh` is not installed. |

### 4. Findings

Key to the columns:
- **Prov.:** provenance.
- **Validator:** the independent validator's verdict.
- **Approval:** whether remediation needs owner approval.

All findings are OPEN.

| ID | Sev. | Prov. | Layer | Requirement | Location | Evidence | Validator | Owner | Approval |
|---|---|---|---|---|---|---|---|---|---|
| **M0-R-001** | CRITICAL | UNDETERMINED | Generated SDK / Flutter / CI | M0-06, M0-07; CLAUDE.md "generated SDK must match the contract"; "keep the app buildable" | At HEAD, `frontend/packages/school_api_client/lib/school_api_client.dart:67`, `lib/src/serializers.dart:69,162,290` and `lib/src/model/current_user.dart:7` import `src/model/membership.dart`. That file and 3 siblings are untracked. | Clean worktree of HEAD: `flutter test` exit 1 ("Error when reading … membership.dart: No such file or directory"; +1 -2). `dart analyze` in the package exit 3 (27 issues). The CI contract job's `test -z "$(git status --porcelain --untracked-files=all …)"` (`ci.yml:73`) would fail after regeneration. | CONFIRMED. The validator would rate it HIGH, because the fix is to commit 4 files. It stays CRITICAL under the rubric ("the app cannot build"): the pushed `origin/main` cannot build the Flutter app. | api-contract-auditor regenerates via the scripts; Team Lead or owner commits | No |
| **M0-R-002** | HIGH | UNDETERMINED | Infra / Compose | M0-04 | `compose.yaml:9-10` at HEAD: `MYSQL_USER: ${MYSQL_USER:-root}` | build-diagnostics ran HEAD compose with `--env-file /dev/null`: the container showed "Restarting (1)" and the entrypoint error `MYSQL_USER="root", MYSQL_USER and MYSQL_PASSWORD are for configuring a regular user and cannot be used for the root user`. Working-tree compose: `up -d --wait` exit 0 and healthy. That fix is uncommitted. | CONFIRMED (file evidence). The startup failure was reproduced by build-diagnostics. | quarkus-implementer (commit the working-tree fix) | No |
| **M0-R-003** | HIGH | UNDETERMINED | Security / history | CLAUDE.md "Never commit credentials" | `compose.yaml:10` at HEAD: `MYSQL_PASSWORD: ${MYSQL_PASSWORD:-12345678}`. Also quoted in `IMPLEMENTATION_STATUS.md:22`. | `git grep -n 12345678 $(git rev-list --all)` exit 0, with hits in `f637356:compose.yaml:10`. `git log --all -S12345678` matches `1fd2d79` and `f637356`. `origin/main` == HEAD, so it is pushed. | CONFIRMED (HIGH, or MEDIUM if the password was never used on a real database) | Team Lead with the owner. Rotate the password wherever it was reused. A history rewrite is optional. | **Yes** (security-sensitive; a history rewrite is destructive) |
| **M0-R-004** | HIGH | UNDETERMINED | Database | M0-05 | `backend/src/main/resources/db/migration/` (empty). `application.properties:24` (`migrate-at-start` false). `IMPLEMENTATION_PLAN.md:10` (`[ ]`). `decisions.md:99-101` (ADR-013 is "ACCEPTED for M0.1 parts, PROPOSED for M1 parts"). | No tracked migration files. The plan item is re-scoped to "per milestone" only by an annotation. The ADR parts that would do the conversion are PROPOSED. | CONFIRMED | database-specialist, after an owner decision | **Yes** (policy: approve the re-scope, or keep M0 open) |
| **M0-R-005** | MEDIUM | UNDETERMINED | Docs / status | Skill rule: status must match evidence | `IMPLEMENTATION_STATUS.md:14,70` ("no remote"), `:18` ("branch `m0-foundation`"), `:22` ("Removed … root/12345678"), `:13` (M0-06 "Done", SDK "committed") | `git remote -v` shows `origin` on GitHub. `git branch -a` shows only `main` and `origin/main`. `git show HEAD:compose.yaml` still has root/12345678. The SDK files are untracked (M0-R-001). | CONFIRMED | Team Lead | No |
| **M0-R-006** | MEDIUM | UNDETERMINED | Contract tooling / Flutter | M0-06 "enforce hash/sync checks" | `scripts/contract.py:17,116` (hashes only the YAML bytes); `frontend/analysis_options.yaml:5` (excludes `packages/**`) | Locally, `verify-contract-sync.sh` exits 0 and `flutter analyze` exits 0 even when the committed SDK cannot compile. Only CI's untracked-files check would catch it. | CONFIRMED | api-contract-auditor (scripts); flutter-implementer (analysis gate) | No |
| **M0-R-007** | MEDIUM | UNDETERMINED | Backend config | M0-04 local-setup consistency | `backend/src/main/resources/application.properties:14` (uncommitted): `%dev` JDBC default changed to `localhost:3307` | It contradicts `.env.example:6,10` (3306), the `compose.yaml` default port 3306, and the file's own comment at lines 8-9 ("defaults match .env.example"). The 3307 value is specific to this machine; `LOCAL_SETUP.md` already documents the `DB_URL` override. | CONFIRMED | quarkus-implementer | No |
| **M0-R-008** | MEDIUM | UNDETERMINED | Backend structure | `docs/architecture/backend-structure.md` (boundary) | `backend/src/main/java/com/acme/schoolplatform/assessment/` vs `assessments/`. Flat `api/` vs documented `api/rest/` (`backend-structure.md:56-57`). Modules not in the doc: `tenancy`, `school`, `academics`, `resources`, `reporting`, `analytics`, `notifications`. | `find` over the package tree. There are 0 `.java` files, so these are placeholder trees only. | CONFIRMED | architecture-reviewer decides, quarkus-implementer applies | No |
| **M0-R-009** | MEDIUM | UNDETERMINED | Backend tests | M0-02, M0-06 | `backend/src/test/java/com/acme/schoolplatform/platform/PlatformEndpointsTest.java:27,35` | `healthIsUpIncludingDatabase` asserts only `status == UP`, not the DB check. `servesTheCanonicalContractNotAScannedOne` compares top-level path-key sets extracted with a line regex, not the served document. Byte equality of the bundled file is covered separately at `:50`. | CONFIRMED | quarkus-implementer | No |
| **M0-R-010** | MEDIUM | UNDETERMINED | Backend security config | CLAUDE.md "Backend authorization is authoritative" | `application.properties` has no `quarkus.http.auth.permission.*`. `/q/health` and `/q/metrics` are on the main port (`:33-35`). | Prod has no deny-by-default rule for `/api/*`, and metrics are served without auth. The risk is low today (no business endpoints) but becomes HIGH as soon as M1 adds endpoints. | CONFIRMED | quarkus-implementer | **Yes** (security-sensitive) |
| **M0-R-011** | MEDIUM | UNDETERMINED | Flutter config | CLAUDE.md rule 6: no localhost default outside local web dev | `frontend/lib/core/config/app_config.dart:4-6`: `defaultValue: 'http://localhost:8080/api/v1'` | The same default is used for Android, iOS and release builds. Generated-client wiring through `AppConfig.apiBaseUrl` itself is correct (`api_client_provider.dart:12`). | CONFIRMED | flutter-implementer | No |
| **M0-R-012** | MEDIUM | UNDETERMINED | Reference schema | Tracker B4, N1, N3, N4; blocks the M1 V1 migration | `database/reference/schema.sql:27-29` (`oidc_subject NOT NULL`), `:41,57` (`INVITED`), `:39` (`uq_users_email`), `:699` (`audit_events.school_id NOT NULL`), `:34-36` (mixed `DATETIME(6)` and `TIMESTAMP(6)`) | Fresh `mysql:8.4` load: exit 0, 46 tables, 119 FKs. The catalog shows 20 `timestamp` and 36 `datetime` columns. The tracker statuses (NEEDS OWNER DECISION for Q-ID-2 and Q-ID-6; DEFERRED for the others) are accurate. | CONFIRMED | database-specialist, after owner decisions | **Yes** (identity policy Q-ID-1, Q-ID-2, Q-ID-6) |
| M0-R-013 | LOW | UNDETERMINED | Docs / PRD | Skill §1.3: missing acceptance criteria | `PRD.md:1237,1239` | The PRD's M0 is discovery and design sign-off, and its M1 holds toolchain, CI and Flyway. The plan's M0 items have no PRD acceptance criteria. | Not validated | Team Lead | **Yes** (product scope) |
| M0-R-014 | LOW | UNDETERMINED | Backend config | Privacy hygiene | `application.properties:58` | DEBUG logging for `com.acme.schoolplatform` is set in every profile, including prod. | Not validated | quarkus-implementer | No |
| M0-R-015 | LOW | UNDETERMINED | CI | Supply chain | `.github/workflows/ci.yml:22,23,35,55,60` | Actions are pinned by tag, not by SHA. On the positive side, the workflow has `permissions: contents: read` and uses no secrets. | Not validated | Team Lead | No |
| M0-R-016 | LOW | UNDETERMINED | Backend / Flutter structure | Maintainability | Parent-level `.gitkeep` files next to layered subfolders (`assignments/`, `identity/`, …). Flutter `features/assessments` and `sign_in` exist only as untracked empty directories. | `find`; `git ls-files` | Not validated | quarkus-implementer / flutter-implementer | No |
| M0-R-017 | LOW | UNDETERMINED | Flutter tests | Test adequacy | `frontend/test/widget_test.dart`, `test/core/network/api_client_provider_test.dart` | These are smoke tests only. The base-URL test compares against a localhost default, and there is no `integration_test/`. | Not validated | flutter-implementer | No |
| M0-R-018 | LOW | UNDETERMINED | Contract | N7 (partial); PKCE documentation | `contracts/openapi/school-platform.yaml:954-970` (`/devices`), `:13-14` (bearer only) | `/devices` declares no 401 or 403 responses. There is no `openIdConnect` or `oauth2` scheme documenting PKCE. | Not validated | api-contract-auditor | No |

M0 tracker cross-reference (`docs/reviews/M0-FINDINGS-TRACKER.md`):
- **Re-verified as fixed:** B1, B2, B5 and N5. The schema loads, `/me` has no `X-School-Id`, the contract lint passes, and FK toggles are gone.
- **Tracked in M0-R-012:** B4 and N1–N4. Their statuses are accurate.
- **Still pending as owner decisions:** B3 and the ADR-011, ADR-012 and ADR-013 M1 parts.
- **Not touched:** that history file.

### 5. Change analysis

**Predecessor → checkpoint:** not applicable (CHECKPOINT = NONE). For context, here is root → HEAD.

`git log --oneline 1fd2d79..HEAD`:
```
f637356 M0 fixes
9bc928a master prompt added
b7b0cce commit prompt
```

`git diff --stat 1fd2d79..HEAD`: 91 files, +4101 / -476. Most M0 scaffolding (wrapper, `PlatformEndpointsTest`, platforms) is already in the root commit, so this history does not isolate the milestone.

| Layer | Root → HEAD |
|---|---|
| Migrations / `database/**` | 1 file, +38 / -42 (`database/reference/schema.sql`, B1/N5) |
| Contract + static copy | 2 files, +62 / -28 |
| `backend/**` | 1 file (the static `openapi.yaml` copy) |
| `frontend/**` incl. SDK | 17 files, +40 / -397 (SDK regen: `CurrentUserMembershipsInner` removed, but its replacement `Membership` was never added — M0-R-001) |
| Docs / CI / scripts / .claude | 10 files, +173 / -7, plus `master-prompt.md` (+715) |

**Checkpoint → HEAD:** not applicable. Uncommitted state: `git diff --stat` shows 10 files, +259 / -51 (compose, `application.properties`, status, `CLAUDE.md`, README, `.claude/**`), plus untracked `.claude/agents/*`, `.claude/skills/*`, `docs/architecture/*`, `docs/reviews/`, `docs/archive/` and the 4 SDK Membership files.

### 6. Commands executed

| Command | Where | Exit | Result |
|---|---|---|---|
| `git tag -l 'milestone-*'` | repo | 0 | none |
| `git rev-list --max-parents=0 HEAD` | repo | 0 | `1fd2d79…` |
| `cd backend && ./mvnw -B -ntp test` | working tree | 0 | Tests run: 4, Failures: 0, Errors: 0; BUILD SUCCESS (Dev Services MySQL 8.4) |
| `cd frontend && dart format --output=none --set-exit-if-changed lib test` | working tree | 0 | 7 files, 0 changed |
| `flutter analyze` | working tree | 0 | No issues found |
| `flutter test` | working tree | 0 | +2 All tests passed |
| `scripts/verify-contract-sync.sh` | working tree | 0 | copy matches, SDK hash matches, no validation issues |
| `git worktree add <scratch>/m0-head HEAD` … `git worktree remove` | scratch | 0 / 0 | clean HEAD checkout, removed afterwards |
| `flutter pub get && flutter test` | clean HEAD | 0 / **1** | `membership.dart: No such file or directory`; +1 -2 |
| `dart pub get && dart analyze` (SDK package) | clean HEAD | 0 / **3** | 27 issues, including `Undefined name 'Membership'` (build-diagnostics; also the contract auditor, who got 24) |
| `flutter analyze` (app) | clean HEAD | 0 | passes only because `packages/**` is excluded |
| `docker compose -p m0revhead -f <HEAD compose, container_name removed> --env-file /dev/null up -d mysql` | scratch | 0, then restart loop | entrypoint rejects `MYSQL_USER=root`; `down -v` |
| `docker compose -p m0revwt … up -d --wait mysql redis` | working-tree compose | 0 | both healthy; `down -v` |
| `./mvnw quarkus:dev -Dquarkus.http.port=18081` (scratch copy, `DB_URL` → scratch MySQL) | scratch | started | `/q/health` 200 UP (DB UP), `/q/openapi` 200, `/q/swagger-ui/` 200; process stopped |
| Fresh `mysql:8.4` + `mysql < database/reference/schema.sql` | scratch container | 0 | 46 tables, 119 FKs; container removed |
| `python3 scripts/contract.py check` | working tree | 0 | lint OK |
| `cmp contracts/openapi/school-platform.yaml backend/src/main/resources/META-INF/openapi.yaml` | working tree | 0 | identical |
| `git grep -n 12345678 $(git rev-list --all)` | repo | 0 | hits in `f637356:compose.yaml` |
| `gh run list` | repo | 127 | `gh` not installed |

**NOT VERIFIED**
- **Hosted GitHub Actions run:** `gh` is unavailable and no run evidence exists in the repo.
- **Flyway fresh install and upgrade:** no migrations exist, so this is N/A until M0-05 or M1 V1.
- **Hibernate schema validation:** `schema-management=none`.
- **Chrome window launch, Android and iOS builds:** no emulator or Xcode is available, and the plan item requires them.
- **Flutter integration tests:** none exist.
- **PowerShell `.ps1` scripts:** `pwsh` is not installed.
- **Provenance of every finding:** there is no checkpoint.
- **Per-table collation query:** the database specialist's query failed with ERROR 1054 (wrong column name). Charset/collation pinning is listed under M0-R-012 only from the schema text.

**Rejected findings:** none.

### 7. Recommendations

1. **Run `/remediate-review M0`.** Items that need no approval:
   - M0-R-001: commit the 4 Membership SDK files (verify with a fresh-worktree `flutter test`).
   - M0-R-002: commit the compose fix.
   - M0-R-007: revert the 3307 default.
   - M0-R-005: correct the status claims.
   - M0-R-006: make the sync gate detect an incomplete SDK.
   - M0-R-009 and M0-R-011.

   Items that need owner approval first: M0-R-003 (password rotation and any history rewrite), M0-R-004 (approve the M0-05 re-scope or keep M0 open), M0-R-010 (deny-by-default auth and management port) and M0-R-012 (identity decisions Q-ID-1, Q-ID-2, Q-ID-6).
2. **Commit** the reviewed working-tree changes, so that a future checkpoint reflects the state that was tested.
3. **Tag: not warranted.** Do not create `milestone-m0-complete` while M0-R-001…M0-R-004 are open and the hosted CI run is unverified. Once they are resolved, gate through `/release-readiness M0`, which creates the tag only with owner approval.

## Remediation round 1 — 2026-12-16

Run through `/remediate-review M0`. The mode was subagents, not an Agent Team: the Team Lead relayed all messages.

Agents:
- **Implementers:** `quarkus-implementer` (`backend/**`), `api-contract-auditor` in design mode (`scripts/contract.py`, `.github/workflows/ci.yml`) and `flutter-implementer` (`frontend/**` except the SDK).
- **Reviewers and checks:** `security-reviewer` reviewed the R-010 and R-003 diff, `build-diagnostics` checked the working tree and runtime, and `independent-validator` validated a simulated post-commit clean clone.
- **Team Lead:** the plan, status, open questions and this report.

### Approvals (AskUserQuestion, 2026-12-16)

| Finding | Owner decision |
|---|---|
| M0-R-001 (CRITICAL) | Commit the 4 SDK files and the validated fixes **directly on `main`**. Do not push. |
| M0-R-003 (security) | **Fix forward, no history rewrite.** The owner rotates the weak password wherever it was used. |
| M0-R-004 (policy) | **Re-scope M0-05 to M1** (the new item M1-07). |
| M0-R-010 (security) | **Deny-by-default for `/api/*` now.** Moving health and metrics to the management port is deferred (Q-OPS-1). |

Team Lead engineering decision on R-010, which needed no policy approval: with OIDC disabled in `%test`, Quarkus returns 403 rather than 401 for an unauthenticated request. The test accepts either 401 or 403, and rejects 404 and 2xx. A strict 401 assertion is tracked for M1-01.

### Outcome per finding

| ID | Final status | Files changed (owner) | Regression test / evidence |
|---|---|---|---|
| M0-R-001 | **FIXED** | 4 generated files committed unchanged: `frontend/packages/school_api_client/{doc/Membership.md, lib/src/model/membership.dart, lib/src/model/membership.g.dart, test/membership_test.dart}` (Team Lead; generated by script, not hand-edited) | Clean clone of the commit set: `flutter test` exit 0 (7 passed), SDK `dart analyze --no-fatal-warnings` exit 0. CI regeneration: `generate-api-client.sh` exit 0, `git diff --exit-code` exit 0, no untracked files. |
| M0-R-002 | **FIXED** | `compose.yaml` (the existing working-tree fix, now committed) | Clean clone, `--env-file /dev/null`: `docker compose up -d --wait mysql redis` exit 0, both healthy, `current_user()` = `school_app@%`. |
| M0-R-003 | **FIXED (fix forward)** | `compose.yaml`; the status doc no longer quotes the value | `grep -r 12345678` over the commit set finds only review prose. Pushed history is unchanged by decision. **Password rotation by the owner: NOT VERIFIED.** |
| M0-R-004 | **FIXED (re-scoped, approved)** | `docs/development/IMPLEMENTATION_PLAN.md` (M0-05 ticked as re-scoped; M1-07 added) (Team Lead) | Consistent with the accepted part of ADR-013 (per-milestone split). Validator: FIXED-VERIFIED. |
| M0-R-005 | **FIXED** | `docs/development/IMPLEMENTATION_STATUS.md` (remote, branch and credential claims corrected, with dated notes) (Team Lead) | `git remote -v`, `git branch -a` and `git show HEAD:compose.yaml` match the corrected text. |
| M0-R-006 | **FIXED** | `scripts/contract.py` (FILES manifest + `.g.dart` parts must exist and be git-tracked); `.github/workflows/ci.yml` (SDK `dart analyze --no-fatal-warnings` step) (api-contract-auditor) | Before staging the SDK files, `contract.py check` and `verify-contract-sync.sh` exited 1 and named the 4 untracked files. After staging, exit 0. Validator scratch: deleting `membership.g.dart` gives exit 1; untracking `membership.dart` gives exit 1. SDK analyze with a part file removed: exit 3. |
| M0-R-007 | **FIXED** | `backend/src/main/resources/application.properties:14` (3307 → 3306) (quarkus-implementer) | Validator FIXED-VERIFIED. A local port conflict is handled with `DB_URL`/`MYSQL_PORT` in `.env`. |
| M0-R-008 | **FIXED** | Placeholder tree under `backend/src/main/java/com/acme/schoolplatform/**` realigned to `backend-structure.md` (`git mv` of `.gitkeep` files only), plus test-tree placeholders (quarkus-implementer) | `git diff --cached --name-status`: nothing deleted other than `.gitkeep`; there are 0 `.java` files. Validator FIXED-VERIFIED. |
| M0-R-009 | **FIXED** | `backend/src/test/java/.../platform/PlatformEndpointsTest.java` (quarkus-implementer) | Asserts "Database connections health check" is UP. Structural comparison of the served `/q/openapi` (version, `info.version`, method+path+operationId set, schema names) via `jackson-dataformat-yaml`. 4/4 pass. |
| M0-R-010 | **FIXED (partial by approval)** | `application.properties:50-51` (`quarkus.http.auth.permission.api.paths=/api/*`, `policy=authenticated`, all profiles); new `backend/src/test/java/.../security/ApiDenyByDefaultTest.java` (quarkus-implementer) | Before: `GET /api/v1/me` returned 404 (test red). After: 403 (test green). `/q/health` and `/q/openapi` stay 200. Dev mode: `/api/v1/me` 403. Security review found no issues. The management-port move is **DEFERRED** (Q-OPS-1), and strict 401 to M1-01. |
| M0-R-011 | **FIXED** | `frontend/lib/core/config/app_config.dart` (`resolveApiBaseUrl`, `MissingApiBaseUrlException`), `lib/core/network/api_client_provider.dart` (`apiBaseUrlProvider`), `lib/main.dart`, `lib/features/welcome/presentation/welcome_screen.dart` (flutter-implementer) | `resolve('', isWeb: false, isDebug: true)` now throws; before, it returned localhost. `flutter build web --dart-define=API_BASE_URL=…` exit 0. |
| M0-R-012 | **NEEDS OWNER DECISION** | none | Blocked on Q-ID-1, Q-ID-2 and Q-ID-6 (ADR-011, ADR-012, and the M1 parts of ADR-013). Executed in M1-07. |
| M0-R-013 | **NEEDS OWNER DECISION** | `docs/product/OPEN_QUESTIONS.md` (Q-PLAN-1 added) (Team Lead) | The plan's numbering is the proposed authoritative default. |
| M0-R-014 | **FIXED** | `application.properties:63-65` (INFO base; DEBUG only in `%dev` and `%test`) (quarkus-implementer) | Validator and security review confirmed. |
| M0-R-015 | **FIXED** | `.github/workflows/ci.yml` (all `uses:` pinned to SHAs with version comments) (api-contract-auditor) | Validator `git ls-remote`: checkout v4.4.0 `11d5960a…`, setup-java v4.9.1 `cf277c60…`, setup-python v5.6.0 `a26af69b…`, flutter-action v2.24.0 `65e58227…`, all matching. |
| M0-R-016 | **FIXED** (backend); Flutter part **REJECTED on recheck** | Backend part done with M0-R-008 | `git ls-files frontend/lib/features` shows `assessments/.gitkeep` and `sign_in/.gitkeep` already tracked. The round-1 claim of "untracked empty directories" did not reproduce. |
| M0-R-017 | **FIXED** (integration tests deferred) | New `frontend/test/core/config/app_config_test.dart` (5 tests); `test/core/network/api_client_provider_test.dart` uses a non-localhost override; `test/widget_test.dart` (flutter-implementer) | `flutter test`: 7 passed. `integration_test/` is deferred to M1-06. |
| M0-R-018 | **DEFERRED** | none | Per the existing N7 decision, error responses are added per feature slice. The OIDC/PKCE security scheme comes with M1-01. |

New LOW follow-ups from the security review (not validated, deferred to M1-04):
- **M0-R-019:** `ApiDenyByDefaultTest` checks only one path depth. Add checks for `/api` itself, a deep path and a POST.
- **M0-R-020:** deny-by-default covers only `/api/*`. When Q-OPS-1 is resolved, consider denying `/*` by default and permitting only named `/q/*` paths.

### Commands (remediation round)

| Command | Where | Exit | Result |
|---|---|---|---|
| `./mvnw -B -ntp test` (before R-010 config) | working tree | 1 | 6 tests, 1 failure (404, expected rejection): proves the regression test |
| `./mvnw -B -ntp test` (final) | working tree, and validator's clean clone | 0 / 0 | 6 tests, 0 failures (PlatformEndpointsTest 4, ApiDenyByDefaultTest 2) |
| `python3 scripts/contract.py check` (SDK files untracked) | working tree | 1 | names the 4 Membership files |
| `git add` of the 4 SDK files, then `contract.py check` | working tree | 0 | all OK, including "present and tracked by git" |
| `dart format --output=none --set-exit-if-changed lib test` | working tree / clean clone | 0 / 0 | 0 changed |
| `flutter analyze` | working tree / clean clone | 0 / 0 | No issues |
| `flutter test` | working tree / clean clone | 0 / 0 | 7 passed |
| `flutter test --dart-define=API_BASE_URL=https://staging.example.invalid/api/v1` | working tree | 0 | 7 passed |
| SDK `dart pub get && dart analyze --no-fatal-warnings` | clean clone | 0 | warnings and infos only |
| `scripts/verify-contract-sync.sh` | working tree / clean clone | 0 / 0 | lint, copy, hash and SDK-completeness checks OK; no validation issues |
| `scripts/generate-api-client.sh` + `git diff --exit-code` + untracked check | clean clone | 0 / 0 / empty | regeneration is byte-identical |
| `docker compose up -d --wait mysql redis` (committed compose, `--env-file /dev/null`, isolated project) | clean clone / scratch | 0 | healthy; `down -v` exit 0 |
| `./mvnw quarkus:dev` against scratch MySQL | scratch copy | started | `/q/health` 200 (DB UP), `/q/openapi` 200, `/q/swagger-ui/` 200, `/api/v1/me` 403 |
| `flutter build web` with / without `API_BASE_URL` | working tree | 0 / 0 | a release bundle without the define fails at startup by design, so deployments must pass it |
| `git ls-remote` for the 4 pinned actions | validator | 0 | SHAs match the tags |

### NOT VERIFIED after remediation
- **Hosted GitHub Actions run:** `gh` is not installed, and the commit is not pushed (push not requested).
- **Strict 401 under prod OIDC:** needs an IdP (M1-01).
- **Owner rotation of the weak password.**
- **Chrome launch and Android/iOS builds:** unchanged since round 1.
- **PowerShell scripts.**
- **Flyway fresh and upgrade:** none exist (re-scoped to M1-07).

### Recommendation
- No CRITICAL or HIGH finding remains OPEN. R-012 and R-013 await owner decisions and do not block M0 now that M0-05 is re-scoped. The deferred items are recorded above.
- M0 is a candidate for `/release-readiness M0`.
- Before the tag, the remediation commit should be pushed and the hosted CI run should be green; push only when the owner asks.
- This skill does not create a tag.
