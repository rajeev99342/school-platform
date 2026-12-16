---
name: security-audit
description: Read-only security audit of a feature, milestone or diff for multi-tenant isolation, cross-school IDOR, role escalation, guardian-child access, token and secret handling, file access, attendance audit, assessment leakage and AI data handling. Use for any security-relevant feature and before release.
argument-hint: "<milestone-or-item-id | branch | 'all'>"
---

# Security audit

**Target:** `$ARGUMENTS`. If this is empty, audit the current working-tree diff against `main`.

Delegate to `security-reviewer`, which is read-only. Add `api-contract-auditor` in audit mode for header and `schoolId`-in-body issues, and `independent-validator` to execute the negative tests.

## Steps
1. Resolve the scope to a diff and to the affected endpoints, tables and screens.
2. For every school-scoped operation, confirm that the backend:
   - resolves `X-School-Id` against the caller's active membership,
   - never trusts a body `schoolId`,
   - authorizes both the operation and the target object, and
   - has negative tests for cross-school IDOR, wrong role and unlinked guardian.
3. Check the CLAUDE.md product and security invariants: OIDC Code + PKCE, no password storage, secure token storage, no token or student-data logging, hashed and expiring invitation tokens, attendance corrections with a reason, permission and audit event, private file storage with short-lived signed URLs, AI drafts requiring teacher approval, and no real student data in tests or fixtures.
4. Scan for secrets committed in the diff (`.env`, keys, tokens, service-account JSON).
5. Flag any biometric or face-recognition additions as out of MVP scope.

## Output
List findings with severity (Critical/High/Medium/Low), file:line, an exploit scenario, a remediation and the owning agent. Then give a PASS / FAIL / NOT VERIFIED table per invariant. Critical or High findings block a feature from being marked COMPLETE.
