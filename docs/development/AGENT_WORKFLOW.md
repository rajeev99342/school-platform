# Claude Code agent and skill architecture

This project uses **permanent specialist agents** and **reusable workflow skills**. Which work happens next is driven by `IMPLEMENTATION_PLAN.md` and `IMPLEMENTATION_STATUS.md`, not by which agents exist. **Never create a new agent or skill just because a new milestone starts.**

## Roles

The **main Claude session is the Team Lead.** It reads the plan, picks the specialists each task needs, assigns file ownership, relays messages when Agent Teams is unavailable, and owns these docs: `IMPLEMENTATION_STATUS.md`, `IMPLEMENTATION_PLAN.md` checkboxes, `docs/architecture/decisions.md`, `docs/product/OPEN_QUESTIONS.md` and `docs/reviews/*`.

| Agent (`.claude/agents/`) | Kind | Owns or writes | Typical use |
|---|---|---|---|
| `architecture-reviewer` | read-only | none | Feature design review, dependency check, decision matrices, finding verification |
| `database-specialist` | writer | `backend/src/main/resources/db/migration/**`, `database/**` | Schema design, Flyway migrations, fresh-install and upgrade validation |
| `api-contract-auditor` | writer (design mode) / read-only (audit mode) | `contracts/openapi/**`, plus derived files via scripts only | Contract changes, sync and SDK generation, drift audits |
| `quarkus-implementer` | writer | `backend/**` except migrations and `META-INF/openapi.yaml` | Entities, repository adapters, use cases, authorization, REST, backend tests |
| `flutter-implementer` | writer | `frontend/**` except `packages/school_api_client/**` | Repositories, Riverpod view models, routes, screens, Flutter tests |
| `security-reviewer` | read-only | none | Tenancy, IDOR, role escalation, child-data privacy, tokens, files, AI |
| `build-diagnostics` | read-only | none (the Team Lead appends its log entries) | Checkpoints after build, test and migration steps; root cause; fix verification |
| `independent-validator` | read-only | none | Independent validation of the actual diff against acceptance criteria |

**Single-writer rule:** one agent owns a given file or migration at a time. The generated SDK and `META-INF/openapi.yaml` change only through `scripts/sync-openapi.sh` and `scripts/generate-api-client.sh`.

## Milestone prerequisite gate

`/implement-feature M<n>` (or any item of `M<n>`) first checks every earlier milestone:
1. All its items are ticked in `IMPLEMENTATION_PLAN.md`.
2. Its `milestone-m<k>-complete` tag exists (only `/release-readiness` creates it).
3. `IMPLEMENTATION_STATUS.md` has no unresolved blocker for it.

If any check fails, the Team Lead stops and recommends the missing step. It continues only on an explicit owner override in the current conversation, recorded under `## Prerequisite overrides` in `IMPLEMENTATION_STATUS.md`.

## ADR rules

ADRs live in `docs/architecture/decisions.md`. Only the Team Lead writes them; the architecture-reviewer proposes text.

| Situation | What to do |
|---|---|
| A new decision | Add a new ADR with the next free number (currently ADR-014) and Status `PROPOSED` or `ACCEPTED`. |
| Refining a `PROPOSED` ADR | Edit it in place. |
| Owner approves a proposal | Change only its Status line to `ACCEPTED (date, approval reference)`. |
| Changing an `ACCEPTED` decision | Never rewrite it. Add a new ADR marked `Supersedes ADR-0xx`, and set the old one's Status to `SUPERSEDED by ADR-0yy`. |
| An ADR kept in its own file | Keep a one-line pointer in `decisions.md` at its number, such as ADR-010. |

## Skills (`.claude/skills/`)

| Skill | Input | Purpose |
|---|---|---|
| `/implement-feature` | `M1`, `M1-05`, `M2-03..M2-04` | End-to-end feature delivery: the 13-step sequence, dynamic specialist selection, completion gate |
| `/review-feature` | item ID, branch or PR | Read-only cross-stack review (formerly `review-cross-stack`) |
| `/sync-api-contract` | change description | Contract-first change, then sync and Dart SDK regeneration |
| `/diagnose-build` | `backend`/`frontend`/`database`/`contract`/`all` | Build/runtime checkpoint with build-diagnostics |
| `/review-database` | item ID or migration files | Read-only schema and Flyway review |
| `/security-audit` | item ID, branch or `all` | Read-only security audit |
| `/release-readiness` | milestone ID | Milestone gate before merge or pilot. The only place a `milestone-m<n>-complete` tag is created (with approval) |
| `/review-milestone` | milestone ID | Read-only milestone review: tag diffs (predecessor→checkpoint→HEAD), current code, tests, validator-confirmed findings → `docs/reviews/milestones/m<n>/<yyyy-MM-dd>/REVIEW.md` |
| `/remediate-review` | milestone ID [+ finding IDs] | Fix review findings with approval gates, revalidate, append a remediation round to the report |
| `/m0-remediate` | optional M0 finding IDs | **Temporary** one-time M0 workflow. User-invoked only (`disable-model-invocation`) |

Path-scoped conventions stay in `.claude/rules/*.md` and load automatically when matching files are touched.

## Starting M1, M2, M3 and later milestones

There is no setup per milestone. Start a Claude Code session in the repository root and run:

```text
/implement-feature M1-01        # one plan item (recommended: reviewable slice)
/implement-feature M1           # whole milestone, item by item, pausing for review between items
/implement-feature              # no argument: Team Lead proposes the next unchecked item
/review-feature M1-05           # review a finished item
/security-audit M1              # security pass over the milestone
/release-readiness M1           # milestone gate; creates milestone-m1-complete after approval
/review-milestone M1            # later: re-review M1 against its tag and current HEAD
/remediate-review M1            # fix the confirmed findings
```

## Milestone reviews and Git checkpoints

- **Tags:** an annotated `milestone-m<n>-complete` is created only by `/release-readiness`, on a READY verdict, after explicit user approval, on a committed state. The exact commit hash goes into `IMPLEMENTATION_STATUS.md`. Existing tags are never moved, overwritten or deleted without explicit approval. Tags are pushed only when asked.
- **Review comparisons:** `/review-milestone M<n>` diffs `milestone-m<n-1>-complete..milestone-m<n>-complete` (what the milestone delivered) and `milestone-m<n>-complete..HEAD` (later changes that could regress it), then reviews the current code. Without a tag it falls back to the hash recorded in the status file. Without either, provenance is UNDETERMINED. M0's predecessor is the root commit.
- **Finding labels:** severity CRITICAL / HIGH / MEDIUM / LOW. Provenance HISTORICAL / NEWLY INTRODUCED / CURRENT REGRESSION / UNDETERMINED. Material findings are confirmed by `independent-validator`.
- **Reports** live in one dated folder per review run: `docs/reviews/milestones/m<n>/<yyyy-MM-dd>/` (`-2`, `-3` for a second run on the same day). `/review-milestone` writes `REVIEW.md` and `/remediate-review` writes `REMEDIATION.md` in that same folder. Earlier folders are never edited, and finding IDs carry forward between reviews.

The same commands work for `M2-03`, `M3-02`, `M4-04` and so on. To add new work, add items to `IMPLEMENTATION_PLAN.md` (and the requirements to the PRD). Do not add agents.

When to add or change an agent: only when a **permanent new competency** is missing, such as a dedicated performance or accessibility specialist. That needs Team Lead and owner approval, and gets recorded in this file. A new milestone is never a reason.

## Agent Teams

`.claude/settings.json` sets `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1`. When Agent Teams is available, the Team Lead spawns teammates by agent name so they can message each other directly: build-diagnostics → implementer, validator → implementer, reviewer ↔ reviewer. If it is unavailable, the Team Lead uses ordinary subagents and relays messages. Skills must say which mode is in use and never claim a team exists when it does not.

## Migration from the M0-era layout (2026-12-16)

| Old | New |
|---|---|
| `.claude/agents/m0-reviewer.md` | `.claude/agents/architecture-reviewer.md` (Mode 2: finding verification) |
| `.claude/agents/architecture-advisor.md` | `.claude/agents/architecture-reviewer.md` (Mode 1: design and decision matrix) and `.claude/agents/database-specialist.md` |
| `.claude/agents/m0-implementer.md` | `.claude/agents/quarkus-implementer.md` (including remediation mode). Schema and contract duties moved to `database-specialist` and `api-contract-auditor` |
| `.claude/agents/api-contract-auditor.md` | same name. Expanded with a design mode (contract owner) |
| `.claude/agents/security-reviewer.md`, `build-diagnostics.md`, `independent-validator.md` | same names, generalized beyond M0 |
| *(new)* | `.claude/agents/flutter-implementer.md` |
| `.claude/skills/review-cross-stack/` | `.claude/skills/review-feature/` |
| `.claude/skills/implement-feature/`, `sync-api-contract/` | same names, refactored |
| *(new)* | `diagnose-build`, `review-database`, `security-audit`, `release-readiness` |
| `.claude/skills/m0-remediate/` | kept (temporary), teammates remapped. Original archived |

Verbatim copies of the retired M0 files are in `docs/archive/claude-agents-m0/`. M0 findings history is unchanged in `docs/reviews/M0-FINDINGS-TRACKER.md`.
