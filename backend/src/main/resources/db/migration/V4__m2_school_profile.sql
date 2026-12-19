-- V4 (M2-01): school profile fields (ADR-027).
-- Forward-only: never edit this file once applied or committed. Fix forward with V6+.
--
-- * board becomes NOT NULL DEFAULT 'CBSE'. Existing NULLs are backfilled first (V1 allowed NULL and the
--   M1 fixtures never set it). Rows holding a value outside the enum would make this migration fail
--   on the new CHECK; no deployed database exists (ADR-027), so that is accepted rather than mapped.
-- * Codes and enums use ascii_bin and byte-exact CHECKs (CAST AS BINARY), so case and PAD SPACE
--   variants ('cbse', 'CBSE ') are rejected, as in V3.
-- * udise_code is NOT unique for now (Q-M2-2).
-- * Deferred, not added here: grade range and academic-year start month (M2-02, derived from grade
--   levels), and the one-time permanent school code timestamp (M2-01b).
-- * The address lives on the default campus (V5), not on schools.
-- * ck_schools_status is replaced by a byte-exact version: ascii_bin is a PAD SPACE collation, so the
--   V1 CHECK accepted 'ACTIVE ' (trailing space).

UPDATE schools SET board = 'CBSE' WHERE board IS NULL;

-- One ALTER statement, so the CHECK replacement and the new columns are applied together.
ALTER TABLE schools
  MODIFY COLUMN board VARCHAR(20) CHARACTER SET ascii COLLATE ascii_bin NOT NULL DEFAULT 'CBSE',
  ADD COLUMN short_name            VARCHAR(40)  NULL AFTER name,
  ADD COLUMN management_type       VARCHAR(30)  CHARACTER SET ascii COLLATE ascii_bin NULL AFTER board,
  ADD COLUMN medium_of_instruction VARCHAR(40)  NULL AFTER management_type,
  ADD COLUMN udise_code            VARCHAR(11)  CHARACTER SET ascii COLLATE ascii_bin NULL AFTER medium_of_instruction,
  ADD COLUMN affiliation_number    VARCHAR(30)  CHARACTER SET ascii COLLATE ascii_bin NULL AFTER udise_code,
  ADD COLUMN established_year      SMALLINT     NULL AFTER affiliation_number,
  ADD COLUMN contact_phone_e164    VARCHAR(16)  CHARACTER SET ascii COLLATE ascii_bin NULL AFTER established_year,
  ADD COLUMN contact_email         VARCHAR(254) NULL AFTER contact_phone_e164,
  ADD COLUMN website_url           VARCHAR(255) CHARACTER SET ascii COLLATE ascii_bin NULL AFTER contact_email,
  DROP CHECK ck_schools_status,
  ADD CONSTRAINT ck_schools_status CHECK (
    CAST(status AS BINARY) IN ('ACTIVE','SUSPENDED','CLOSED')),
  ADD CONSTRAINT ck_schools_board CHECK (
    CAST(board AS BINARY) IN ('CBSE','ICSE','STATE_BOARD','IB','CAMBRIDGE','OTHER')),
  ADD CONSTRAINT ck_schools_management_type CHECK (
    management_type IS NULL
    OR CAST(management_type AS BINARY) IN
       ('PRIVATE_UNAIDED','PRIVATE_AIDED','GOVERNMENT','LOCAL_BODY','CENTRAL_GOVERNMENT','OTHER')),
  ADD CONSTRAINT ck_schools_udise_code CHECK (
    udise_code IS NULL OR REGEXP_LIKE(udise_code, '^[0-9]{11}$', 'c')),
  ADD CONSTRAINT ck_schools_established_year CHECK (
    established_year IS NULL OR established_year BETWEEN 1800 AND 2100),
  ADD CONSTRAINT ck_schools_contact_phone CHECK (
    contact_phone_e164 IS NULL OR REGEXP_LIKE(contact_phone_e164, '^[+][1-9][0-9]{7,14}$', 'c'));
