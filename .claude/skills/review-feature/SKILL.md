---
name: review-feature
description: Read-only end-to-end review of a feature, plan item, branch or pull request for cross-stack synchronization gaps across PRD acceptance criteria, Flyway/MySQL, OpenAPI, Quarkus and Flutter. Use when asked to review, audit or check a feature or diff (formerly review-cross-stack).
argument-hint: "<milestone-or-item-id | branch | PR> e.g. M1-05"
---

# Cross-stack feature review

**Target:** `$ARGUMENTS`. If this is empty, review the current working-tree diff against `main`.

This review is read-only. Do not modify files unless the user explicitly asks you to fix the findings. If they do, route each fix to the owning implementer, following the single-writer rule in `/implement-feature`.

## Setup
1. Resolve the target to a diff (`git diff main...HEAD`, `git status`, untracked files) and to its plan item and PRD acceptance criteria.
2. Select reviewers dynamically and run them in parallel. All are read-only:
   - `architecture-reviewer`: module boundaries, dependencies, design. Always.
   - `api-contract-auditor` in **audit mode**: drift between contract, Quarkus and generated client. Whenever API or DTO files changed.
   - `database-specialist`, review only, no edits: when migrations or entities changed. Or run `/review-database`.
   - `security-reviewer`: whenever auth, tenancy, child data, files, attendance, assessments or AI are touched.
   - `independent-validator`: reruns the tests and checks the acceptance-criteria evidence.

## Checklist
- The PRD requirement and every acceptance criterion are met, with evidence.
- Every layer is present: migration, contract, backend, generated client, Flutter. Any missing layer has a recorded, approved exemption.
- The API operation exists in the canonical OpenAPI contract and in the runtime static spec, and `scripts/verify-contract-sync.sh` passes.
- The Quarkus route/method, request validation, DTOs, status codes and errors match the contract.
- Every database change has a forward-only Flyway migration with correct tenant-aware constraints.
- Flutter uses the generated SDK through a repository, with no handwritten URL or DTO code, and the base URL comes from `AppConfig.apiBaseUrl`.
- School context, role permissions and parent–child access are enforced by backend object-level checks.
- Loading, error, empty and offline states, and pagination, are present where relevant.
- Backend, Flutter and contract tests cover positive and negative cases, including cross-school IDOR.
- `IMPLEMENTATION_STATUS.md` and the docs are updated, and the commands they record were actually run.

## Output
Return the findings by severity, with file:line references and concrete remediation, followed by a per-layer verdict table (PASS / FAIL / NOT VERIFIED) and the name of the owning agent for each fix.
