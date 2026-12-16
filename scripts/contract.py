#!/usr/bin/env python3
"""Sync/check the single canonical OpenAPI contract and generated SDK hash."""
from __future__ import annotations
import argparse
import hashlib
import re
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


# OAS 3.1-only constructs are forbidden while the contract is OpenAPI 3.0.3 (ADR-010).
_SCHEMA_CHILD_MAPS = ('properties', 'patternProperties')
_SCHEMA_CHILDREN = ('items', 'additionalProperties', 'not')
_SCHEMA_LISTS = ('allOf', 'oneOf', 'anyOf')


def _lint_schema(node, where: str, errors: list) -> None:
    if not isinstance(node, dict):
        return
    t = node.get('type')
    if isinstance(t, list):
        errors.append(f'{where}: type arrays are OAS 3.1-only (use nullable: true)')
    elif t == 'null':
        errors.append(f"{where}: type 'null' is OAS 3.1-only (use nullable: true)")
    for key in ('exclusiveMinimum', 'exclusiveMaximum'):
        if key in node and not isinstance(node[key], bool):
            errors.append(f'{where}: numeric {key} is OAS 3.1-only (use minimum/maximum + boolean {key})')
    for key in ('const', '$schema', 'prefixItems', 'examples'):
        if key in node:
            errors.append(f'{where}: "{key}" is OAS 3.1-only in a schema')
    for key in _SCHEMA_CHILD_MAPS:
        if isinstance(node.get(key), dict):
            for name, child in node[key].items():
                _lint_schema(child, f'{where}.{key}.{name}', errors)
    for key in _SCHEMA_CHILDREN:
        _lint_schema(node.get(key), f'{where}.{key}', errors)
    for key in _SCHEMA_LISTS:
        if isinstance(node.get(key), list):
            for i, child in enumerate(node[key]):
                _lint_schema(child, f'{where}.{key}[{i}]', errors)


def _walk_for_schemas(node, where: str, errors: list) -> None:
    if isinstance(node, dict):
        for key, value in node.items():
            if key == 'schema':
                _lint_schema(value, f'{where}.schema', errors)
            elif where.startswith('components.schemas') or key != 'schemas':
                _walk_for_schemas(value, f'{where}.{key}', errors)
    elif isinstance(node, list):
        for i, value in enumerate(node):
            _walk_for_schemas(value, f'{where}[{i}]', errors)


def lint_oas30(path: Path = SOURCE) -> list:
    errors: list = []
    try:
        import yaml  # PyYAML; already required by the dev environment
    except ImportError:
        print('ERROR: PyYAML is required for the OAS 3.0 lint (pip install pyyaml).', file=sys.stderr)
        return ['PyYAML missing']
    doc = yaml.safe_load(path.read_text(encoding='utf-8'))
    if not re.fullmatch(r'3\.0\.\d+', str(doc.get('openapi', ''))):
        errors.append(f"openapi: expected 3.0.x, found {doc.get('openapi')}")
    for name, schema in (doc.get('components', {}).get('schemas') or {}).items():
        _lint_schema(schema, f'components.schemas.{name}', errors)
    _walk_for_schemas({k: v for k, v in doc.items() if k != 'components'}, 'root', errors)
    for section in ('parameters', 'responses', 'requestBodies'):
        _walk_for_schemas((doc.get('components', {}).get(section) or {}), f'components.{section}', errors)
    return errors


def check() -> int:
    failed = False
    lint_errors = lint_oas30()
    if lint_errors:
        for e in lint_errors:
            print(f'ERROR: {e}', file=sys.stderr)
        failed = True
    else:
        print('OK: Contract contains no OAS 3.1-only constructs.')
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
