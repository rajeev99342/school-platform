# Build Diagnostics Log

| Issue ID | Date | Severity | Component | Error | Root cause | Responsible agent | Fix | Verification | Status |
|---|---|---|---|---|---|---|---|---|---|

## Checkpoint 2026-12-17: M1-01 Keycloak OIDC (ADR-014), uncommitted working tree

Result: PASS, no new issues (no BD ID assigned).
- Backend `./mvnw -B -ntp clean test`: exit 0, 28 tests, 0 failures/errors/skips (OidcTokenValidationTest 13, OidcIssuerStartupCheckTest 5, TokenRedactingLogFilterTest 4, ApiDenyByDefaultTest 2, PlatformEndpointsTest 4).
- `./mvnw -B -ntp package -DskipTests`: exit 0.
- Dev mode against Compose MySQL and Keycloak (26.8.1): started with no ERROR or WARN; `/q/health` UP (DB UP); `/api/**` returns 401 with no token, a forged token, or a query-parameter token; tokens are redacted (`[REDACTED-JWT]`) in OIDC warnings and the access log; leak grep 0 matches.
- Packaged jar in prod profile fails fast on an http issuer (`OidcIssuerStartupCheck`) and on a missing `OIDC_AUTH_SERVER_URL`.
- `docker compose config`: exit 0; keycloak, mysql and redis healthy, bound to 127.0.0.1.
- `check-keycloak-realm.py`: exit 0. `verify-contract-sync.sh`: exit 0.
- Frontend pub get, format, analyze, test: all exit 0 (7 tests).
- Flyway unchanged (`migrate-at-start` defaults to false, no migrations), pending M1-07.
- Not covered by this checkpoint: a full flow with a real Keycloak token (direct grants disabled by design); covered here by WireMock tests. The quarkus-implementer separately ran a scripted Authorization Code + PKCE login against the Compose Keycloak (claims only), and the packaged dev-profile app returned 404 (authenticated) for that real token.
- P3 note: `.env` cannot be shell-sourced because of the unquoted `&` in `DB_URL`; Compose is unaffected.

## Checkpoint 2026-12-17 (cycle 2): M1-01 after validator defects D1, D2, D3, D5

Result: PASS (rerun by independent-validator). `OidcIssuerStartupCheck` was replaced by `OidcStartupCheck` (also requires the audience outside dev/test). `./mvnw -B -ntp clean package`: exit 0, 35 tests. Prod jar exits 1 without issuer, without or with blank audience, and with an http issuer. Realm lint exit 0; mutated realms exit 1. `verify-contract-sync.sh` exit 0. Frontend format/analyze/test exit 0 (7 tests).


## Checkpoint 2026-12-17: M1-07 identity/tenancy schema (ADR-015), uncommitted working tree on 787c49b

Result: PASS, no new issues (no BD ID assigned). Run in an isolated scratch copy so it would not disturb the owner's running dev mode.
- Backend `./mvnw -B -ntp clean test`: exit 0, 77 tests, 0 failures/errors/skips (new: FlywayMigrationTest 4, IdentitySchemaConstraintsTest 24, MeMembershipQueryTest 3, FlywayLocationsConfigTest 11). WARNs only from the Testcontainers reuse notice and expected OIDC negative-test rejections (token redacted).
- `./mvnw -B -ntp package -DskipTests`: exit 0.
- Dev mode against a fresh scratch MySQL 8.4 container (not the Compose DB): Flyway applied V1, V2 and the repeatable dev seed (3 migrations, success); 3 schools and 6 synthetic users seeded; `/q/health` UP (DB UP); no ERROR or WARN; Hibernate `validate` started cleanly with zero entities. Restart: "Schema is up to date. No migration necessary." Scratch container removed.
- Migrations contain no `SET FOREIGN_KEY_CHECKS` (one comment only).
- Packaged app: build-time Flyway locations = `db/migration`; the recorded migration list contains only V1 and V2; `db/dev-seed` appears only under `%dev`.
- `verify-contract-sync.sh`: exit 0. `check-keycloak-realm.py`: exit 0.
- Frontend pub get, format, analyze, test: all exit 0 (7 tests).
- P3 note: `R__dev_seed.sql` is bundled in the prod jar as a resource but is not on the prod Flyway path.

## Checkpoint 2026-12-17: M1-02 global user mapping from OIDC (iss, sub), uncommitted working tree

Result: PASS, no new issues (no BD ID assigned).
- Backend `./mvnw -B -ntp clean package`: exit 0, 120 tests, 0 failures/errors/skips (new: CurrentUserMappingTest 14, ResolveCurrentUserTest 7, OidcIdentityTest 15, ActiveUserRequestFilterTest 1; OidcStartupCheckTest now 14). Dev Services MySQL 8.4: Flyway applied V1 and V2; Hibernate `validate` passed with UserEntity (no schema-validation errors). WARNs only from the Testcontainers reuse notice and expected OIDC negative-test rejections (token redacted). A first run failed with `Port already bound: 8081` because another agent's test run overlapped; the rerun passed.
- Dev mode against Compose MySQL (3307) and Keycloak: Flyway "Schema is up to date"; started with no ERROR or WARN; `/q/health` UP (DB UP); `GET /api/v1/me` returns 401 with no token or a forged token.
- Packaged jar in prod profile without `OIDC_ISSUER` exits 1: "quarkus.oidc.token.issuer (OIDC_ISSUER) must be set outside the dev and test profiles".
- `verify-contract-sync.sh`: exit 0. Frontend format, analyze, test: all exit 0 (7 tests).
- P3 notes: new deprecated-API compiler note in ResolveCurrentUserTest; test runs that overlap collide on the fixed test port 8081 (consider `%test.quarkus.http.test-port=0`).

## Checkpoint 2026-12-17: M1-03 school membership, role and permission resolution, uncommitted working tree

Result: PASS, no new issues (no BD ID assigned).
- Backend `./mvnw -B -ntp clean package`: exit 0, 219 tests, 0 failures/errors/skips (new: RoleAssignmentPolicyTest 43, RolePermissionsTest 17, SchoolAccessResolverTest 14, SchoolAccessMappingTest 8, SchoolAccessTest 4; IdentitySchemaConstraintsTest now 36, FlywayMigrationTest now 5). Dev Services MySQL 8.4: Flyway applied V1, V2 and V3; Hibernate `validate` passed with SchoolMembershipEntity, MembershipRoleEntity and PlatformAdminEntity. `%test.quarkus.http.test-port=0` is in effect (random test port), which resolves the M1-02 port-8081 collision note. WARNs only from the Testcontainers reuse notice, expected OIDC negative-test rejections (token redacted) and `ResolveSchoolAccess` "Ignored N unknown school role code(s)" from tests.
- Dev mode against Compose MySQL (3307) and Keycloak: Flyway applied V3 to the existing V2 + seed database ("Successfully applied 1 migration ... now at version v3"); started with no ERROR; `/q/health` UP (DB UP); `GET /api/v1/me` returns 401 with no token or a forged token; JWT leak grep 0 matches.
- `verify-contract-sync.sh`: exit 0. Frontend format, analyze, test: all exit 0 (7 tests).
- P3 note: a test-sources deprecated-API compiler note remains (javac now attributes it to PlatformEndpointsTest).

## Checkpoint 2026-12-17: M1-05 GET /me, memberships and school switching (ADR-020), uncommitted working tree

Result: PASS, with one new P3 issue (BD-001).
- `scripts/verify-contract-sync.sh`: exit 0 (contract `info.version` 1.1.0; static copy and SDK hash match).
- Backend `./mvnw -B -ntp test` (incremental): exit 0, 282 tests, 0 failures/errors/skips (new or changed: CurrentUserResourceTest 19, GetCurrentUserTest 1, MeMembershipQueryTest 5, SchoolContextExemptionsTest 7). Dev Services MySQL 8.4: Flyway validated and applied V1 to V3; Hibernate `validate` passed (the `/me` read adds no entities).
- Frontend `dart format --output=none --set-exit-if-changed lib test`, `flutter analyze`, `flutter test`: all exit 0 (23 tests). SDK `dart analyze --no-fatal-warnings`: exit 0 (3 warnings in generated code); SDK `dart test`: exit 0 (522 tests).
- Environment note: `dart` and `flutter` are not on PATH in non-interactive shells (only set in `~/.bashrc`); run with `PATH=/home/waralgorithm/flutter/bin:$PATH`.
- Not run in this checkpoint: `clean` build, dev-mode probe against Compose MySQL and Keycloak.

| Issue ID | Date | Severity | Component | Error | Root cause | Responsible agent | Fix | Verification | Status |
|---|---|---|---|---|---|---|---|---|---|
| BD-001 | 2026-12-17 | P3 | API_CONTRACT / BACKEND | Contract `Unauthorized` (401) declares an `application/problem+json` body; the OIDC 401 has no body (`WWW-Authenticate` only). | Confirmed by code reading: no 401 problem mapper; tests assert status and header only. Carried from the M1-02 follow-up. | quarkus-implementer (Team Lead decision: match the contract, add the body); api-contract-auditor (contract) | Contract: `UNAUTHENTICATED` added to `Problem.code` and `Unauthorized` (fixed body, `WWW-Authenticate` header declared). Backend: `UnauthenticatedProblem`, `ApiUnauthenticatedChallenge` (decorator on `HttpAuthenticationMechanism.sendChallenge`) and `ApiUnauthenticatedResponseFilter` (401s raised inside JAX-RS); shared test helper `UnauthenticatedResponses`. | `./mvnw -B -ntp clean test` exit 0, 285 tests; `verify-contract-sync.sh` exit 0; independent-validator runtime probe: no token, junk token and `POST /api/v1/students` all give the same problem+json 401 with `WWW-Authenticate: Bearer` and `no-store`; `/q/health` unchanged | FIXED |

## Checkpoint 2026-12-17: M1-06 Flutter sign-in, school switcher, role-aware shell (ADR-021/022/023), uncommitted working tree

Result: PASS for everything that could run; Android build BLOCKED (BD-002).
- `scripts/verify-contract-sync.sh`: exit 0. `python3 scripts/check-keycloak-realm.py`: exit 0; `--self-test`: exit 0 (10 negative cases).
- Frontend `dart format --output=none --set-exit-if-changed lib test`, `flutter analyze`, `flutter test`: exit 0, 135 tests. `flutter build web --release` with the five example dart-defines: exit 0.
- Backend `./mvnw -B -ntp test`: exit 0, 286 tests (no regression from the realm change).
- Runtime: dev mode against Compose (Flyway up to date); CORS preflight `OPTIONS /api/v1/me` from `http://localhost:3000` with `authorization,x-school-id`: 200 with `access-control-allow-origin`; from `http://evil.example`: 403. Recreated Keycloak realm live (`offline_access` supported, S256, end-session endpoint).
- Dependencies: `oidc` 5.0.2 family and its usual transitive packages; all hosted on pub.dev with sha256 pins, no git dependencies.
- P3 note (not logged as an issue): dev CORS sends `access-control-allow-credentials: true`; bearer-only app could set it to false.

| Issue ID | Date | Severity | Component | Error | Root cause | Responsible agent | Fix | Verification | Status |
|---|---|---|---|---|---|---|---|---|---|
| BD-002 | 2026-12-17 | P3 | FRONTEND / CI_CD | Android (`flutter build apk --debug`) and iOS builds not run for M1-06 | No Android SDK on the diagnostics host; iOS needs macOS | flutter-implementer / Team Lead | Build on a machine or CI runner with the Android SDK (and macOS for iOS); also check the emulator issuer hostname (`10.0.2.2` vs `localhost` in `iss`) | — | BLOCKED |

## Checkpoint 2026-12-18: M2-01 School and campus profile (ADR-027), commit 5a916cb

Result: PASS, no new issues.
- `./mvnw -B -ntp clean compile`: exit 0. `./mvnw -B -ntp test`: exit 0, 632 tests.
- Flyway on a throwaway MySQL 8.4.13: fresh install V1 to V5 and `validate` exit 0; upgrade from V3 with synthetic schools (NULL board backfilled to CBSE) exit 0; fresh and upgraded schemas identical (`mysqldump --no-data` diff); constraint probes rejected each bad write; dev seed applies on V5.
- Hibernate `validate` passes in tests and in the packaged jar; negative control (empty DB, no migrate) fails with `missing table [campuses]`.
- Packaged jar starts; `/q/health` 200 (DB UP), `/q/openapi` 200, unauthenticated `GET /api/v1/school-profile` 401.
- `scripts/verify-contract-sync.sh`: exit 0. Frontend format, analyze, test: exit 0 (243 tests).

## Checkpoint 2026-12-18: M2-01a Platform school create/edit (ADR-028), commit 57081cb

Result: PASS, no new issues.
- `./mvnw -B -ntp clean compile`: exit 0. `./mvnw -B -ntp test`: exit 0, 791 tests. `package`: exit 0.
- Packaged jar (prod profile, Hibernate validate) on a throwaway MySQL 8.4.13: Flyway V1 to V5 fresh install OK; validate passes with `SchoolEntity` id IDENTITY; negative control (empty DB, no migrate) fails with `missing table [campuses]`.
- Unauthenticated `GET /api/v1/platform/schools`: 401. `/q/health`: 200 (DB UP). `/q/openapi`: 200.
- Real Keycloak, `dev.platform.admin` via PKCE + phone OTP: create 201, list 200, PATCH 200, stale PATCH 409 `VERSION_CONFLICT`, audit rows written.
- `scripts/verify-contract-sync.sh`: exit 0. Frontend format, analyze, test: exit 0 (299 tests).
- P3 note (pre-existing): the prod jar contains `db/dev-seed/R__dev_seed.sql` as a classpath resource; Flyway does not apply it in prod.

## Checkpoint 2026-12-19: M2-01b Permanent school code (ADR-029), commit ceef543

Result: PASS, no new issues.
- `./mvnw -B -ntp test`: exit 0, 950 tests. `package -DskipTests`: exit 0 (the earlier `target/quarkus-app` was stale and was rebuilt first).
- Throwaway MySQL 8.4: Flyway fresh install V1 to V6 exit 0. Upgrade V5 to V6 applied as the same SQL through the `mysql` CLI (Flyway target overrides were ignored by the prod jar); upgraded and fresh schemas identical.
- `ck_schools_final_code` probes: a finalized good code accepted; finalized `TMP-…`, lower case, too short, `--`, a leading `-` and `_` rejected (3819); unfinalized temporary or legacy codes accepted; `uq_schools_code` is case-insensitive (1062).
- Prod-profile jar with Hibernate `validate`: starts in 3.6 s, no WARN or ERROR lines; `/q/health` 200 (DB UP); unauthenticated `POST /api/v1/school/code-finalization` 401. A local OIDC discovery stub was used with production OIDC checks disabled, so real-token paths were not exercised here (covered by tests).
- Note: `FLYWAY_MIGRATE_AT_START` defaults to false in prod; a deployment must set it deliberately.

## Checkpoint 2026-12-19: M2-02 Academic structure (ADR-030), commit ac33d5e

Result: PASS, no new defects (one P3 process note).
- `./mvnw -B -ntp clean compile`: exit 0. `./mvnw -B -ntp test` (Team Lead): exit 0, 1161 tests. `package -DskipTests`: exit 0.
- Throwaway MySQL 8.4.13 with the Flyway 11 CLI: fresh install V1 to V7 and `validate` exit 0. Upgrade: `migrate -target=6`, synthetic schools and campuses, then `migrate` applied V7 (exit 0). Fresh, upgraded and jar-migrated schemas identical (`mysqldump --no-data` diff).
- V7 probes (29/29 as expected): a second current year in a school 1062; duplicate grade code, grade display_order, subject code and case-insensitive section name 1062; `ends_on <= starts_on`, lower-case status or code, current+ARCHIVED, display_order 1000 and capacity 0 rejected 3819; a section using another school's year, campus or grade (and moving a section to another school) rejected 1452; deleting a referenced year, grade or school 1451. The same codes and names in another school are accepted.
- Prod-profile jar with Hibernate `validate` (override) on an empty DB: migrates V1 to V7, starts in 2.8 s, no WARN or ERROR lines; negative control (no migrate) fails with `missing table [academic_years]`.
- `/q/health` 200 (DB UP), `/q/openapi` 200 (1.5.0); unauthenticated `GET /api/v1/academic-years`, `/grade-levels`, `/sections`, `/subjects` all 401. OIDC production checks were disabled for this run (local Keycloak discovery), so real-token paths were covered by tests only.
- BD2-01 (P3, process): the Team Lead's S2-01 fix (subject `description` audited as "changed" only) landed in the working tree during this run; the packaged jar included it. **RESOLVED:** the full backend suite was rerun after the fix before it was committed (see IMPLEMENTATION_STATUS.md, M2-02).
