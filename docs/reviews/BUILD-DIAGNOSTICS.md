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
