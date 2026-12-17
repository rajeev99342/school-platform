# Local Development Setup

This repository is a Claude Code-ready monorepo. Open Claude Code from this repository root so it can see the PRD, canonical contract, backend and Flutter projects together.

## Prerequisites

- Git
- JDK 21
- No global Maven needed: use the committed wrapper `backend/mvnw` (pins Maven 3.9.12)
- Flutter stable 3.50.x (Dart 3.14.x)
- Docker Engine/Desktop with Docker Compose v2
- Claude Code CLI and an authenticated Anthropic account. Install from the official [Claude Code setup guide](https://code.claude.com/docs/en/setup).
- Python 3 with PyYAML 6.x (`pip install pyyaml`); `scripts/contract.py` uses it to lint the contract for OAS 3.1-only constructs
- OpenAPI Generator CLI 7.28.0, or Docker to run the pinned generator image

The API contract uses OpenAPI 3.0.3 so the pinned Dart generator uses its stable 3.0 parsing path. The exact versions are pinned in `docs/development/TOOL_VERSIONS.md` and CI. Re-check official patch/security updates before production use.


## Install Claude Code

Claude Code is the part that reads this repository and edits files. A normal Claude chat without a connected coding environment cannot directly run the local setup scripts.

- Linux / macOS / WSL: `curl -fsSL https://claude.ai/install.sh | bash`
- Windows PowerShell: `irm https://claude.ai/install.ps1 | iex`

Open a new terminal and verify with `claude --version`, then run `claude doctor`. On native Windows, Git for Windows is recommended so Claude Code can use Bash; PowerShell is also supported.

## 1. Clone/unzip and configure environment

```bash
cp .env.example .env
```

On Windows PowerShell use `Copy-Item .env.example .env`.

## 2. Start local infrastructure

```bash
docker compose up -d --wait mysql redis keycloak
docker compose ps
```

MySQL listens on `localhost:3307` (host port 3307 by default, owner decision 2026-12-17, so it never clashes with a host MySQL on 3306; inside Docker it is still 3306); Redis listens on `localhost:6379`; Keycloak listens on `localhost:8180` (all bound to `127.0.0.1` only). Credentials are development-only values from `.env.example`. Do not use them outside local development.

**Port already in use?** To use a different MySQL host port, set `MYSQL_PORT` and the port in `DB_URL` together in `.env`. If 8080 is taken, add `-Dquarkus.http.port=8081` and pass the matching `API_BASE_URL` to Flutter. Quarkus reads `.env` only from its working directory (`backend/`), not the repository root.

## 3. One-command setup (optional)

After installing prerequisites, you can run `scripts/bootstrap-local.sh` (Linux/macOS) or `scripts/bootstrap-local.ps1` (Windows PowerShell). It starts MySQL/Redis, synchronizes OpenAPI, generates the Dart SDK, creates Flutter Android/iOS/Web platform folders and resolves dependencies.

If you prefer manual setup, continue below.

## 4. Synchronize API contract and generate Flutter client

```bash
scripts/sync-openapi.sh
scripts/generate-api-client.sh
scripts/bootstrap-flutter.sh
```

PowerShell equivalents are `scripts/sync-openapi.ps1`, `scripts/generate-api-client.ps1` and `scripts/bootstrap-flutter.ps1`. The Flutter bootstrap creates the Android/iOS/Web host platform directories with `flutter create --platforms=android,ios,web .` when missing and runs `flutter pub get`.

## 5. Run Quarkus

```bash
cd backend
./mvnw quarkus:dev
```

- Health: `http://localhost:8080/q/health`
- Static OpenAPI: `http://localhost:8080/q/openapi`
- Swagger UI: `http://localhost:8080/q/swagger-ui`

Authentication is always on, including in dev (ADR-014). Dev validates bearer tokens against the Compose Keycloak (`http://localhost:8180/realms/school-platform`, audience `school-platform-api`). Every `/api/**` request without a valid access token gets 401. Tests do not need Keycloak: they use the in-JVM OIDC WireMock server. Production and any non-dev/test profile refuse to start unless `OIDC_AUTH_SERVER_URL` (https), `OIDC_AUDIENCE` and `OIDC_ISSUER` (https, the exact `iss` value of access tokens) are set. Dev defaults `OIDC_ISSUER` to the Compose realm URL. The issuer is part of each user's identity (`users.oidc_issuer`, M1-02), so changing the Keycloak hostname or `KC_HOSTNAME` would create new, unlinked users: keep it stable.

### Local Keycloak (ADR-014)

- Realm `school-platform` is imported from `infra/keycloak/realm-school-platform.json` on every start (no data volume; changes made in the Admin Console are lost on restart). Validate edits with `python3 scripts/check-keycloak-realm.py`.
- Admin Console: `http://localhost:8180/admin/` with `KC_BOOTSTRAP_ADMIN_USERNAME` / `KC_BOOTSTRAP_ADMIN_PASSWORD` from `.env`.
- Synthetic dev users (no passwords; phone numbers `+919999900001` … `+919999900006` in this order; fixed `sub` UUIDs `6f1c2a7e-0000-4000-8000-00000000000{1..6}`): `dev.platform.admin`, `dev.school.admin`, `dev.teacher`, `dev.parent`, `dev.teacher.parent`, `dev.no.membership`. No IdP roles: roles are application-owned (ADR-011).
- **Interface for the Flutter sign-in (M1-06):** issuer `http://localhost:8180/realms/school-platform`; public client `school-platform-app`; Authorization Code + PKCE `S256` only; redirect URIs `http://localhost:3000/auth/callback` (run Flutter web with `--web-port=3000`) and `com.acme.schoolplatform:/oauth2redirect`; post-logout `http://localhost:3000/` and `com.acme.schoolplatform:/logout`. Password (direct) grants are disabled, so there is no command-line token shortcut.
- Android emulator or device: run `adb reverse tcp:8180 tcp:8180` and `adb reverse tcp:8080 tcp:8080` so the issuer stays `localhost`.
- **Sign-in is phone number + SMS OTP (ADR-025, M1-08).** Enter a dev number (for example `9999900003` for `dev.teacher`), then read the code from `docker compose logs keycloak | grep "DEV SMS"`. No SMS is ever sent locally: the dev `log` sender only writes to the container log. Any other well-formed Indian mobile number creates a bare account with no school data. `.env` needs `KC_OTP_HMAC_KEY` (see `.env.example`).
- Keycloak is a locally built image with the extension (`keycloak-extensions/sms-otp/`). After changing the extension or the realm: `docker compose build keycloak && docker compose up -d --force-recreate keycloak`. Extension tests: `backend/mvnw -B -ntp -f keycloak-extensions/sms-otp/pom.xml verify` (needs Docker for the integration test).
- `.env` cannot be shell-sourced as-is (the unquoted `&` in `DB_URL`); quote that value if you `source` it.

## 6. Run Flutter

For browser:

```bash
cd frontend
flutter run -d chrome --web-port=3000 --dart-define-from-file=config/local.web.json
```

The environment files live in `frontend/config/` (see its README): `local.web.json`, `local.mobile.json`, and the production templates `prod.web.example.json` / `prod.mobile.example.json`. Backend production variables are listed in `.env.prod.example` (names only; real values come from the host's secret store). PRD §22.2.1.

Port 3000 is required: it must match the realm's exact redirect URIs. In debug web builds the sign-in settings default to issuer `http://localhost:8180/realms/school-platform`, client `school-platform-app`, redirect `http://localhost:3000/auth/callback` and post-logout `http://localhost:3000/`. Dev users and passwords are in `infra/keycloak/realm-school-platform.json` (synthetic only).

For Android emulator:

```bash
adb reverse tcp:8080 tcp:8080 && adb reverse tcp:8180 tcp:8180
cd frontend
flutter run --dart-define-from-file=config/local.mobile.json
```

Mobile and release builds must pass all four `OIDC_*` values; release builds require `https` for the issuer and the API. Phones stay signed in for up to 30 days (ADR-023); the web keeps short sessions.

**After changing the realm file**, re-import it: the Compose Keycloak keeps no data volume, so `docker compose up -d --force-recreate --wait keycloak` reloads it (dev sessions are lost). Then run `python3 scripts/check-keycloak-realm.py` (and `--self-test`).

For a physical phone, replace the hostname with the developer machine's LAN IP; keep phone and computer on the same trusted network.

## 7. Open Claude Code

From the repository root:

```bash
claude
```

In the first session, run `/context` to confirm `CLAUDE.md` is loaded. Then paste the first-session prompt from `docs/development/FIRST_CLAUDE_SESSION.md`.

Do not start Claude from only `backend/` or `frontend/`: launch it at the monorepo root so it has both codebases and their shared contract in context.

## 8. Daily checks

```bash
scripts/verify-contract-sync.sh
cd backend && ./mvnw test   # Docker must be running (Dev Services MySQL)
cd ../frontend && dart format --output=none --set-exit-if-changed lib test && flutter analyze && flutter test
```
