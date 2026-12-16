#!/usr/bin/env python3
"""Sync/check the single canonical OpenAPI contract and generated SDK hash."""
from __future__ import annotations
import argparse
import hashlib
import re
import shutil
import subprocess
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / 'contracts/openapi/school-platform.yaml'
BACKEND_COPY = ROOT / 'backend/src/main/resources/META-INF/openapi.yaml'
SDK_ROOT = ROOT / 'frontend/packages/school_api_client'
SDK_HASH = SDK_ROOT / '.openapi-source.sha256'
SDK_FILES_MANIFEST = SDK_ROOT / '.openapi-generator/FILES'
_PART_RE = re.compile(r"""^\s*part\s+['"]([^'"]+\.g\.dart)['"]\s*;""", re.MULTILINE)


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


def _expected_sdk_files() -> list:
    """Paths (relative to SDK_ROOT) the committed SDK must contain.

    Generator outputs come from .openapi-generator/FILES. build_runner outputs
    (``part '*.g.dart'``) are not listed there, so they are derived from the
    part directives of listed lib/**/*.dart files that exist on disk.
    """
    listed = [ln.strip() for ln in SDK_FILES_MANIFEST.read_text(encoding='utf-8').splitlines() if ln.strip()]
    expected = list(listed)
    for rel in listed:
        if rel.startswith('lib/') and rel.endswith('.dart') and not rel.endswith('.g.dart'):
            src = SDK_ROOT / rel
            if src.is_file():
                for part in _PART_RE.findall(src.read_text(encoding='utf-8')):
                    part_rel = (Path(rel).parent / part).as_posix()
                    if part_rel not in expected:
                        expected.append(part_rel)
    return expected


def _git_tracked(paths: list):
    """Return the subset of repo-relative paths tracked by git, or None if git is unusable."""
    if shutil.which('git') is None:
        return None
    try:
        inside = subprocess.run(['git', '-C', str(ROOT), 'rev-parse', '--is-inside-work-tree'],
                                capture_output=True, text=True, check=False)
        if inside.returncode != 0 or inside.stdout.strip() != 'true':
            return None
        out = subprocess.run(['git', '-C', str(ROOT), 'ls-files', '-z', '--', SDK_ROOT.relative_to(ROOT).as_posix()],
                             capture_output=True, check=True)
    except (OSError, subprocess.CalledProcessError):
        return None
    tracked = {p.decode('utf-8') for p in out.stdout.split(b'\0') if p}
    return {p for p in paths if p in tracked}


def check_sdk_files() -> tuple:
    """Fail when generated SDK files are missing on disk or (in a git work tree) untracked."""
    if not SDK_FILES_MANIFEST.exists():
        return [f'Missing {SDK_FILES_MANIFEST.relative_to(ROOT)}. Run scripts/generate-api-client.sh.'], False
    errors = []
    expected = _expected_sdk_files()
    missing = [rel for rel in expected if not (SDK_ROOT / rel).is_file()]
    if missing:
        errors.append('Generated Dart SDK is incomplete; files missing on disk '
                      '(run scripts/generate-api-client.sh):\n  ' + '\n  '.join(missing))
    sdk_prefix = SDK_ROOT.relative_to(ROOT).as_posix()
    repo_paths = [f'{sdk_prefix}/{rel}' for rel in expected if rel not in missing]
    tracked = _git_tracked(repo_paths)
    if tracked is None:
        print('WARNING: git unavailable or not a work tree; skipped generated-SDK tracking check.', file=sys.stderr)
    else:
        untracked = [p for p in repo_paths if p not in tracked]
        if untracked:
            errors.append('Generated Dart SDK files exist but are not tracked by git '
                          '(git add them so the committed SDK is complete):\n  ' + '\n  '.join(untracked))
    return errors, tracked is not None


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
    sdk_errors, tracking_checked = check_sdk_files()
    if sdk_errors:
        for e in sdk_errors:
            print(f'ERROR: {e}', file=sys.stderr)
        failed = True
    else:
        suffix = 'present and tracked by git' if tracking_checked else 'present (git tracking not checked)'
        print(f'OK: Every generated Dart SDK file (FILES manifest + .g.dart parts) is {suffix}.')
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
