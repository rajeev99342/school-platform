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
docker compose up -d mysql redis
docker compose ps
```

MySQL listens on `localhost:3306`; Redis listens on `localhost:6379`. Credentials are development-only values from `.env.example`. Do not use them outside local development.

**Port already in use?** If a host MySQL already owns 3306, set `MYSQL_PORT=3307` in `.env` and point the backend at it, e.g. `export DB_URL='jdbc:mysql://localhost:3307/school_platform?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC'` before `./mvnw quarkus:dev`. If 8080 is taken, add `-Dquarkus.http.port=8081` and pass the matching `API_BASE_URL` to Flutter. Quarkus reads `.env` only from its working directory (`backend/`), not the repository root.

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

The local dev profile has OIDC disabled only to let the initial shell start before an identity provider is configured. Do not expose this profile or deploy it. The production profile requires OIDC environment settings.

## 6. Run Flutter

For browser:

```bash
cd frontend
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8080/api/v1
```

For Android emulator:

```bash
cd frontend
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8080/api/v1
```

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
