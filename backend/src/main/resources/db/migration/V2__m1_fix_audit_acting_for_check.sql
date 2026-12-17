-- V2 (M1-07 fix forward): make ck_audit_events_acting_for NULL-safe.
-- Defect in V1: with acting_for_type NULL and acting_for_id NOT NULL the V1 expression evaluated to NULL,
-- and MySQL accepts a CHECK whose result is NULL. V1 is already applied, so it is not edited.
-- Intent is unchanged: either both acting_for columns are NULL, or the row records a STUDENT being acted
-- for, inside a school, by a known actor. Every term below is TRUE or FALSE, never NULL.

ALTER TABLE audit_events
  DROP CHECK ck_audit_events_acting_for,
  ADD CONSTRAINT ck_audit_events_acting_for CHECK (
    (acting_for_type IS NULL AND acting_for_id IS NULL)
    OR (acting_for_type <=> 'STUDENT'
        AND acting_for_id IS NOT NULL
        AND school_id IS NOT NULL
        AND actor_user_id IS NOT NULL)
  );
