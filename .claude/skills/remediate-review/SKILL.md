---
name: remediate-review
description: Fix the findings of a milestone review report (docs/reviews/milestones/m<n>/<yyyy-MM-dd>/REVIEW.md) using the permanent specialist agents across MySQL/Flyway, OpenAPI, Quarkus and Flutter, with user approval gates for critical, security-sensitive, destructive or policy findings, followed by independent validation and a report update. Use after /review-milestone when the user asks to remediate or fix a milestone's review findings.
argument-hint: "<milestone-id> [finding IDs, e.g. M1-R-003 M1-R-007]"
---

# Remediate a milestone review

**Input:** `$ARGUMENTS`. The first token is the milestone (`M0`, `M1`, …). Any further tokens restrict the work to those finding IDs.

You are the Team Lead. Reuse the permanent agents only. Never create milestone-specific agents. (`/m0-remediate` stays available for the legacy M0.1 tracker flow. For a new M0 review report, use this skill.)

## 1. Load
1. Find the latest review folder: the last dated folder (by name) under `docs/reviews/milestones/m<n>/`. Read its `REVIEW.md`, and its `REMEDIATION.md` if one exists (an earlier remediation round of the same review). If there is no review folder, stop and tell the user to run `/review-milestone <M>` first.
2. Take the findings from that `REVIEW.md` whose status is OPEN and whose validator verdict is CONFIRMED (or unvalidated LOW). Skip REJECTED and RESOLVED-SINCE findings.
3. Re-read the relevant PRD acceptance criteria, ADRs, CLAUDE.md invariants and the current code. Each finding must still reproduce at HEAD. If it no longer does, mark it RESOLVED-SINCE with evidence instead of "fixing" it.

## 2. Triage and approval gate
Put each finding in one of two classes.

**Requires explicit user approval before any edit:**
- Severity CRITICAL
- Security-sensitive: authentication, authorization, tenant isolation, guardian links, tokens or secrets, child-data privacy, file access, AI data handling
- Destructive or irreversible: dropping or rewriting data or columns, rewriting an applied migration, `flyway repair`/`clean`, deleting files or history, moving a Git tag
- Product-policy, legal or privacy decisions, and breaking API contract changes

Present these in one batch with AskUserQuestion. For each, give the finding ID, the proposed fix, the files and layers affected, the risk, and the alternatives. Policy questions also go into `docs/product/OPEN_QUESTIONS.md`. Implement only the approved ones. Mark the others NEEDS OWNER DECISION or DEFERRED.

**Bounded fixes** (HIGH/MEDIUM/LOW, local, reversible, policy-neutral, such as missing tests, contract-conformant bug fixes, docs/status corrections or non-breaking contract additions) proceed under the project's normal implementation authorization. List them to the user before starting.

## 3. Plan and ownership
Group the approved and bounded findings into small vertical slices. Assign each file to exactly one owner (single-writer rule):
- Migrations and `database/**`: `database-specialist`. New forward-only migrations only, never edits to applied ones.
- Contract: `api-contract-auditor` (design mode), through `/sync-api-contract`.
- `backend/**`: `quarkus-implementer`
- `frontend/**` (not the generated SDK): `flutter-implementer`
- Review report, status, ADRs and open questions: the Team Lead

Order within each slice: migration → contract → backend → client generation → Flutter. Add `architecture-reviewer` or `security-reviewer` to review the planned fix first whenever the fix changes a design or a security behaviour. Use an Agent Team when available. Otherwise use subagents and relay messages, and say which mode is in use.

## 4. Fix and checkpoint
- Implementers fix the findings and add a regression test that fails before the fix and passes after, wherever the finding is testable.
- After each meaningful build, test or migration step, run `build-diagnostics` (following `/diagnose-build`). It routes failures back to the owning implementer.
- Backend and Flutter stay synchronized through the canonical contract. Never let one side lag behind.

## 5. Independent validation
`independent-validator` inspects the actual diff and reruns these checks itself:
- `cd backend && ./mvnw test`
- the Flutter format/analyze/test sequence
- `scripts/verify-contract-sync.sh`
- migrations fresh and upgrade, and the finding's own reproduction

It reports per finding: FIXED-VERIFIED / FAIL / NOT VERIFIED. Each FAIL goes back to the owner. After at most three cycles per finding, escalate to the user.

## 6. Update the report and status
Write `REMEDIATION.md` in the **same dated folder** as the `REVIEW.md` being remediated (for example `docs/reviews/milestones/m1/2027-02-03/REMEDIATION.md`). If it does not exist, create it with a short header linking to `REVIEW.md`. If it exists, append a new dated `## Remediation round N`. **Never edit `REVIEW.md`, and never rewrite earlier remediation rounds.** For each finding record:
- the final status: FIXED / DEFERRED / NEEDS OWNER DECISION / RESOLVED-SINCE / NOT VERIFIED
- the approval reference (if gated), the files changed, the regression test, the validator evidence, and the commands with their exit codes

Then update `IMPLEMENTATION_STATUS.md`. Do not commit unless the user asks.

**Git checkpoints:** never move, delete or recreate an existing `milestone-m<n>-complete` tag without explicit user approval. If the milestone has no tag yet and every mandatory acceptance criterion and test now passes, recommend `/release-readiness <M>`, which is where tagging happens. Do not tag from this skill.

## Final message to the user
Give a table of finding → status, the approvals obtained or pending, the files changed per owner, the commands run with their exit codes, any NOT VERIFIED items, and the path of the `REMEDIATION.md` written.
