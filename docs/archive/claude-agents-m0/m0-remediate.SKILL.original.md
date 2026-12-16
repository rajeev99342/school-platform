---
name: m0-remediate
description: Orchestrate an M0 review-to-fix loop using an Agent Team: independent reviewer, architecture advisor, sole implementer, and independent validator. Use when the user asks to inspect and automatically remediate a review report.
---

# M0 Remediation Agent-Team Workflow

Use this skill from the repository root in an interactive Claude Code session.

## Required inputs
- `docs/reviews/M0-REVIEW.md`
- `docs/reviews/M0-FINDINGS-TRACKER.md`
- `CLAUDE.md`, PRD, architecture ADRs, canonical OpenAPI and reference SQL

## Orchestration
1. Confirm Agent Teams is enabled. If the current session does not support it, tell the user how to restart and enable it; do not pretend a team was created.
2. Create an actual Agent Team, not merely one or more ordinary subagents. Name teammates exactly:
   - `m0-reviewer` using `.claude/agents/m0-reviewer.md`
   - `architecture-advisor` using `.claude/agents/architecture-advisor.md`
   - `m0-implementer` using `.claude/agents/m0-implementer.md`
   - `independent-validator` using `.claude/agents/independent-validator.md`
3. Add shared tasks for each blocker and important non-blocking item.
4. Phase A — parallel read-only investigation: reviewer verifies findings; advisor assesses options. Both must message each other and the lead directly. No one edits files.
5. Phase B — lead synthesizes a remediation plan. Apply safe, reversible defaults where supported by the PRD. Record consequential alternatives in `docs/product/OPEN_QUESTIONS.md`; do not make irreversible policy, privacy, or data-retention decisions without owner approval.
6. Phase C — assign all edits to `m0-implementer` only. Keep file ownership singular. API/schema changes must be coordinated in one vertical slice.
7. Phase D — assign the completed diff to `independent-validator`. Validator must inspect files and run tests independently, not trust the implementer summary.
8. Phase E — validator messages implementer directly with defects. Implementer fixes; validator rechecks. Repeat at most three cycles. If still failing, report remaining blockers rather than looping indefinitely.
9. Phase F — lead updates `docs/reviews/M0-FINDINGS-TRACKER.md`, ADRs, implementation status and remediation report.
10. Stop after M0.1. Do not begin M1 or any product feature unless the user explicitly asks.

## Single-writer rule
Only the implementer may edit code/schema/contract files during remediation. Reviewer, advisor and validator are read-only. The lead coordinates and may update the tracker only after the implementer is done. Never let two teammates edit the same file concurrently.

## Completion report
Provide:
- Finding-by-finding status: FIXED / DEFERRED / NEEDS OWNER DECISION / NOT VERIFIED.
- Files changed.
- Commands executed and real exit status.
- Fresh-install and upgrade test result.
- Open questions and remaining risks.
- Confirmation that M1 did not start.
