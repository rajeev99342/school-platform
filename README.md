# School Platform — Claude-ready Monorepo

This workspace prepares the school-management product for implementation by Claude Code. It keeps the product requirements, Quarkus backend, Flutter frontend, database reference and OpenAPI contract in one repository.

## The most important design choice

`contracts/openapi/school-platform.yaml` is the single source of truth for APIs. Quarkus serves a synchronized static copy at `/q/openapi`. The Flutter Dart/Dio SDK is generated from the same contract into `frontend/packages/school_api_client`.

**Never ask Claude to write independent frontend and backend API definitions.** Ask it to implement one vertical feature slice in this monorepo, updating the contract first and regenerating the client.

## Repository map

```text
school-platform/
├── CLAUDE.md                         # project-wide instructions loaded by Claude Code
├── .claude/rules/                    # backend/frontend/API/database/security rules
├── .claude/skills/                   # reusable workflows: /implement-feature, /review-feature, /sync-api-contract, ...
├── .claude/agents/                   # permanent specialist agents (see docs/development/AGENT_WORKFLOW.md)
├── contracts/openapi/                # canonical API contract
├── database/reference/               # reference SQL; convert to Flyway migrations after review
├── backend/                          # Quarkus modular monolith
├── frontend/                         # one role-aware Flutter app
├── docs/product/                     # PRD, open decisions
├── docs/architecture/                # module trees and ADRs
├── docs/development/                 # setup, task plan, status, API sync
├── compose.yaml                      # Docker Compose local services
└── scripts/                           # sync, generate and validation scripts
```

## Start here

Read `docs/development/LOCAL_SETUP.md`. After prerequisites are installed, run `scripts/bootstrap-local.sh` (or `.ps1` on Windows), then open Claude Code from this repository root. Paste `docs/development/FIRST_CLAUDE_SESSION.md` as the first prompt.

## Status

This is a starter workspace, not a complete application. The backend and Flutter shells are included; school business features, OIDC provider configuration and reviewed Flyway migrations remain to be implemented by Claude in milestone order.


## Contract-first synchronization

The canonical API is `contracts/openapi/school-platform.yaml` (OpenAPI 3.0.3). Quarkus serves a synchronized static copy; the Flutter app uses a generated Dart/Dio package. Run `scripts/generate-api-client.sh` after editing the contract and `scripts/verify-contract-sync.sh` before committing.

## Claude Code workflow

- Start Claude Code from this repository root, not from `backend/` or `frontend/`.
- Root `CLAUDE.md` is the durable project brief loaded at the start of each session. Path-scoped rules under `.claude/rules/` add backend, frontend, database, API and security conventions.
- Use `/implement-feature <M1|M1-05>` for an end-to-end slice, `/sync-api-contract` when changing an API, `/review-feature` to check frontend/backend drift, and `/diagnose-build`, `/review-database`, `/security-audit`, `/release-readiness` as needed. Agents and skills are permanent; never create new ones per milestone. See `docs/development/AGENT_WORKFLOW.md`.
- Use `docs/development/IMPLEMENTATION_PLAN.md` as the task queue. Claude should complete one milestone task at a time and update `IMPLEMENTATION_STATUS.md`.
- First session: paste `docs/development/FIRST_CLAUDE_SESSION.md`. It deliberately limits Claude to M0 foundation work before any business feature implementation.
