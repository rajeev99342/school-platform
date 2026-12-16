---
name: m0-remediate
description: TEMPORARY one-time workflow - orchestrate the M0/M0.1 review-to-fix loop with an Agent Team built from the permanent agents (architecture-reviewer, database-specialist, quarkus-implementer as sole writer, independent-validator). Use only when the user explicitly asks to (re)run M0 remediation. For later milestones use /implement-feature and /review-feature instead.
argument-hint: "[optional: specific M0 finding IDs to (re)check]"
disable-model-invocation: true
---

# M0 Remediation Agent-Team Workflow (temporary)

> **Status:** temporary, one-time M0 workflow. M0.1 was executed on 2026-12-16; its outcomes are recorded in `docs/reviews/M0-FINDINGS-TRACKER.md`. The original version of this skill and the retired M0 agents are archived verbatim in `docs/archive/claude-agents-m0/`. Retire this skill (move it to that archive) once every M0 finding is closed. Never copy it for M1 or later. Later milestones use `/implement-feature`, and milestone reviews use `/review-milestone` + `/remediate-review` (which also work for M0).

Run this skill from the repository root in an interactive Claude Code session. Scope: `$ARGUMENTS`. If this is empty, the scope is all open M0 findings.

## Required inputs
- `docs/architecture/m0-contract-schema-review.md`: the source M0 review. Earlier text referred to `docs/reviews/M0-REVIEW.md`, which was never created. This is the actual source, as the tracker header confirms.
- `docs/reviews/M0-FINDINGS-TRACKER.md`: the finding dispositions and history. **Update entries in place. Never delete history or findings.**
- `CLAUDE.md`, the PRD, `docs/architecture/decisions.md`, the canonical OpenAPI contract and the reference SQL

## Teammate mapping (retired M0 agent → permanent agent)
| Teammate name (keep these names so the tracker history stays readable) | Agent definition |
|---|---|
| `m0-reviewer` | `.claude/agents/architecture-reviewer.md`, **Mode 2: finding verification** |
| `architecture-advisor` | `.claude/agents/architecture-reviewer.md`, **Mode 1: design review / decision matrix**. Pair it with `database-specialist` (review-only in Phase A) for identity, schema and Flyway options |
| `m0-implementer` | `.claude/agents/quarkus-implementer.md` in **remediation mode**: sole writer for every file in the approved plan, including schema, contract and generated client |
| `independent-validator` | `.claude/agents/independent-validator.md` |

## Orchestration
1. Confirm that Agent Teams is enabled (`CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1` in `.claude/settings.json`). If the current session does not support it, tell the user how to restart with it enabled. Do not pretend a team was created.
2. Create an actual Agent Team, not merely ordinary subagents, with the teammates in the mapping above.
3. Add shared tasks for each blocker and each important non-blocking item that is still open in the tracker.
4. **Phase A**, parallel read-only investigation: the reviewer verifies the findings, and the advisor plus database-specialist assess the options. They must message each other and the lead directly. No one edits files.
5. **Phase B**: the lead synthesizes a remediation plan. Apply safe, reversible defaults where the PRD supports them. Record consequential alternatives in `docs/product/OPEN_QUESTIONS.md`. Do not make irreversible policy, privacy or data-retention decisions without owner approval.
6. **Phase C**: assign all edits to `m0-implementer` only. Keep file ownership singular. Coordinate API and schema changes in one vertical slice. Contract changes still go through `scripts/sync-openapi.sh`, `generate-api-client.sh` and `verify-contract-sync.sh`.
7. After meaningful build, test or migration checkpoints, run `build-diagnostics` (see `/diagnose-build`).
8. **Phase D**: assign the completed diff to `independent-validator`. The validator must inspect the files and run the tests independently, not trust the implementer's summary.
9. **Phase E**: the validator messages the implementer directly about defects. The implementer fixes them and the validator rechecks. Repeat at most three cycles. If it is still failing, report the remaining blockers instead of looping indefinitely.
10. **Phase F**: the lead updates `docs/reviews/M0-FINDINGS-TRACKER.md`, the ADRs, the implementation status and the remediation report.
11. Stop after M0.1. Do not begin M1 or any product feature unless the user explicitly asks.

## Single-writer rule
Only the implementer may edit code, schema or contract files during remediation. The reviewer, advisor, database-specialist (in this workflow), build-diagnostics and validator are read-only. The lead coordinates and may update the tracker only after the implementer is done. Never let two teammates edit the same file concurrently.

## Completion report
Provide:
- Finding-by-finding status: FIXED / DEFERRED / NEEDS OWNER DECISION / NOT VERIFIED
- Files changed
- Commands executed and their real exit status
- Fresh-install and upgrade test results
- Open questions and remaining risks
- Confirmation that M1 did not start
