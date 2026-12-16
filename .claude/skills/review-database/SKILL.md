---
name: review-database
description: Read-only review of proposed or committed MySQL 8.4 schema changes and Flyway migrations - tenant-aware keys and FKs, identity uniqueness, index limits, forward-only ordering, fresh-install and upgrade validation. Use before approving a migration or when the reference schema changes.
argument-hint: "<milestone-or-item-id | migration file(s)>"
---

# Database and migration review

**Target:** `$ARGUMENTS`. If this is empty, review all uncommitted changes under `backend/src/main/resources/db/migration/` and `database/`.

Run `database-specialist` in **review-only mode**: no edits during this skill. Add `architecture-reviewer` when the change affects module boundaries or identity/tenancy design, and `security-reviewer` when it stores sensitive or child data.

## Checklist
- **Migrations:** forward-only, numbered `V<n>__...`, scoped to the current milestone. No previously applied migration has been modified.
- **Tenancy:** every school-owned table has `school_id`, tenant-aware unique/index keys, and tenant-aware FKs (such as `(school_id, id)`) where practical.
- **Identity and credentials:** identity is unique on `(issuer, subject)`, never email. No raw tokens or credentials are stored: invitation tokens are hashed, with expiry and single-use state.
- **Data types:** UUID ids are consistent with the reference schema. Timestamps are UTC instants, and school-day dates are separate from instants.
- **MySQL 8.4:** index key length within 3072 bytes under utf8mb4 (the M0 `ERROR 1071` lesson), FK index requirements, CHECK constraint support, charset/collation `utf8mb4_0900_ai_ci`.
- **Queries:** indexes match the real query patterns. No JSON columns are used for filters or joins.
- **Entities:** Hibernate entities will pass schema validation against the migration. Name any mismatch for `quarkus-implementer`.
- **Seed data:** synthetic only, and limited to local/test profiles.
- **Validation:** a fresh install on an empty MySQL 8.4 scratch database, and an upgrade from the previous migration set. Record the commands and exit codes. Mark NOT VERIFIED if Docker/MySQL is unavailable.

## Output
Return findings by severity with file:line, a PASS / FAIL / NOT VERIFIED table per checklist item, and the agent that owns each fix.
