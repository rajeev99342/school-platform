-- V1 (M1-07): identity and tenancy tables.
-- Decisions: ADR-003, ADR-011, ADR-013 (M1 refinements), ADR-014, ADR-015; owner decisions Q-ID-1..6.
-- Forward-only: never edit this file once applied or committed. Fix forward with V2+.
-- Edited once before first commit/deployment (ADR-018, owner decision 2026-12-17): UUID CHAR(36) keys
-- replaced by BIGINT. Local dev databases created before that change must be recreated.
--
-- Conventions (ADR-013/015):
--   * Every table pins utf8mb4 / utf8mb4_0900_ai_ci; OIDC identifiers, codes and statuses use ascii_bin.
--   * Every id is BIGINT (Java long). Primary keys are AUTO_INCREMENT; foreign keys are BIGINT (ADR-018).
--   * All timestamps are DATETIME(6) in UTC. The JDBC session time zone is forced to UTC
--     (connectionTimeZone=UTC, forceConnectionTimeZoneToSession=true), so CURRENT_TIMESTAMP(6) defaults are UTC.
--   * Composite (school_id, x) foreign keys prove a row exists in the same school, not that it is active.
--     Membership and school status are still checked by the application on every request (M1-04, Q-ID-5).
--   * No SET FOREIGN_KEY_CHECKS: tables are created in dependency order.

CREATE TABLE schools (
  id               BIGINT       NOT NULL AUTO_INCREMENT,
  code             VARCHAR(40)  NOT NULL,
  name             VARCHAR(200) NOT NULL,
  board            VARCHAR(40)  NULL,
  timezone         VARCHAR(64)  CHARACTER SET ascii COLLATE ascii_bin NOT NULL DEFAULT 'Asia/Kolkata',
  default_language VARCHAR(10)  CHARACTER SET ascii COLLATE ascii_bin NOT NULL DEFAULT 'en',
  status           VARCHAR(20)  CHARACTER SET ascii COLLATE ascii_bin NOT NULL DEFAULT 'ACTIVE',
  version          BIGINT       NOT NULL DEFAULT 0,
  created_at       DATETIME(6)  NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at       DATETIME(6)  NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  -- School codes are unique case- and accent-insensitively (utf8mb4_0900_ai_ci).
  UNIQUE KEY uq_schools_code (code),
  CONSTRAINT ck_schools_status CHECK (status IN ('ACTIVE','SUSPENDED','CLOSED'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Global (not school-scoped). Identity is (oidc_issuer, oidc_subject) only (ADR-011, Q-ID-6).
-- OIDC iss/sub are case-sensitive ASCII, hence ascii_bin. No email or phone columns (ADR-015):
-- the phone is the IdP login credential and contact details belong to school records (M2).
-- A row is created only after an authenticated login, so there is no INVITED status (ADR-012).
CREATE TABLE users (
  id            BIGINT       NOT NULL AUTO_INCREMENT,
  oidc_issuer   VARCHAR(255) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  oidc_subject  VARCHAR(255) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  display_name  VARCHAR(180) NULL,
  status        VARCHAR(20)  CHARACTER SET ascii COLLATE ascii_bin NOT NULL DEFAULT 'ACTIVE',
  last_login_at DATETIME(6)  NULL,
  version       BIGINT       NOT NULL DEFAULT 0,
  created_at    DATETIME(6)  NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at    DATETIME(6)  NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_users_oidc_identity (oidc_issuer, oidc_subject),
  CONSTRAINT ck_users_status CHECK (status IN ('ACTIVE','LOCKED','DISABLED'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- App-owned platform administrator registry (Q-ID-4). IdP roles are never used for authorization (ADR-014).
-- Platform admins manage schools and their status only; they get no school or student data access.
CREATE TABLE platform_admins (
  user_id            BIGINT      NOT NULL,
  granted_at         DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  granted_by_user_id BIGINT      NULL,
  PRIMARY KEY (user_id),
  KEY ix_platform_admins_granted_by (granted_by_user_id),
  CONSTRAINT fk_platform_admins_user       FOREIGN KEY (user_id)            REFERENCES users (id),
  CONSTRAINT fk_platform_admins_granted_by FOREIGN KEY (granted_by_user_id) REFERENCES users (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- One membership per (school, user). Rows are suspended or removed, never deleted.
CREATE TABLE school_memberships (
  id                BIGINT      NOT NULL AUTO_INCREMENT,
  school_id         BIGINT      NOT NULL,
  user_id           BIGINT      NOT NULL,
  status            VARCHAR(20) CHARACTER SET ascii COLLATE ascii_bin NOT NULL DEFAULT 'ACTIVE',
  joined_at         DATETIME(6) NULL,
  status_changed_at DATETIME(6) NULL,
  version           BIGINT      NOT NULL DEFAULT 0,
  created_at        DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at        DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_school_memberships_school_user (school_id, user_id),
  -- Target of tenant-aware composite foreign keys (school_id, membership_id).
  UNIQUE KEY uq_school_memberships_school_id (school_id, id),
  -- GET /me: a user's memberships across all schools.
  KEY ix_school_memberships_user_status (user_id, status),
  CONSTRAINT fk_school_memberships_school FOREIGN KEY (school_id) REFERENCES schools (id),
  CONSTRAINT fk_school_memberships_user   FOREIGN KEY (user_id)   REFERENCES users (id),
  CONSTRAINT ck_school_memberships_status CHECK (status IN ('ACTIVE','SUSPENDED','REMOVED'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Fixed system roles (Q-ID-1): permissions per role are defined in code. Several roles per membership (Q-ID-3).
-- PLATFORM_SUPER_ADMIN is never a school role (see platform_admins).
CREATE TABLE membership_roles (
  school_id                 BIGINT      NOT NULL,
  membership_id             BIGINT      NOT NULL,
  role_code                 VARCHAR(40) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  assigned_by_membership_id BIGINT      NULL,
  assigned_at               DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (school_id, membership_id, role_code),
  KEY ix_membership_roles_assigned_by (school_id, assigned_by_membership_id),
  CONSTRAINT fk_membership_roles_membership  FOREIGN KEY (school_id, membership_id)
    REFERENCES school_memberships (school_id, id),
  CONSTRAINT fk_membership_roles_assigned_by FOREIGN KEY (school_id, assigned_by_membership_id)
    REFERENCES school_memberships (school_id, id),
  CONSTRAINT ck_membership_roles_role_code CHECK (role_code IN ('SCHOOL_ADMIN','PRINCIPAL','TEACHER','STUDENT','PARENT'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Append-only audit trail. school_id is NULL for platform-level events (first login, denied X-School-Id).
-- acting_for_* records a parent using a linked child's student view; acting_for_id has no FK because
-- students is an M2 table and audit rows are history. Payloads must never contain tokens, token hashes,
-- contact details or answers (ADR-015). Production runtime user: INSERT/SELECT only on this table.
CREATE TABLE audit_events (
  id              BIGINT       NOT NULL AUTO_INCREMENT,
  school_id       BIGINT       NULL,
  actor_user_id   BIGINT       NULL,
  acting_for_type VARCHAR(20)  CHARACTER SET ascii COLLATE ascii_bin NULL,
  acting_for_id   BIGINT       NULL,
  action_code     VARCHAR(100) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  outcome         VARCHAR(10)  CHARACTER SET ascii COLLATE ascii_bin NOT NULL DEFAULT 'SUCCESS',
  entity_type     VARCHAR(80)  CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  entity_id       BIGINT       NULL,
  reason          VARCHAR(500) NULL,
  request_id      VARCHAR(80)  CHARACTER SET ascii COLLATE ascii_bin NULL,
  before_json     JSON         NULL,
  after_json      JSON         NULL,
  ip_address      VARCHAR(45)  CHARACTER SET ascii COLLATE ascii_bin NULL,
  user_agent      VARCHAR(500) NULL,
  occurred_at     DATETIME(6)  NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  KEY ix_audit_events_school_entity (school_id, entity_type, entity_id, occurred_at),
  KEY ix_audit_events_school_actor  (school_id, actor_user_id, occurred_at),
  KEY ix_audit_events_actor         (actor_user_id, occurred_at),
  KEY ix_audit_events_occurred      (occurred_at),
  CONSTRAINT fk_audit_events_school FOREIGN KEY (school_id)     REFERENCES schools (id),
  CONSTRAINT fk_audit_events_actor  FOREIGN KEY (actor_user_id) REFERENCES users (id),
  CONSTRAINT ck_audit_events_outcome CHECK (outcome IN ('SUCCESS','DENIED','FAILED')),
  CONSTRAINT ck_audit_events_acting_for CHECK (
    (acting_for_type IS NULL AND acting_for_id IS NULL)
    OR (acting_for_type = 'STUDENT' AND acting_for_id IS NOT NULL
        AND school_id IS NOT NULL AND actor_user_id IS NOT NULL)
  )
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
