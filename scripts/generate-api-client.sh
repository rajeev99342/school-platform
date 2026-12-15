#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GENERATOR_VERSION="7.28.0"
INPUT="/local/contracts/openapi/school-platform.yaml"
OUTPUT="/local/frontend/packages/school_api_client"

python3 "$ROOT/scripts/contract.py" sync
rm -rf "$ROOT/frontend/packages/school_api_client"
mkdir -p "$ROOT/frontend/packages/school_api_client"

if command -v openapi-generator >/dev/null 2>&1; then
  INSTALLED_VERSION="$(openapi-generator version | tr -d '\r')"
  [[ "$INSTALLED_VERSION" == "$GENERATOR_VERSION"* ]] || { echo "OpenAPI Generator $GENERATOR_VERSION required; found $INSTALLED_VERSION." >&2; exit 2; }
  openapi-generator generate \
    -i "$ROOT/contracts/openapi/school-platform.yaml" \
    -g dart-dio \
    -o "$ROOT/frontend/packages/school_api_client" \
    --additional-properties=pubName=school_api_client,pubLibrary=school_api_client,serializationLibrary=built_value
elif command -v openapi-generator-cli >/dev/null 2>&1; then
  openapi-generator-cli version-manager set "$GENERATOR_VERSION" >/dev/null
  openapi-generator-cli generate \
    -i "$ROOT/contracts/openapi/school-platform.yaml" \
    -g dart-dio \
    -o "$ROOT/frontend/packages/school_api_client" \
    --additional-properties=pubName=school_api_client,pubLibrary=school_api_client,serializationLibrary=built_value
elif command -v docker >/dev/null 2>&1; then
  # Run as the invoking user so generated files are not owned by root.
  docker run --rm --user "$(id -u):$(id -g)" -v "$ROOT:/local" "openapitools/openapi-generator-cli:v${GENERATOR_VERSION}" generate \
    -i "$INPUT" -g dart-dio -o "$OUTPUT" \
    --additional-properties=pubName=school_api_client,pubLibrary=school_api_client,serializationLibrary=built_value
else
  echo "Install OpenAPI Generator CLI ${GENERATOR_VERSION} or Docker, then rerun this script." >&2
  exit 2
fi

# built_value models need their *.g.dart serializers generated before the package compiles.
(
  cd "$ROOT/frontend/packages/school_api_client"
  dart pub get
  dart run build_runner build
)
python3 "$ROOT/scripts/contract.py" stamp
printf '\nGenerated client. Next run: cd frontend && flutter pub get\n'
