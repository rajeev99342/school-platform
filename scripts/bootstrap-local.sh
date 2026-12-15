#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
fail() { echo "ERROR: $1" >&2; exit 2; }
command -v python3 >/dev/null 2>&1 || fail "Python 3 is required for contract sync scripts."
command -v java >/dev/null 2>&1 || fail "Install JDK 21."
java -version 2>&1 | grep -q 'version "21' || fail "JDK 21 is required; check java -version."
command -v flutter >/dev/null 2>&1 || fail "Install Flutter stable 3.50.x and run flutter doctor."
command -v docker >/dev/null 2>&1 || fail "Install Docker with Docker Compose v2."

cd "$ROOT"
if [[ ! -f .env ]]; then cp .env.example .env; echo 'Created .env from .env.example.'; fi
docker compose up -d mysql redis
python3 scripts/contract.py sync

if ! command -v openapi-generator-cli >/dev/null 2>&1; then
  echo 'OpenAPI Generator CLI not found; using the pinned Docker image.'
fi
scripts/generate-api-client.sh
scripts/bootstrap-flutter.sh

echo
printf 'Local setup foundations are ready. Start backend: (cd backend && ./mvnw quarkus:dev)
'
printf 'Start Flutter web: (cd frontend && flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8080/api/v1)
'
echo 'OIDC is disabled only in local dev/test until an identity provider is configured. Do not expose this mode.'
