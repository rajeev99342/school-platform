---
name: release-readiness
description: Gate a milestone (or set of plan items) before merge, tag or pilot deployment - verifies every item is end-to-end COMPLETE with evidence, all builds/tests/contract checks pass from a clean state, migrations apply fresh and as upgrade, security audit is clean, and docs/status are accurate. Use when asked whether a milestone is done or ready to release.
argument-hint: "<milestone-id> e.g. M1"
---

# Release readiness gate

**Milestone:** `$ARGUMENTS`. This is required. If it is empty, ask the user which milestone.

This skill is read-only, apart from the Team Lead's status/report update and the approved milestone tag at the end. It never pushes, deploys or merges without explicit user approval.

## Steps
1. **Scope:** list every item for the milestone from `IMPLEMENTATION_PLAN.md` and its status from `IMPLEMENTATION_STATUS.md`. Every item must be COMPLETE or explicitly deferred by the owner.
2. **Per-item evidence:** each item needs acceptance-criteria evidence and an independent-validator PASS. Each layer exemption must have a recorded reason and approval.
3. **Clean-state build:** run `/diagnose-build all` with `build-diagnostics`. Include `cd backend && ./mvnw package`, the Flutter format/analyze/test sequence, and `flutter build web`.
4. **Contract:** `scripts/verify-contract-sync.sh` passes, and regenerating the SDK produces no diff. Run `api-contract-auditor` in audit mode for drift and breaking changes since the previous milestone.
5. **Database:** run `/review-database` over all migrations added in the milestone: fresh install and upgrade from the previous milestone's final migration.
6. **Security:** run `/security-audit` over the milestone diff. Zero open Critical/High findings.
7. **Cross-stack review:** run `/review-feature` over the milestone diff.
8. **Hygiene:** no secrets or real student data. `docs/reviews/BUILD-DIAGNOSTICS.md` has no OPEN P0/P1 issues. `OPEN_QUESTIONS.md` has no blocking unanswered items.
9. **CI:** report the latest CI result if a remote exists. Otherwise say the hosted CI run is NOT VERIFIED.
10. **Milestone review:** if a review folder exists under `docs/reviews/milestones/m<n>/`, the latest one has no CRITICAL/HIGH finding that is still open after its `REMEDIATION.md` (if any). If it doesn't exist, recommend `/review-milestone <M>` (it is not required for the gate).

## Git checkpoint (milestone-complete tag)
Only when the verdict is **READY**, or **READY WITH ACCEPTED RISKS** where no accepted risk is a failing test or an unmet mandatory acceptance criterion: every mandatory acceptance criterion has evidence, every required test passes, and there are no unresolved blockers.
1. Ask the user for explicit approval that the milestone is complete. Name the tag, the commit hash and the commit subject. **READY WITH ACCEPTED RISKS** needs the user to accept each listed risk explicitly. **NOT READY** never gets a tag.
2. Confirm the milestone work is committed. Never tag a dirty or uncommitted state.
3. Check that `git tag -l milestone-m<n>-complete` is empty. **If the tag already exists, stop.** Never move, overwrite or delete it (`-f`, `-d`) without separate explicit approval.
4. Create the annotated tag: `git tag -a milestone-m<n>-complete <commit> -m "M<n> complete: <one-line summary>; review: docs/reviews/milestones/m<n>/<yyyy-MM-dd>/"` (the latest review folder)
5. Record the tag name and the exact full commit hash (`git rev-parse milestone-m<n>-complete^{commit}`) in `IMPLEMENTATION_STATUS.md`.
6. Do not push the tag unless the user asks.

## Output
Give a verdict of **READY / NOT READY / READY WITH ACCEPTED RISKS**, a gate table (gate, result, evidence), blocking items with their owners, and the tag status (created with its hash / not created and why). The Team Lead records the verdict and the commands in `IMPLEMENTATION_STATUS.md`.
