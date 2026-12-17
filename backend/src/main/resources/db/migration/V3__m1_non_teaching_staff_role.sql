-- V3 (M1-03): add NON_TEACHING_STAFF (Q-ONB-6, ADR-017). Byte-exact comparison so PAD SPACE
-- and case variants ('TEACHER ', 'teacher') are rejected (M1-07 follow-up D2).
-- Forward-only: never edit this file once applied or committed. Fix forward with V4+.
-- One ALTER statement, so the DROP and the ADD of the CHECK are applied atomically.

ALTER TABLE membership_roles
  DROP CHECK ck_membership_roles_role_code,
  ADD CONSTRAINT ck_membership_roles_role_code CHECK (
    CAST(role_code AS BINARY) IN ('SCHOOL_ADMIN','PRINCIPAL','TEACHER','NON_TEACHING_STAFF','STUDENT','PARENT'));
