# M0 Review — OpenAPI Contract, Reference Schema and Flyway Feasibility

> **M0.1 remediation:** B1, B2, B5 and N5-N6 were fixed in M0.1; B3, B4 and N1-N4 are recorded as Proposed ADR-011/012/013 and deferred to M1. See `docs/reviews/M0-FINDINGS-TRACKER.md` for per-finding status.

**Date:** 2026-12-15 · **Inputs:** `contracts/openapi/school-platform.yaml` (OAS 3.0.3, 44 paths, 65 operations), `database/reference/schema.sql` (46 tables).
**Status:** Review only. No contract or migration changes were made in M0. Items marked **[verified]** were reproduced; others are reading-based.

## 1. Blockers (fix before or at the start of M1)

| # | Finding | Evidence | Proposed fix (needs approval where noted) |
|---|---|---|---|
| B1 | **Reference schema does not load on MySQL 8.4.** `ERROR 1071 Specified key was too long; max 3072 bytes`. Only 17/46 tables are created. | [verified] MySQL 8.4.13. `schema.sql:303` `uq_file_object (storage_provider, bucket_name, object_key)` = (30+120+700)×4 bytes utf8mb4 = 3400. | Make `object_key` ASCII (`CHARACTER SET ascii COLLATE ascii_bin`, keys are server-generated), or unique on a `CHAR(64)` SHA-256 of the key. Reviewer confirmed all 46 tables / 119 FKs load once this key is shortened. |
| B2 | **`GET /me` requires `X-School-Id`.** A freshly signed-in user cannot know a school id before reading their memberships. | [verified] yaml:20 references `SchoolContext`, which is `required: true` (yaml:975). | Remove the header from `/me` (it lists all memberships). This is a contract change, but there are no consumers yet. Do it in M1-05 via the sync workflow. |
| B3 | **No permission model.** There is no `permissions`/`role_permissions` table. `CurrentUser` returns role strings only. M1-03 has nothing to resolve. | schema.sql `school_roles` and `CurrentUser` schema | Depends on open question Q-ID-1 (fixed vs school-customisable roles). Reversible default: fixed system roles with code-defined permission sets. |
| B4 | **Invites are impossible in the data model.** `users.oidc_subject` is `NOT NULL` (schema.sql:28), yet `users.status` and membership status allow `INVITED`. | schema.sql:28, :40, :56 | Add a separate invitation table, or make the OIDC subject nullable until first login. Depends on Q-ID-2. |
| B5 | **The contract uses a 3.1-only construct.** `teachingAssignmentId: { oneOf: [Uuid, { type: 'null' }] }`. OpenAPI Generator `validate` does not flag it, but it is invalid 3.0.3 (ADR-010). | [verified] yaml:1143 | Use `allOf: [Uuid]` + `nullable: true`, or a plain `nullable` string with `format: uuid`. |

## 2. Contract issues (non-blocking for M0, fix as features touch them)

- **Error responses are mostly undeclared.**
  - 54/65 operations declare no 4xx, and 63/65 lack 401/403. There is no `default` response.
  - Consequence: the Dart client cannot deserialize `Problem` (RFC 7807, yaml ~1662) on most errors.
  - Fix: add 400/401/403/404/409 per operation as each slice is implemented, plus a catalogue of stable `Problem.code` values.
- **Three PATCH operations use `application/merge-patch+json`.**
  - Affected: yaml:139, 681, 932.
  - [verified] OpenAPI Generator 7.28 `dart-dio` warns that this media type is unsupported by default.
  - Fix: confirm the generated methods send the right `Content-Type` before implementing those slices, or switch to `application/json` with explicit patch DTOs.
- **`DELETE /devices` takes a JSON body** (yaml:957). Proxies and Dio handle this badly; prefer a path parameter.
- **Some success responses have no body:** `PUT /students/{id}/guardians` 200 and `POST /devices` 201.
- **Inline anonymous objects generate `…Inner` Dart classes.** Example: `CurrentUser.memberships` → promote it to a named `Membership` schema in M1.
- **`DashboardSummary.widgets[].value` is a primitive `oneOf`**, which generates a `OneOf` wrapper. Free-form `additionalProperties: true` (`CampusCreate.address`) generates `JsonObject`.
- **~15 response models use `allOf: [XCreate, …]`.** For example, `Student` inherits write-only `guardianIds`/`sectionId` and the create-time `required` list. Split request and response DTOs when implementing.
- **Weak typing:**
  - Page wrappers do not mark `items`/`page` as required, so the Dart fields are nullable.
  - Most `status` fields are bare strings with no enum.
  - Patch schemas cannot clear fields (no `nullable`).
- **Auth scheme:** `bearerAuth` is plain HTTP bearer. An `openIdConnect` scheme would document the OIDC flow better. Not blocking.
- **Clean:** all `$ref`s resolve, the 65 operationIds are unique, no request body carries `schoolId`, and `X-School-Id` is present on all school-scoped operations (except the `/me` problem in B2).

## 3. Schema ↔ API mismatches

- **Identity:**
  - `CurrentUser.phone` vs `users.phone_e164`.
  - Membership `roles: string[]` vs `school_roles.role_code`, with no enum.
  - No permission representation on either side.
- **Students:** `StudentCreate.sectionId/academicYearId/guardianIds` are not columns. They imply that the enrollment and guardian links are created in the same transaction. Model this explicitly.
- **Staff:** `StaffCreate.email/phone/roleCodes/inviteUser` have no backing columns and depend on B4.
- **Attendance:**
  - SQL has a `REOPENED` state, but there is no reopen/correct endpoint and no reason column.
  - The CLAUDE.md invariant ("finalized changes require reason, permission and audit") cannot be met as-is. Add a correction resource and `attendance_corrections` (or audit with reason) in M3-02.
  - `AttendanceSummary.threshold` defaults to 75 in the contract, while `attendance_policies` exists in SQL.
- **Learning resources and files:**
  - `uploaded_by_staff_id NOT NULL`, so an admin without a staff record cannot upload.
  - `FileUploadIntentRequest.purpose` has no column.
- **Assessments:**
  - `AssessmentCreate.questionIds` cannot carry the per-question `marks`/`display_order`.
  - `result_visibility` and `attempt_number` are not exposed.
- **Enums:** `QuestionPatch.difficulty` is untyped, while SQL enforces `EASY|MEDIUM|HARD`.

## 4. Flyway conversion feasibility

**Verdict: feasible, but not by copying the file.** No migration was created in M0. Flyway remains disabled (`quarkus.flyway.migrate-at-start=false`).

- **Ordering is correct.** The reviewer loaded the patched schema with every `SET FOREIGN_KEY_CHECKS` line removed, and all FKs resolved in file order. Drop `SET FOREIGN_KEY_CHECKS=0` (line 8) and the duplicate resets (lines 716, 847) from migrations.
- **Tenancy is enforced by composite foreign keys.**
  - Every FK between school-owned tables is composite: `(school_id, x)` → `(school_id, id)`. This is good, and should be kept.
  - About 15 single-column FKs point at the global `users` table, e.g. `students.user_id`, `staff.user_id`, `guardians.user_id`, `file_assets.uploaded_by_user_id`. These do not prove that the user is a member of that school.
  - Option: reference `school_memberships(school_id, id)` instead. This is a design decision for M1-03.
- **Pin charset and collation explicitly** in migrations (`DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci`). The schema currently inherits the server default. Decide which unique keys must be case- or accent-sensitive (codes, admission numbers).
- **Timestamps:**
  - The schema mixes `TIMESTAMP(6)` (session-time-zone conversion, 2038 limit) and `DATETIME(6)`. Standardise on `DATETIME(6)` in UTC and pin `connectionTimeZone=UTC` in the JDBC URL. The current URL uses `serverTimezone=UTC`.
  - Most tables lack `updated_at`/`version` for optimistic locking.
- **Constraints:**
  - `users.email` is globally unique. This breaks shared family emails and multiple identity providers (Q-ID-6).
  - `audit_events.school_id NOT NULL` prevents platform-level identity events, such as first login or a denied `X-School-Id`.
  - Many status columns lack CHECK constraints (`academic_years`, `sections`, `file_assets.scan_status`, `ai_jobs`, …).
- **Layout:**
  - Fold `ALTER TABLE question_bank_items` (line ~821) into its CREATE.
  - Role seeding belongs to school creation, not to a migration.

**Proposed migration plan (one slice per milestone, each tested against a fresh `mysql:8.4` via Dev Services, plus an upgrade from the previous version):**
1. `V1__identity_tenancy.sql`: `schools`, `users`, `school_memberships`, roles/permissions. This is M1 and needs B3/B4 decided first.
2. `V2__school_structure.sql`: campuses, academic years, grades, sections, subjects (M2-01/02).
3. `V3__people.sql`: students, guardians, staff, links, enrollments (M2-03..05).
4. Later milestones add attendance, files/resources, assignments, assessments, AI and audit tables as their slices land.

This keeps every migration reviewed and exercised by tests that use it, instead of shipping 46 unused tables in V1.
