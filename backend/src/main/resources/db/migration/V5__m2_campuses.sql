-- V5 (M2-01): campuses (ADR-027).
-- Forward-only: never edit this file once applied or committed. Fix forward with V6+.
--
-- * School-owned: school_id with a RESTRICT FK, codes unique per school, and UNIQUE (school_id, id) as the
--   target of composite tenant-aware FKs from M2-02 onwards (sections, students, staff).
-- * code uses the table collation (utf8mb4_0900_ai_ci), so 'main' and 'MAIN' collide in the unique key;
--   the CHECK ('c' flag, case-sensitive) only admits upper case anyway. Codes are immutable (application).
-- * "At most one default per school": functional unique key on (CASE WHEN is_default THEN school_id END).
--   Non-default rows yield NULL, and NULLs never collide. MySQL adds a hidden generated column for it;
--   it must not be mapped in JPA.
-- * "The default is ACTIVE": ck_campuses_default_active. "At least one default once a campus exists" is
--   enforced by the application (the first campus becomes the default).
-- * The address is explicit columns (filterable, CHECK-able). state_code is the ISO 3166-2:IN suffix.
-- * No backfill: no deployed database exists. The dev seed adds a MAIN default campus per seed school,
--   and the application accepts a school with zero campuses.

CREATE TABLE campuses (
  id            BIGINT       NOT NULL AUTO_INCREMENT,
  school_id     BIGINT       NOT NULL,
  code          VARCHAR(20)  NOT NULL,
  name          VARCHAR(160) NOT NULL,
  is_default    BOOLEAN      NOT NULL DEFAULT FALSE,
  address_line1 VARCHAR(200) NULL,
  address_line2 VARCHAR(200) NULL,
  city          VARCHAR(100) NULL,
  district      VARCHAR(100) NULL,
  state_code    VARCHAR(2)   CHARACTER SET ascii COLLATE ascii_bin NULL,
  pin_code      VARCHAR(6)   CHARACTER SET ascii COLLATE ascii_bin NULL,
  map_url       VARCHAR(500) CHARACTER SET ascii COLLATE ascii_bin NULL,
  status        VARCHAR(20)  CHARACTER SET ascii COLLATE ascii_bin NOT NULL DEFAULT 'ACTIVE',
  version       BIGINT       NOT NULL DEFAULT 0,
  created_at    DATETIME(6)  NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at    DATETIME(6)  NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_campuses_school_code (school_id, code),
  -- Target of tenant-aware composite foreign keys (school_id, campus_id).
  UNIQUE KEY uq_campuses_school_id (school_id, id),
  UNIQUE KEY uq_campuses_one_default_per_school ((CASE WHEN is_default THEN school_id END)),
  CONSTRAINT fk_campuses_school FOREIGN KEY (school_id) REFERENCES schools (id)
    ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT ck_campuses_code CHECK (REGEXP_LIKE(code, '^[A-Z0-9][A-Z0-9-]{1,19}$', 'c')),
  CONSTRAINT ck_campuses_status CHECK (CAST(status AS BINARY) IN ('ACTIVE','INACTIVE')),
  CONSTRAINT ck_campuses_default_active CHECK (is_default = FALSE OR CAST(status AS BINARY) = 'ACTIVE'),
  CONSTRAINT ck_campuses_state_code CHECK (state_code IS NULL OR REGEXP_LIKE(state_code, '^[A-Z]{2}$', 'c')),
  CONSTRAINT ck_campuses_pin_code CHECK (pin_code IS NULL OR REGEXP_LIKE(pin_code, '^[1-9][0-9]{5}$', 'c'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
