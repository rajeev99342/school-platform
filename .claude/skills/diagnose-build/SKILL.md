---
name: diagnose-build
description: Run a build/runtime diagnostic checkpoint with the build-diagnostics agent - Maven/Quarkus compile and startup, Flyway and Hibernate validation, MySQL connectivity, Docker Compose, contract sync, Flutter analyze/test. Use after meaningful build, test or migration checkpoints, or whenever a build, startup or runtime error occurs.
argument-hint: "[backend|frontend|database|contract|all] [failing command or error summary]"
---

# Build diagnostics checkpoint

**Scope:** `$ARGUMENTS`. If this is empty, the scope is `all`.

Delegate to the `build-diagnostics` agent. It is read-only and follows its mandatory workflow: capture, inspect changes, classify P0–P3, reproduce, root cause, notify, verify.

## Checkpoint commands by scope
- **backend:** `cd backend && ./mvnw -q compile`, then `./mvnw test`, and `./mvnw package` when relevant. Check Quarkus startup and Flyway/Hibernate validation when config or migrations changed.
- **database:** `docker compose ps`, MySQL health, then apply migrations on a scratch or Dev Services database (fresh install and upgrade). Never run destructive commands (`down -v`, `DROP`, `flyway clean`/`repair`) without explicit user approval.
- **contract:** `scripts/verify-contract-sync.sh`, and check the generated SDK `.openapi-source.sha256`.
- **frontend:** `cd frontend && flutter pub get && dart format --output=none --set-exit-if-changed lib test && flutter analyze && flutter test`, and `flutter build web` before release.
- **all:** run every scope above. `scripts/verify-all.sh` may be used if present and current.

## After the report
1. Route each failure to the responsible implementer: `quarkus-implementer`, `database-specialist`, `api-contract-auditor` or `flutter-implementer`. In an Agent Team, build-diagnostics messages them directly. Otherwise relay the report yourself.
2. After the fix, rerun this skill with the original failing command. Ask `independent-validator` to confirm when the failure blocked feature completion.
3. The Team Lead appends the entries build-diagnostics returns to `docs/reviews/BUILD-DIAGNOSTICS.md` (append only, never overwrite history, no secrets).
4. Never report PASS for a command that was not run. Use BLOCKED or NOT REPRODUCED honestly.
