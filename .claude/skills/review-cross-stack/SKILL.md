---
name: review-cross-stack
description: Audit a feature or pull request for synchronization gaps across OpenAPI, Quarkus, MySQL and Flutter.
---
# Cross-stack consistency review

Inspect the changed files and report findings by severity. Verify:
- PRD requirement and acceptance criteria are met.
- API operation exists in the canonical OpenAPI contract and runtime static spec.
- Quarkus route/method, request validation, DTO, status codes and errors match the contract.
- Every database change has a forward-only Flyway migration and correct tenant-aware constraints.
- Flutter uses the generated SDK through a repository, not handwritten URL/DTO code.
- School context, role permissions and parent-child access are enforced by backend object-level checks.
- Loading/error/empty/offline states and pagination are present where relevant.
- Backend, Flutter and contract tests cover positive and negative cases.
- Documentation and implementation status are updated.

Do not modify files during a review unless the user explicitly asks to fix findings. Return file/line references and concrete remediation.
