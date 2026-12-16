---
name: review-milestone
description: Read-only, evidence-based review of a whole milestone (M0, M1, M2 ... M6) using the permanent specialist agents. Compares the milestone-complete Git tag with its predecessor and with current HEAD, reviews the current implementation across MySQL/Flyway, OpenAPI, Quarkus and Flutter, runs tests, has the independent validator verify material findings, and writes docs/reviews/milestones/m<n>/<yyyy-MM-dd>/REVIEW.md. Use when asked to review, audit or re-check a milestone.
argument-hint: "<milestone-id> e.g. M0 | M1 | M2"
---

# Milestone review

**Milestone:** `$ARGUMENTS`. This is required. If it is empty, ask which milestone. Normalize the ID: `M<n>` in reports, and `m<n>` in tag names.

You are the Team Lead. This is a **review**: no application code, schema, migration, contract or generated file is modified. The only file written is the review report, by the Team Lead, plus an optional `BUILD-DIAGNOSTICS.md` log append. Reviews never create, move or delete Git tags, and never commit.

## 1. Scope: requirements and acceptance criteria
1. From `docs/development/IMPLEMENTATION_PLAN.md`, list every item of the milestone, such as `M1-01`…`M1-06`, and its checkbox state.
2. From `docs/development/IMPLEMENTATION_STATUS.md`, get each item's recorded status, exemptions, validation log, and the recorded completion commit hash.
3. From `docs/product/PRD.md`, get the requirement IDs and acceptance criteria for those items. If an item has no acceptance criteria, record that as a finding. Do not invent criteria.
4. Read the related ADRs in `docs/architecture/decisions.md` and the relevant `OPEN_QUESTIONS.md` entries.

## 2. Original completion report and Git checkpoint
- **Completion report:** read the milestone's section and validation log in `IMPLEMENTATION_STATUS.md`, the earlier reviews of this milestone (every dated folder under `docs/reviews/milestones/m<n>/`, each with a `REVIEW.md` and possibly a `REMEDIATION.md`; the latest folder name is the latest review), and any milestone findings tracker. For M0, also read `docs/reviews/M0-FINDINGS-TRACKER.md` and `docs/architecture/m0-contract-schema-review.md`, and cross-reference M0 finding IDs such as `B1`. Never rewrite or delete that history.
- **Checkpoint, resolved in this order:**
  1. Annotated tag `milestone-m<n>-complete` (`git rev-parse milestone-m<n>-complete^{commit}`)
  2. The completion commit hash recorded in `IMPLEMENTATION_STATUS.md`
  3. If neither exists, set **CHECKPOINT = NONE**. Review the current HEAD only, mark every finding's provenance `UNDETERMINED`, and recommend tagging through `/release-readiness`. Do not guess a commit.
- **Predecessor:** `milestone-m<n-1>-complete` (or its recorded hash). For M0, or if no predecessor exists, use the root commit (`git rev-list --max-parents=0 HEAD`).

## 3. Change analysis
Run these read-only commands and save the outputs as evidence:
- **Historical** (what the milestone delivered): `git log --oneline <predecessor>..<checkpoint>` and `git diff --stat <predecessor>..<checkpoint>`
- **Subsequent** (possible regressions): `git log --oneline <checkpoint>..HEAD`, `git diff --stat <checkpoint>..HEAD`, and the uncommitted state from `git status` and `git diff`

Split both diffs by layer:
- `backend/src/main/resources/db/migration/**` and `database/**`
- `contracts/openapi/**`, plus its derived copies
- `backend/**`
- `frontend/**`, plus the generated SDK
- docs/CI

## 4. Review the current implementation (not only the diffs)
Select specialists dynamically from the layers the milestone touches. All run **read-only**, in parallel where independent. In an Agent Team they message each other directly. Otherwise the lead relays messages and says so.

| Agent | Applies when | Focus |
|---|---|---|
| `architecture-reviewer` (finding verification) | always | Module boundaries, dependencies, ADR compliance, end-to-end completeness per item |
| `database-specialist` (review-only, following `/review-database`) | migrations, entities or reference schema in scope | Fresh install + upgrade from the predecessor migration set, tenant keys and FKs, no rewritten migrations |
| `api-contract-auditor` (audit mode) | any API in scope | Contract ↔ Quarkus ↔ static copy ↔ generated SDK drift, 3.0.3 validity, breaking changes since the checkpoint |
| `security-reviewer` (following `/security-audit`) | auth, tenancy, child data, files, attendance, assessments or AI in scope; always from M1 on | Tenant isolation, IDOR, role escalation, guardian links, tokens, logging |
| `quarkus-implementer` (**review-only**: no edits) | backend in scope | Use-case and authorization correctness, test adequacy, contract conformance |
| `flutter-implementer` (**review-only**: no edits) | Flutter in scope | SDK-via-repository usage, `AppConfig.apiBaseUrl`, state handling, tests |
| `build-diagnostics` (following `/diagnose-build all`) | always | Compile, startup, Flyway/Hibernate validation, contract sync, Flutter analyze/test |
| `independent-validator` | always | Step 6 |

## 5. Run tests and integration checks
At current HEAD:
- `cd backend && ./mvnw test`
- `cd frontend && dart format --output=none --set-exit-if-changed lib test && flutter analyze && flutter test`
- `scripts/verify-contract-sync.sh`
- Migrations: fresh install and upgrade on a scratch database
- Backend against Compose MySQL, plus Flutter integration tests where feasible

To decide provenance, you may run the same checks **at the checkpoint** in a throwaway worktree: `git worktree add <scratchpad>/<m>-checkpoint <checkpoint>`, then `git worktree remove` it afterwards. Never check out over the user's working tree. Record each command with its exit code. If a tool is unavailable, the check is NOT VERIFIED.

## 6. Independent validation of material findings
Send every CRITICAL, HIGH and MEDIUM finding, and any finding whose provenance is a regression, to `independent-validator`. It reproduces each one from the actual code and commands, not from the reviewers' reports, and returns CONFIRMED / REJECTED / NOT VERIFIED. Drop rejected findings from the findings table and list them under "Rejected findings". LOW findings may be reported unvalidated, marked as such.

## 7. Classification
- **Severity:**
  - **CRITICAL:** tenant-isolation or authorization bypass, child-data exposure, secrets committed, data loss or corruption risk, or the app cannot build or start.
  - **HIGH:** an acceptance criterion is not met, a mandatory layer is missing, a contract drift breaks a client, a migration fails fresh or upgrade, or an important test fails.
  - **MEDIUM:** a partial or untested requirement, missing negative tests, a boundary violation, or a docs/status claim that doesn't match the evidence.
  - **LOW:** maintainability, minor convention issues, or warnings.
- **Provenance:**
  - **HISTORICAL:** present at the checkpoint (it shipped with the milestone).
  - **NEWLY INTRODUCED:** absent at the checkpoint and added by later changes, without breaking anything that was verified at the checkpoint.
  - **CURRENT REGRESSION:** behaviour or an acceptance criterion that held at the checkpoint and fails at HEAD.
  - **UNDETERMINED:** no checkpoint exists.
- **Status:** OPEN, or RESOLVED-SINCE (a historical finding already fixed at HEAD; keep it for the record).

## 8. Report: `docs/reviews/milestones/m<n>/<yyyy-MM-dd>/REVIEW.md`
Each review run gets its own folder, named by today's date (`yyyy-MM-dd`, so folders sort by date). Example: `docs/reviews/milestones/m1/2027-02-03/REVIEW.md`.
- Create the folder if it is missing. If a folder for today already exists, use `<yyyy-MM-dd>-2`, `-3`, and so on. **Never overwrite or edit an earlier folder's files.**
- If an earlier review of this milestone exists, carry forward its stable finding IDs (`<M>-R-###`) and continue numbering from the highest one used in any earlier `REVIEW.md` or `REMEDIATION.md`. Mark each carried-forward finding's latest status, such as "FIXED in m1/2027-02-03 remediation, still holds".
- Write only `REVIEW.md`. `REMEDIATION.md` in the same folder belongs to `/remediate-review`.

Structure:

1. **Header:** milestone, date, reviewer agents used and mode (Agent Team or subagents), checkpoint tag and hash, predecessor and hash, HEAD hash, dirty-tree note.
2. **Verdict:** PASS / PASS WITH FINDINGS / FAIL, plus counts by severity and provenance.
3. **Requirements coverage:** one row per plan item and acceptance criterion, with status (MET / PARTIAL / NOT MET / NOT VERIFIED) and evidence.
4. **Findings table:** ID `<M>-R-###`, severity, provenance, status, layer, requirement or AC ID, `file:line` locations, evidence (command plus exit code, or code excerpt reference), validator verdict, owning agent for remediation, and whether it needs approval (critical, security-sensitive, destructive or policy).
5. **Change analysis:** commit lists and per-layer diff stats for predecessor→checkpoint and checkpoint→HEAD.
6. **Commands executed:** each with its real exit code. Then NOT VERIFIED items and why. Then rejected findings.
7. **Recommendations:** the next step (`/remediate-review <M>`) and whether a `milestone-m<n>-complete` tag is warranted (through `/release-readiness`).

Every finding must map to files and code locations, a requirement (or "cross-cutting invariant: <CLAUDE.md rule>"), and evidence. A finding without evidence is not reported.

## Final message to the user
Give the report path, the verdict, the counts by severity and provenance, the top blocking findings, any NOT VERIFIED checks, and confirmation that no application files, tags or commits were changed.
