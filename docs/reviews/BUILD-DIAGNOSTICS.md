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

