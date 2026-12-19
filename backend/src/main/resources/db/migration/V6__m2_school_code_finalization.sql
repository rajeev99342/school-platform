-- V6 (M2-01b): one-time permanent school code (ADR-029).
-- Forward-only: never edit this file once applied or committed. Fix forward with V7+.
--
-- * code_finalized_at is NULL until the Principal sets the permanent code (POST /school/code-finalization),
--   then the UTC instant it was set. The application refuses a second attempt (SCHOOL_CODE_STATE_CONFLICT).
-- * ck_schools_final_code checks only finalized rows, so temporary TMP- codes (ADR-028), the legacy seed
--   codes (DEV-A) and test fixtures stay valid. For a finalized row: 4 to 20 characters, upper case
--   letters, digits and '-', starting and ending with a letter or digit, no '--', no TMP- prefix.
-- * code keeps the table collation (utf8mb4_0900_ai_ci), so uq_schools_code stays case-insensitive.
--   The 'c' flag makes REGEXP_LIKE case-sensitive regardless of that collation, so 'abc1' is refused.
-- * Not enforced here (application only, SchoolCodeRules): at least one letter and the reserved words.
-- * No backfill: no deployed database exists, and every existing row stays non-finalized.

ALTER TABLE schools
  ADD COLUMN code_finalized_at DATETIME(6) NULL AFTER code,
  ADD CONSTRAINT ck_schools_final_code CHECK (
    code_finalized_at IS NULL
    OR (REGEXP_LIKE(code, '^[A-Z0-9][A-Z0-9-]{2,18}[A-Z0-9]$', 'c')
        AND NOT REGEXP_LIKE(code, '^TMP-', 'c')
        AND NOT REGEXP_LIKE(code, '--', 'c')));
