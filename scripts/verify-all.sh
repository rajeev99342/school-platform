#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
"$ROOT/scripts/verify-contract-sync.sh"
(
  cd "$ROOT/backend"
  ./mvnw -B -ntp test
)
(
  cd "$ROOT/frontend"
  flutter pub get
  dart format --output=none --set-exit-if-changed lib test
  flutter analyze
  flutter test
)
