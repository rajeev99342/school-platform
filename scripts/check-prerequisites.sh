#!/usr/bin/env bash
set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
missing=0
check() {
  local cmd="$1" label="$2"
  if command -v "$cmd" >/dev/null 2>&1; then
    printf 'OK      %-20s %s\n' "$label" "$(command -v "$cmd")"
  else
    printf 'MISSING %-20s\n' "$label"
    missing=1
  fi
}
check java 'JDK 21'
check flutter 'Flutter stable'
check dart 'Dart SDK'
check docker 'Docker + Compose v2'
check claude 'Claude Code CLI'
check python3 'Python 3'
if command -v python3 >/dev/null 2>&1; then
  if python3 -c 'import yaml' >/dev/null 2>&1; then
    printf 'OK      %-20s\n' 'PyYAML'
  else
    printf 'MISSING %-20s (pip install pyyaml)\n' 'PyYAML'
    missing=1
  fi
fi
if command -v java >/dev/null 2>&1; then java -version 2>&1 | head -1; fi
if command -v flutter >/dev/null 2>&1; then flutter --version | head -2; fi
if command -v docker >/dev/null 2>&1; then docker compose version || true; fi
if command -v openapi-generator >/dev/null 2>&1; then
  openapi-generator version
elif command -v openapi-generator-cli >/dev/null 2>&1; then
  openapi-generator-cli version
elif command -v docker >/dev/null 2>&1; then
  echo 'INFO    OpenAPI Generator will run from the pinned Docker image v7.28.0.'
else
  echo 'MISSING OpenAPI Generator 7.28.0 (or Docker fallback)'
  missing=1
fi
if [[ "$missing" -ne 0 ]]; then
  echo 'Install the missing prerequisites listed in docs/development/LOCAL_SETUP.md.' >&2
  exit 1
fi
echo 'All required commands are available. Check exact versions against docs/development/TOOL_VERSIONS.md.'
