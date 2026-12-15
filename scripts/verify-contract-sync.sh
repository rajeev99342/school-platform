#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
python3 "$ROOT/scripts/contract.py" check
if command -v openapi-generator >/dev/null 2>&1; then
  openapi-generator validate -i "$ROOT/contracts/openapi/school-platform.yaml"
elif command -v openapi-generator-cli >/dev/null 2>&1; then
  openapi-generator-cli validate -i "$ROOT/contracts/openapi/school-platform.yaml"
elif command -v docker >/dev/null 2>&1; then
  docker run --rm -v "$ROOT:/local" openapitools/openapi-generator-cli:v7.28.0 validate -i /local/contracts/openapi/school-platform.yaml
else
  echo "WARNING: OpenAPI structural validation skipped (install OpenAPI Generator CLI 7.28.0 or Docker)."
fi
