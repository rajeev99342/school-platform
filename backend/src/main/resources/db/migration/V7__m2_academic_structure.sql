-- V7 (M2-02): academic years, grade levels, sections, subjects (ADR-030).
-- Forward-only: never edit this file once applied or committed. Fix forward with V8+.
--
-- * Every table is school-owned: school_id with a RESTRICT FK, UNIQUE (school_id, id) as the target of
--   tenant-aware composite FKs, version for optimistic locking, UTC DATETIME(6) timestamps.
-- * Names and codes use the table collation (utf8mb4_0900_ai_ci), so uniqueness is case-insensitive.
--   Codes are additionally CHECKed upper case ('c' flag = case-sensitive) and are immutable (application).
-- * status columns are ascii_bin and CHECKed through CAST(.. AS BINARY) like V5.
-- * "At most one current year per school": functional unique key on (CASE WHEN is_current THEN school_id END);
--   non-current rows yield NULL and never collide. MySQL adds a hidden generated column; do not map it in JPA.
-- * Date overlap between non-archived years cannot be expressed in MySQL; the application checks it under a
--   school row lock. Grade display_order uniqueness means reordering needs the application to avoid transient
--   collisions (use a free slot or swap via a temporary value).
-- * Sections are per academic year (Q-ACAD-1): year, grade and campus are tenant-aware composite FKs.

CREATE TABLE academic_years (
  id         BIGINT      NOT NULL AUTO_INCREMENT,
  school_id  BIGINT      NOT NULL,
  name       VARCHAR(80) NOT NULL,
  starts_on  DATE        NOT NULL,
  ends_on    DATE        NOT NULL,
  is_current BOOLEAN     NOT NULL DEFAULT FALSE,
  status     VARCHAR(20) CHARACTER SET ascii COLLATE ascii_bin NOT NULL DEFAULT 'PLANNED',
  version    BIGINT      NOT NULL DEFAULT 0,
  created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_academic_years_school_name (school_id, name),
  UNIQUE KEY uq_academic_years_school_id (school_id, id),
  UNIQUE KEY uq_academic_years_one_current_per_school ((CASE WHEN is_current THEN school_id END)),
  CONSTRAINT fk_academic_years_school FOREIGN KEY (school_id) REFERENCES schools (id)
    ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT ck_academic_years_dates CHECK (ends_on > starts_on),
  CONSTRAINT ck_academic_years_status CHECK (CAST(status AS BINARY) IN ('PLANNED','ACTIVE','ARCHIVED')),
  CONSTRAINT ck_academic_years_current_not_archived CHECK (NOT (is_current AND CAST(status AS BINARY) = 'ARCHIVED'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE grade_levels (
  id            BIGINT      NOT NULL AUTO_INCREMENT,
  school_id     BIGINT      NOT NULL,
  code          VARCHAR(20) NOT NULL,
  name          VARCHAR(80) NOT NULL,
  display_order INT         NOT NULL,
  status        VARCHAR(20) CHARACTER SET ascii COLLATE ascii_bin NOT NULL DEFAULT 'ACTIVE',
  version       BIGINT      NOT NULL DEFAULT 0,
  created_at    DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at    DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_grade_levels_school_code (school_id, code),
  UNIQUE KEY uq_grade_levels_school_order (school_id, display_order),
  UNIQUE KEY uq_grade_levels_school_id (school_id, id),
  CONSTRAINT fk_grade_levels_school FOREIGN KEY (school_id) REFERENCES schools (id)
    ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT ck_grade_levels_code CHECK (REGEXP_LIKE(code, '^[A-Z0-9][A-Z0-9-]{0,19}$', 'c')),
  CONSTRAINT ck_grade_levels_order CHECK (display_order BETWEEN 0 AND 999),
  CONSTRAINT ck_grade_levels_status CHECK (CAST(status AS BINARY) IN ('ACTIVE','INACTIVE'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE sections (
  id               BIGINT      NOT NULL AUTO_INCREMENT,
  school_id        BIGINT      NOT NULL,
  academic_year_id BIGINT      NOT NULL,
  campus_id        BIGINT      NOT NULL,
  grade_level_id   BIGINT      NOT NULL,
  name             VARCHAR(40) NOT NULL,
  capacity         INT         NULL,
  status           VARCHAR(20) CHARACTER SET ascii COLLATE ascii_bin NOT NULL DEFAULT 'ACTIVE',
  version          BIGINT      NOT NULL DEFAULT 0,
  created_at       DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at       DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_sections_school_id (school_id, id),
  UNIQUE KEY uq_sections_school_year_grade_name (school_id, academic_year_id, grade_level_id, name),
  KEY ix_sections_school_campus (school_id, campus_id),
  KEY ix_sections_school_grade (school_id, grade_level_id),
  CONSTRAINT fk_sections_school FOREIGN KEY (school_id) REFERENCES schools (id)
    ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT fk_sections_year FOREIGN KEY (school_id, academic_year_id) REFERENCES academic_years (school_id, id)
    ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT fk_sections_campus FOREIGN KEY (school_id, campus_id) REFERENCES campuses (school_id, id)
    ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT fk_sections_grade FOREIGN KEY (school_id, grade_level_id) REFERENCES grade_levels (school_id, id)
    ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT ck_sections_capacity CHECK (capacity IS NULL OR capacity BETWEEN 1 AND 200),
  CONSTRAINT ck_sections_status CHECK (CAST(status AS BINARY) IN ('ACTIVE','ARCHIVED'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE subjects (
  id          BIGINT       NOT NULL AUTO_INCREMENT,
  school_id   BIGINT       NOT NULL,
  code        VARCHAR(20)  NOT NULL,
  name        VARCHAR(120) NOT NULL,
  description VARCHAR(500) NULL,
  status      VARCHAR(20)  CHARACTER SET ascii COLLATE ascii_bin NOT NULL DEFAULT 'ACTIVE',
  version     BIGINT       NOT NULL DEFAULT 0,
  created_at  DATETIME(6)  NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at  DATETIME(6)  NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_subjects_school_code (school_id, code),
  UNIQUE KEY uq_subjects_school_id (school_id, id),
  CONSTRAINT fk_subjects_school FOREIGN KEY (school_id) REFERENCES schools (id)
    ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT ck_subjects_code CHECK (REGEXP_LIKE(code, '^[A-Z0-9][A-Z0-9-]{0,19}$', 'c')),
  CONSTRAINT ck_subjects_status CHECK (CAST(status AS BINARY) IN ('ACTIVE','INACTIVE'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
