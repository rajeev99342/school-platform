# Implementation Status

**Current phase:** M0 complete except M0-05 (intentionally deferred to per-milestone migrations), and M0-07's first hosted CI run.
**Application code status:** Foundation only. No school business workflows are implemented.

| ID | Status | Notes |
|---|---|---|
| M0-01 | Done (local) | Toolchain verified (see below). Maven Wrapper 3.3.4 added in `backend/`, pinning Maven 3.9.12 with `distributionSha256Sum`. The SHA-512 was cross-checked against Apache's published checksum. CI uses `./mvnw`. |
| M0-02 | Done | Quarkus 3.40.2.1 boots in dev mode against Compose MySQL. `/q/health` returns UP (including the DB check), `/q/openapi` returns 200 and serves the static contract, `/q/swagger-ui/` returns 200. `PlatformEndpointsTest` (4 tests) asserts this using Dev Services MySQL 8.4. |
| M0-03 | Done | Android/iOS/Web platform folders created (`--org com.acme.schoolplatform`). Format, analyze and test are all clean. `flutter build web` succeeds. The web dev server was started and served `index.html`. Chrome 159 is detected; an interactive Chrome window was **not** opened, and Android/iOS builds were **not** run (no emulator or Xcode in this environment). |
| M0-04 | Done | `mysql:8.4` (8.4.13, utf8mb4/utf8mb4_0900_ai_ci) and `redis:7-alpine` report healthy via `docker compose up -d --wait`. Health checks and `.env.example` already existed. |
| M0-05 | Reviewed, not converted | `database/reference/schema.sql` fails on MySQL 8.4 (`ERROR 1071` at the `file_assets` unique key; 17/46 tables created). Feasibility and the migration plan are in `docs/architecture/m0-contract-schema-review.md`. Proposal: create migrations per milestone, starting with `V1__identity_tenancy.sql` in M1 once Q-ID-1/Q-ID-2 are decided. Flyway stays disabled. |
| M0-06 | Done | `/q/openapi` serves the canonical contract. Byte-equality is enforced by `contract.py check` and by `PlatformEndpointsTest`. The Dart SDK is generated with OpenAPI Generator 7.28.0 (Docker), including the `built_value` `.g.dart` files, and is committed. Regeneration was verified to be byte-identical. |
| M0-07 | Done (local), hosted run pending | `.github/workflows/ci.yml` has three jobs: `backend` (`./mvnw test`), `frontend` (format, analyze, test against the committed SDK), and `contract` (verify sync, regenerate SDK, fail on any diff). It has not run on GitHub yet because the repository has no remote. |

## Changes made in M0

- `git init`; the baseline starter was committed on `main`. M0 work is on branch `m0-foundation`.
- **Backend:**
  - Added the Maven Wrapper.
  - `quarkus-junit5` → `quarkus-junit` (relocated artifact).
  - Removed the hard-coded `root`/`12345678` datasource default. Dev defaults now match `.env.example`, test uses Dev Services, and prod has no defaults.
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
- GitHub-hosted CI (no remote).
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
