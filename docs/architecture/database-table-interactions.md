# MySQL Table Interaction Diagrams — School Platform

**Source:** `database/reference/schema.sql` as of M0.1 (2026-12-16). It has 46 tables and 119 foreign keys, and loads on MySQL 8.4.
**Status:** This is a reference schema, **not** an approved Flyway migration. Tables move into per-milestone migrations from M1 onward (ADR-013). Section 9 lists the changes proposed for M1.

How to read the diagrams:
- **Columns shown:** each table shows its primary key, foreign keys and a few business columns. The full column list is in `schema.sql`.
- **`||--o{`:** one-to-many, where the child foreign key is NOT NULL.
- **`|o--o{`:** the child foreign key is nullable (optional parent).
- **`global` and `school`:** `global` marks a table that is not school-scoped (`users`, `user_devices`). Every other table has a `school_id` and is school-scoped.
- **Types:** every id is `bigint` (`BIGINT`, Java `long`; ADR-018) and `dt` is `DATETIME(6)` or `TIMESTAMP(6)`.

---

## 0. Tenant isolation pattern (applies to every school-owned table)

Every school-owned table:
1. has `school_id BIGINT NOT NULL` → `schools(id)`;
2. exposes `UNIQUE (school_id, id)`;
3. references other school-owned tables with a **composite** foreign key `(school_id, x_id) → parent(school_id, id)`.

The database therefore makes cross-school references impossible. For example, an attendance record can't point to a student from another school.

```mermaid
erDiagram
    schools ||--o{ sections : "school_id"
    schools ||--o{ students : "school_id"
    schools ||--o{ student_enrollments : "school_id"
    sections ||--o{ student_enrollments : "(school_id, section_id)"
    students ||--o{ student_enrollments : "(school_id, student_id)"
```

**Known gap:** about 15 columns reference the global `users` table with a **single-column** foreign key, such as `students.user_id`, `file_assets.uploaded_by_user_id` and `ai_jobs.requested_by_user_id`. These do not prove the user belongs to that school. ADR-013 (proposed) fixes this in M1 (section 9).

---

## 1. Domain overview (how the table groups depend on each other)

```mermaid
flowchart LR
    ID["Identity & tenancy<br/>schools · users · school_memberships<br/>platform_admins · membership_roles"]
    SC["School structure<br/>campuses · academic_years · grade_levels<br/>sections · subjects"]
    PE["People<br/>students · guardians · student_guardians<br/>staff · student_enrollments"]
    TE["Teaching<br/>teaching_assignments · timetable_entries"]
    AT["Attendance<br/>attendance_sessions · attendance_records<br/>leave_requests · attendance_policies<br/>attendance_alert_events"]
    FI["Files & content<br/>file_assets · learning_resources<br/>resource_targets"]
    AS["Assignments<br/>assignments · assignment_files<br/>assignment_submissions · submission_files"]
    AE["Assessment & AI<br/>ai_jobs · question_bank_items · question_options<br/>assessments · assessment_questions<br/>assessment_attempts · attempt_answers"]
    CM["Communication<br/>announcements · announcement_targets<br/>notifications · notification_deliveries · user_devices"]
    PL["Platform, audit & privacy<br/>audit_events · consent_records · privacy_requests<br/>outbox_events · idempotency_records"]

    SC --> ID
    PE --> ID
    PE --> SC
    TE --> SC
    TE --> PE
    AT --> TE
    AT --> PE
    AT --> CM
    FI --> SC
    FI --> PE
    AS --> TE
    AS --> FI
    AS --> PE
    AE --> TE
    AE --> FI
    AE --> PE
    CM --> SC
    CM --> ID
    PL --> ID
    PL --> PE
```

An arrow means the group on the left has foreign keys pointing at tables in the group on the right.

---

## 2. Identity & tenancy

```mermaid
erDiagram
    schools {
        bigint id PK
        varchar code UK
        varchar name
        varchar board
        varchar timezone
        varchar status
    }
    users {
        bigint id PK "global"
        varchar oidc_issuer UK "UQ(issuer, subject)"
        varchar oidc_subject UK
        varchar email UK "unique today - see Q-ID-6"
        varchar phone_e164
        varchar full_name
        varchar status
    }
    school_memberships {
        bigint id PK
        bigint school_id FK
        bigint user_id FK "UQ(school_id, user_id)"
        varchar status
        dt joined_at
    }
    membership_roles {
        bigint school_id FK
        bigint membership_id FK
        varchar role_code PK "fixed set, CHECK (V1, V3)"
        bigint assigned_by_membership_id FK "nullable"
        dt assigned_at
    }
    user_devices {
        bigint id PK "global"
        bigint user_id FK
        varchar platform
        varchar fcm_token UK
        dt revoked_at
    }

    schools ||--o{ school_memberships : "has members"
    users ||--o{ school_memberships : "belongs to schools"
    school_memberships ||--o{ membership_roles : "holds"
    school_memberships |o--o{ membership_roles : "assigned_by"
    users ||--o{ user_devices : "registers"
```

**How it is used**
- **Every request:** `users` is looked up by `(oidc_issuer, oidc_subject)`. Then `school_memberships` is looked up by `(X-School-Id, user_id)`, and must have status ACTIVE in an ACTIVE `schools` row. Roles come from `membership_roles.role_code` (a fixed set; permissions are defined in code).
- **`GET /me`:** reads the user's active memberships across all schools, with no school header.

---

## 3. School structure & people

```mermaid
erDiagram
    schools ||--o{ campuses : ""
    schools ||--o{ academic_years : ""
    schools ||--o{ grade_levels : ""
    schools ||--o{ subjects : ""
    campuses ||--o{ sections : "campus_id"
    grade_levels ||--o{ sections : "grade_level_id"

    campuses ||--o{ students : "campus_id"
    campuses ||--o{ staff : "campus_id"
    users |o--o{ students : "user_id (nullable)"
    users |o--o{ guardians : "user_id (nullable)"
    users |o--o{ staff : "user_id (nullable)"

    students ||--o{ student_guardians : ""
    guardians ||--o{ student_guardians : ""

    students ||--o{ student_enrollments : ""
    academic_years ||--o{ student_enrollments : ""
    sections ||--o{ student_enrollments : ""

    campuses {
        bigint id PK
        bigint school_id FK
        varchar code "UQ(school_id, code)"
        json address_json
        boolean is_default
    }
    academic_years {
        bigint id PK
        bigint school_id FK
        varchar name "UQ(school_id, name)"
        date starts_on
        date ends_on
        boolean is_current
    }
    grade_levels {
        bigint id PK
        bigint school_id FK
        varchar code
        int display_order
    }
    sections {
        bigint id PK
        bigint school_id FK
        bigint campus_id FK
        bigint grade_level_id FK
        varchar name "UQ(school, grade, name)"
        int capacity
    }
    subjects {
        bigint id PK
        bigint school_id FK
        varchar code
        varchar name
    }
    students {
        bigint id PK
        bigint school_id FK
        bigint campus_id FK
        bigint user_id FK "nullable - student login"
        varchar admission_number "UQ(school_id, admission_number)"
        date date_of_birth
        varchar status
    }
    guardians {
        bigint id PK
        bigint school_id FK
        bigint user_id FK "nullable until linked"
        varchar full_name
        varchar email
        varchar phone_e164
    }
    student_guardians {
        bigint school_id FK
        bigint student_id FK
        bigint guardian_id FK
        varchar relationship
        boolean is_primary
        boolean can_pick_up
    }
    staff {
        bigint id PK
        bigint school_id FK
        bigint campus_id FK
        bigint user_id FK "nullable until linked"
        varchar employee_number "UQ(school_id, employee_number)"
        varchar designation
    }
    student_enrollments {
        bigint id PK
        bigint school_id FK
        bigint student_id FK
        bigint academic_year_id FK
        bigint section_id FK
        varchar roll_number
        varchar status "UQ(school, student, year)"
    }
```

**How it is used**
- **Parent access:** every child-specific request checks `student_guardians` for a link between the guardian (via `guardians.user_id`) and the student.
- **Class roster:** `student_enrollments` filtered by `section_id`, `academic_year_id` and active status. There is one enrollment per student per academic year.
- **Pre-created records:** `staff`, `guardians` and `students` can exist before any login. In that case `user_id` is NULL. ADR-012 (proposed) links them through invitations.

---

## 4. Teaching & timetable

```mermaid
erDiagram
    academic_years ||--o{ teaching_assignments : ""
    sections ||--o{ teaching_assignments : ""
    subjects ||--o{ teaching_assignments : ""
    staff ||--o{ teaching_assignments : "teacher"
    teaching_assignments ||--o{ timetable_entries : ""
    academic_years ||--o{ timetable_entries : ""

    teaching_assignments {
        bigint id PK
        bigint school_id FK
        bigint academic_year_id FK
        bigint section_id FK
        bigint subject_id FK
        bigint staff_id FK
        boolean is_class_teacher
        varchar status "UQ(school, year, section, subject, staff)"
    }
    timetable_entries {
        bigint id PK
        bigint school_id FK
        bigint academic_year_id FK
        bigint teaching_assignment_id FK
        tinyint weekday
        tinyint period_number
        time starts_at
        time ends_at
    }
```

`teaching_assignments` is the hub table. Attendance, assignments and assessments all hang off it, and it is how the backend decides "is this teacher allowed to act on this section and subject?"

---

## 5. Attendance

```mermaid
erDiagram
    sections ||--o{ attendance_sessions : ""
    academic_years ||--o{ attendance_sessions : ""
    teaching_assignments |o--o{ attendance_sessions : "nullable (class-teacher session)"
    staff ||--o{ attendance_sessions : "marked_by"
    staff |o--o{ attendance_sessions : "finalized_by (nullable)"
    attendance_sessions ||--o{ attendance_records : ""
    students ||--o{ attendance_records : ""

    students ||--o{ leave_requests : ""
    users ||--o{ leave_requests : "requested_by"
    users |o--o{ leave_requests : "reviewed_by"

    academic_years ||--o{ attendance_policies : ""
    grade_levels |o--o{ attendance_policies : "nullable = all grades"
    attendance_policies ||--o{ attendance_alert_events : ""
    students ||--o{ attendance_alert_events : ""
    notifications |o--o{ attendance_alert_events : "nullable"

    attendance_sessions {
        bigint id PK
        bigint school_id FK
        bigint academic_year_id FK
        bigint section_id FK
        bigint teaching_assignment_id FK "nullable"
        date attendance_date
        varchar period_label "UQ(school, section, date, period)"
        varchar status "DRAFT / FINALIZED / REOPENED"
        bigint marked_by_staff_id FK
        bigint finalized_by_staff_id FK "nullable"
        dt finalized_at
    }
    attendance_records {
        bigint id PK
        bigint school_id FK
        bigint attendance_session_id FK
        bigint student_id FK "UQ(school, session, student)"
        varchar attendance_status
        varchar note
    }
    leave_requests {
        bigint id PK
        bigint school_id FK
        bigint student_id FK
        bigint requested_by_user_id FK
        date starts_on
        date ends_on
        varchar status
        bigint reviewed_by_user_id FK "nullable"
    }
    attendance_policies {
        bigint id PK
        bigint school_id FK
        bigint academic_year_id FK
        bigint grade_level_id FK "nullable"
        decimal minimum_percentage
        decimal warning_percentage
    }
    attendance_alert_events {
        bigint id PK
        bigint school_id FK
        bigint student_id FK
        bigint policy_id FK
        bigint notification_id FK "nullable"
        decimal attendance_percentage_snapshot
    }
```

**Gap:** there is no reason column and no correction table for changes to finalized attendance, so that is enforced through `audit_events` only. A correction model is planned for M3-02 (Q-ATT-1).

---

## 6. Files, learning resources & assignments

```mermaid
erDiagram
    users ||--o{ file_assets : "uploaded_by (global FK)"
    academic_years ||--o{ learning_resources : ""
    subjects ||--o{ learning_resources : ""
    staff ||--o{ learning_resources : "uploaded_by_staff"
    file_assets |o--o{ learning_resources : "nullable (or external_url)"
    learning_resources ||--o{ resource_targets : ""
    sections ||--o{ resource_targets : ""

    teaching_assignments ||--o{ assignments : ""
    staff ||--o{ assignments : "created_by"
    assignments ||--o{ assignment_files : ""
    file_assets ||--o{ assignment_files : ""
    assignments ||--o{ assignment_submissions : ""
    students ||--o{ assignment_submissions : ""
    staff |o--o{ assignment_submissions : "reviewed_by"
    assignment_submissions ||--o{ submission_files : ""
    file_assets ||--o{ submission_files : ""

    file_assets {
        bigint id PK
        bigint school_id FK
        bigint uploaded_by_user_id FK
        varchar storage_provider
        varchar bucket_name
        varchar object_key "ascii_bin, UQ(provider, bucket, key)"
        varchar mime_type
        bigint size_bytes
        char sha256_hex
        varchar scan_status
    }
    learning_resources {
        bigint id PK
        bigint school_id FK
        bigint academic_year_id FK
        bigint subject_id FK
        bigint uploaded_by_staff_id FK
        bigint file_asset_id FK "nullable"
        varchar title
        varchar status
        dt published_at
    }
    resource_targets {
        bigint school_id FK
        bigint resource_id FK
        bigint section_id FK
    }
    assignments {
        bigint id PK
        bigint school_id FK
        bigint teaching_assignment_id FK
        bigint created_by_staff_id FK
        varchar title
        dt due_at
        decimal max_marks
    }
    assignment_files {
        bigint school_id FK
        bigint assignment_id FK
        bigint file_asset_id FK
    }
    assignment_submissions {
        bigint id PK
        bigint school_id FK
        bigint assignment_id FK
        bigint student_id FK "UQ(school, assignment, student)"
        varchar status
        decimal marks_awarded
        bigint reviewed_by_staff_id FK "nullable"
    }
    submission_files {
        bigint school_id FK
        bigint submission_id FK
        bigint file_asset_id FK
    }
```

**How it is used**
- **`file_assets` holds metadata only.** The bytes live in private object storage under a server-generated `object_key`.
- **Downloads:** check visibility first (published resource targeted at the student's section, or the requester's own submission), then issue a short-lived signed URL.

---

## 7. Assessment & AI

```mermaid
erDiagram
    users ||--o{ ai_jobs : "requested_by"
    users |o--o{ ai_jobs : "reviewed_by"
    learning_resources |o--o{ ai_jobs : "source (nullable)"

    subjects ||--o{ question_bank_items : ""
    staff ||--o{ question_bank_items : "created_by"
    learning_resources |o--o{ question_bank_items : "source (nullable)"
    ai_jobs |o--o{ question_bank_items : "provenance (nullable)"
    question_bank_items ||--o{ question_options : ""

    teaching_assignments ||--o{ assessments : ""
    staff ||--o{ assessments : "created_by"
    assessments ||--o{ assessment_questions : ""
    question_bank_items ||--o{ assessment_questions : ""

    assessments ||--o{ assessment_attempts : ""
    students ||--o{ assessment_attempts : ""
    staff |o--o{ assessment_attempts : "reviewed_by"
    assessment_attempts ||--o{ attempt_answers : ""
    question_bank_items ||--o{ attempt_answers : ""
    question_options |o--o{ attempt_answers : "selected (nullable)"

    ai_jobs {
        bigint id PK
        bigint school_id FK
        bigint requested_by_user_id FK
        bigint source_resource_id FK "nullable"
        varchar job_type
        varchar status
        varchar provider
        varchar model_name
        varchar prompt_version
        char input_hash
        json result_json
        decimal estimated_cost
    }
    question_bank_items {
        bigint id PK
        bigint school_id FK
        bigint subject_id FK
        bigint created_by_staff_id FK
        bigint source_resource_id FK "nullable"
        bigint ai_job_id FK "nullable"
        varchar question_type
        varchar difficulty "EASY / MEDIUM / HARD"
        decimal marks
        varchar status
    }
    question_options {
        bigint id PK
        bigint school_id FK
        bigint question_id FK
        varchar option_key "UQ(school, question, key)"
        boolean is_correct
    }
    assessments {
        bigint id PK
        bigint school_id FK
        bigint teaching_assignment_id FK
        bigint created_by_staff_id FK
        varchar assessment_type
        dt starts_at
        dt ends_at
        decimal total_marks
        varchar result_visibility
        varchar status
    }
    assessment_questions {
        bigint school_id FK
        bigint assessment_id FK
        bigint question_id FK
        smallint display_order "UQ(school, assessment, order)"
        decimal marks
    }
    assessment_attempts {
        bigint id PK
        bigint school_id FK
        bigint assessment_id FK
        bigint student_id FK
        smallint attempt_number "UQ(school, assessment, student, n)"
        varchar status
        decimal score
    }
    attempt_answers {
        bigint id PK
        bigint school_id FK
        bigint attempt_id FK
        bigint question_id FK "UQ(school, attempt, question)"
        bigint selected_option_id FK "nullable"
        decimal marks_awarded
        boolean is_correct
    }
```

**Provenance:** `question_bank_items.ai_job_id` records where an AI-drafted question came from. AI output lands only in `ai_jobs.result_json` until a teacher approves it into `question_bank_items` (ADR-006).

---

## 8. Communication, audit, privacy & platform

```mermaid
erDiagram
    users ||--o{ announcements : "created_by"
    announcements ||--o{ announcement_targets : ""
    sections ||--o{ announcement_targets : ""
    users ||--o{ notifications : "recipient"
    notifications ||--o{ notification_deliveries : ""

    users |o--o{ audit_events : "actor (nullable)"
    students ||--o{ consent_records : ""
    guardians ||--o{ consent_records : ""
    users ||--o{ privacy_requests : "requester"
    students |o--o{ privacy_requests : "nullable"
    users ||--o{ idempotency_records : ""
    schools ||--o{ outbox_events : ""

    announcements {
        bigint id PK
        bigint school_id FK
        bigint created_by_user_id FK
        varchar audience_type
        dt publish_at
        varchar status
    }
    announcement_targets {
        bigint school_id FK
        bigint announcement_id FK
        bigint section_id FK
    }
    notifications {
        bigint id PK
        bigint school_id FK
        bigint recipient_user_id FK
        varchar notification_type
        varchar source_type
        bigint source_id "polymorphic, no FK"
        dt read_at
    }
    notification_deliveries {
        bigint id PK
        bigint school_id FK
        bigint notification_id FK
        varchar channel "PUSH / EMAIL / SMS"
        varchar status
        smallint attempts
    }
    audit_events {
        bigint id PK
        bigint school_id FK "NOT NULL today - see 9"
        bigint actor_user_id FK "nullable"
        varchar action_code
        varchar entity_type
        bigint entity_id
        varchar request_id
        json before_json
        json after_json
    }
    consent_records {
        bigint id PK
        bigint school_id FK
        bigint student_id FK
        bigint guardian_id FK
        varchar purpose_code
        varchar notice_version
        varchar status
    }
    privacy_requests {
        bigint id PK
        bigint school_id FK
        bigint requester_user_id FK
        bigint student_id FK "nullable"
        varchar request_type
        dt due_at
    }
    outbox_events {
        bigint id PK
        bigint school_id FK
        varchar aggregate_type
        bigint aggregate_id
        varchar event_type
        json payload_json
        varchar status
        smallint attempts
    }
    idempotency_records {
        bigint id PK
        bigint school_id FK
        bigint user_id FK
        varchar idempotency_key "UQ(school, user, operation, key)"
        char request_hash
        json response_json
    }
```

---

## 9. Workflow → table interaction matrix

R = read, W = insert or update.

| Workflow (API) | Tables touched, in order |
|---|---|
| Any school-scoped request | R `users` (issuer, subject) → R `school_memberships` (school, user, ACTIVE) → R `schools` (ACTIVE) → R `membership_roles` (role_code) |
| `GET /me` | R `users` → R `school_memberships` (all schools) → R `schools` (names, status) → R roles |
| Admit student + enroll (`POST /students`, `/student-enrollments`) | W `students` → W `student_guardians` (+ W `guardians`) → W `student_enrollments` (one per year) → W `audit_events` |
| Assign teacher (`POST /teaching-assignments`) | R `staff`, `sections`, `subjects`, `academic_years` → W `teaching_assignments` |
| Open attendance (`POST /attendance/sessions`) | R `teaching_assignments` (teacher ↔ section) → W `attendance_sessions` (DRAFT) |
| Mark attendance (`PUT …/records`) | R `student_enrollments` (roster) → W `attendance_records` (unique per student) → W `idempotency_records` if queued offline |
| Finalize attendance | W `attendance_sessions` (FINALIZED, finalized_by, at) → W `audit_events` → W `outbox_events` |
| Attendance threshold alert (worker) | R `attendance_records`, `attendance_policies` → W `notifications` → W `attendance_alert_events` → W `notification_deliveries` |
| Leave request + decision | W `leave_requests` (parent, after a `student_guardians` check) → W `leave_requests` reviewed_by → W `audit_events` |
| File upload (`/files/upload-intents`, `/complete`) | W `file_assets` (PENDING) → object storage PUT → W `file_assets` (UPLOADED, scan_status) → W `outbox_events` (scan) |
| Publish resource (`POST /resources`) | R `file_assets` → W `learning_resources` → W `resource_targets` → W `outbox_events` (notify) |
| Homework submit / review | R `student_enrollments` → W `assignment_submissions` → W `submission_files` → W submission (marks, reviewer) |
| AI question generation | W `ai_jobs` (QUEUED) + W `outbox_events` (same transaction) → worker W `ai_jobs.result_json` → teacher review W `question_bank_items` (`ai_job_id`) + W `question_options` |
| Publish assessment | R `question_bank_items` → W `assessments` → W `assessment_questions` → W status PUBLISHED → W `outbox_events` |
| Attempt + submit | W `assessment_attempts` → W `attempt_answers` → W attempt score/status |
| Announcement | W `announcements` → W `announcement_targets` → worker W `notifications` → W `notification_deliveries` (R `user_devices` for push) |
| Register device (`POST /devices`) | W `user_devices` (global, unique `fcm_token`) |

---

## 10. Proposed M1 changes (not in `schema.sql` yet)

These come from ADR-011, ADR-012 and ADR-013. They are **PROPOSED**, pending Q-ID-1, Q-ID-2 and Q-ID-6, and are tested only in scratch MySQL. They land with `V1__identity_tenancy.sql` once approved.

```mermaid
erDiagram
    schools ||--o{ school_invitations : ""
    staff |o--o{ school_invitations : "target (STAFF)"
    guardians |o--o{ school_invitations : "target (GUARDIAN)"
    school_memberships ||--o{ school_invitations : "created_by_membership"
    users |o--o{ school_invitations : "accepted_by"

    school_memberships ||--o{ students : "(school_id, user_id) composite FK"
    school_memberships ||--o{ staff : "(school_id, user_id) composite FK"
    school_memberships ||--o{ guardians : "(school_id, user_id) composite FK"

    school_invitations {
        bigint id PK
        bigint school_id FK
        varchar subject_type "STAFF / GUARDIAN"
        bigint staff_id FK "exactly one of staff / guardian"
        bigint guardian_id FK
        char token_hash UK "SHA-256, ascii_bin, never raw"
        varchar role_code
        bigint created_by_membership_id FK
        dt expires_at "default +7 days"
        dt accepted_at
        bigint accepted_by_user_id FK
        dt revoked_at
    }
```

| Change | Why | Evidence |
|---|---|---|
| Add `school_invitations` and drop `INVITED` from `users.status` and `school_memberships.status` | Invites without nullable OIDC subjects (B4) | Loads on 8.4. One active invite per target via a generated column + unique key. |
| Replace the single-column `user_id` foreign keys on `students`, `staff` and `guardians` with a composite `(school_id, user_id) → school_memberships(school_id, user_id)` | Prove the linked user is a member of that school (N2) | A cross-school user is rejected with ERROR 1452. A NULL `user_id` still allowed. |
| Make `audit_events.school_id` nullable | Platform-level events such as first login or a denied school header (N3) | Loads. The foreign key is still enforced when not NULL. |
| Drop `UNIQUE users.email` and make it a plain index | Shared family emails. Identity is `(issuer, subject)` (N1, Q-ID-6). | — |
| Pin utf8mb4 / `utf8mb4_0900_ai_ci`. Convert `TIMESTAMP(6)` to `DATETIME(6)` in UTC. | Predictable collation, no 2038 limit (N4) | — |
| Constrain `membership_roles.role_code` to the fixed role set | Fixed roles with permissions defined in code (B3, Q-ID-1) | — |

Composite foreign keys prove a membership **exists**, not that it is **active**. The application still checks membership status on every request.
