#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT/frontend"
if [[ ! -d android || ! -d ios || ! -d web ]]; then
  flutter create --platforms=android,ios,web --org com.acme.schoolplatform .
fi
flutter pub get
