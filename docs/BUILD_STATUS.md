# Build Status

- Claude-ready monorepo generated from the product and technical specification.
- Root `CLAUDE.md`, path-scoped rules, skills and read-only review agents are included.
- Canonical contract is OpenAPI 3.0.3 to use the OpenAPI Generator 7.28 stable parsing path for Dart/Dio generation.
- Quarkus static OpenAPI file is byte-identical to the canonical contract.
- Static checks passed in the artifact environment: YAML parse, Maven POM XML parse, 44 OpenAPI paths, 65 unique operations/operationIds, canonical/static contract equality, and `bash -n` for shell scripts.
- The PRD DOCX was re-rendered to 26 pages after aligning its contract version; visual page review passed.
- No application business features have been implemented. The generated Dart client remains a placeholder until OpenAPI Generator 7.28.0 or Docker is available locally.

## Not run in the artifact environment

The following tools are not installed in the artifact environment: Maven, Flutter, Dart, Docker, Claude Code CLI, PowerShell and OpenAPI Generator. Therefore Quarkus compilation/tests, Flutter `pub get`/analysis/tests, Docker service startup, PowerShell script validation, actual Dart SDK generation and Claude Code execution have **not** been run. Run `scripts/check-prerequisites.sh` (or `.ps1`) and then follow `docs/development/LOCAL_SETUP.md` on the development machine.
