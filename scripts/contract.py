#!/usr/bin/env python3
"""Sync/check the single canonical OpenAPI contract and generated SDK hash."""
from __future__ import annotations
import argparse
import hashlib
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / 'contracts/openapi/school-platform.yaml'
BACKEND_COPY = ROOT / 'backend/src/main/resources/META-INF/openapi.yaml'
SDK_HASH = ROOT / 'frontend/packages/school_api_client/.openapi-source.sha256'


def digest(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def sync() -> int:
    if not SOURCE.exists():
        print(f'Missing canonical contract: {SOURCE}', file=sys.stderr)
        return 2
    BACKEND_COPY.parent.mkdir(parents=True, exist_ok=True)
    BACKEND_COPY.write_bytes(SOURCE.read_bytes())
    print(f'Synced {SOURCE.relative_to(ROOT)} -> {BACKEND_COPY.relative_to(ROOT)}')
    return 0


def check() -> int:
    failed = False
    if not BACKEND_COPY.exists() or BACKEND_COPY.read_bytes() != SOURCE.read_bytes():
        print('ERROR: Quarkus static OpenAPI copy is stale. Run scripts/sync-openapi.sh.', file=sys.stderr)
        failed = True
    else:
        print('OK: Quarkus static OpenAPI copy matches canonical contract.')
    if not SDK_HASH.exists():
        print('ERROR: Dart SDK has not been generated yet. Run scripts/generate-api-client.sh.', file=sys.stderr)
        failed = True
    else:
        recorded = SDK_HASH.read_text(encoding='utf-8').strip().split()[0]
        current = digest(SOURCE)
        if recorded != current:
            print('ERROR: Generated Dart SDK is stale. Run scripts/generate-api-client.sh.', file=sys.stderr)
            failed = True
        else:
            print('OK: Generated Dart SDK source hash matches canonical contract.')
    return 1 if failed else 0


def stamp() -> int:
    SDK_HASH.parent.mkdir(parents=True, exist_ok=True)
    value = digest(SOURCE)
    SDK_HASH.write_text(f'{value}  school-platform.yaml\n', encoding='utf-8')
    print(f'Wrote generated SDK source hash: {value}')
    return 0


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('command', choices=['sync', 'check', 'stamp'])
    args = parser.parse_args()
    sys.exit({'sync': sync, 'check': check, 'stamp': stamp}[args.command]())
