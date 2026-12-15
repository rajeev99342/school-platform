#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
if [[ ! -f .env ]]; then
  cp .env.example .env
  echo 'Created .env from .env.example. Review local-only credentials.'
fi
docker compose up -d mysql redis
docker compose ps
python3 scripts/contract.py sync
