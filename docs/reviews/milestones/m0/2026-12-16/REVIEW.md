# M0 Milestone Review — 2026-12-16

Written by `/review-milestone M0`. This file is read-only after creation. Fixes are recorded in [`REMEDIATION.md`](REMEDIATION.md) in this folder.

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
