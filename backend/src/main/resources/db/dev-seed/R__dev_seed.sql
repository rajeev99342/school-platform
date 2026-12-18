-- Synthetic DEV-ONLY seed (ADR-015). On the Flyway path only in the %dev profile; never in test or prod.
-- Tests insert their own fixtures (the test profile uses a different OIDC issuer).
-- Repeatable migration: Flyway re-runs it when this file changes, so every statement must be idempotent.
-- Users match the synthetic Keycloak realm users (infra/keycloak/realm-school-platform.json) by
-- (issuer, subject). If the dev issuer changes, update oidc_issuer here.
--
-- Scenarios:
--   user 1  dev.platform.admin   platform admin, no school membership
--   user 2  dev.school.admin     SCHOOL_ADMIN + PRINCIPAL in A (M2-01b, ADR-029: can set the permanent code);
--                                also SCHOOL_ADMIN in suspended school S (hidden by /me)
--   user 3  dev.teacher          TEACHER in A; SUSPENDED membership in B (hidden by /me)
--   user 4  dev.parent           PARENT in A
--   user 5  dev.teacher.parent   TEACHER + PARENT in A (role switcher), TEACHER in B (school switcher)
--   user 6  dev.no.membership    no membership
--   campuses: each seed school has one MAIN default campus ("Main campus")

INSERT INTO schools (id, code, name, board, status) VALUES
  (1, 'DEV-A', 'Dev Demo School A',    'CBSE', 'ACTIVE'),
  (2, 'DEV-B', 'Dev Demo School B',    'CBSE', 'ACTIVE'),
  (3, 'DEV-S', 'Dev Suspended School', 'CBSE', 'SUSPENDED')
AS new
ON DUPLICATE KEY UPDATE name = new.name, board = new.board, status = new.status;

INSERT INTO users (id, oidc_issuer, oidc_subject, display_name, status) VALUES
  (1, 'http://localhost:8180/realms/school-platform', '6f1c2a7e-0000-4000-8000-000000000001', 'Platform Admin',    'ACTIVE'),
  (2, 'http://localhost:8180/realms/school-platform', '6f1c2a7e-0000-4000-8000-000000000002', 'School Admin',      'ACTIVE'),
  (3, 'http://localhost:8180/realms/school-platform', '6f1c2a7e-0000-4000-8000-000000000003', 'Teacher Dev',       'ACTIVE'),
  (4, 'http://localhost:8180/realms/school-platform', '6f1c2a7e-0000-4000-8000-000000000004', 'Parent Dev',        'ACTIVE'),
  (5, 'http://localhost:8180/realms/school-platform', '6f1c2a7e-0000-4000-8000-000000000005', 'TeacherParent Dev', 'ACTIVE'),
  (6, 'http://localhost:8180/realms/school-platform', '6f1c2a7e-0000-4000-8000-000000000006', 'NoMembership Dev',  'ACTIVE')
AS new
ON DUPLICATE KEY UPDATE display_name = new.display_name, status = new.status;

INSERT INTO platform_admins (user_id) VALUES
  (1)
AS new
ON DUPLICATE KEY UPDATE user_id = new.user_id;

INSERT INTO school_memberships (id, school_id, user_id, status) VALUES
  (1, 1, 2, 'ACTIVE'),
  (2, 1, 3, 'ACTIVE'),
  (3, 1, 4, 'ACTIVE'),
  (4, 1, 5, 'ACTIVE'),
  (5, 2, 5, 'ACTIVE'),
  (6, 2, 3, 'SUSPENDED'),
  (7, 3, 2, 'ACTIVE')
AS new
ON DUPLICATE KEY UPDATE status = new.status;

INSERT INTO membership_roles (school_id, membership_id, role_code) VALUES
  (1, 1, 'SCHOOL_ADMIN'),
  (1, 1, 'PRINCIPAL'),
  (1, 2, 'TEACHER'),
  (1, 3, 'PARENT'),
  (1, 4, 'TEACHER'),
  (1, 4, 'PARENT'),
  (2, 5, 'TEACHER'),
  (2, 6, 'TEACHER'),
  (3, 7, 'SCHOOL_ADMIN')
AS new
ON DUPLICATE KEY UPDATE role_code = new.role_code;

-- M2-01 (ADR-027): one MAIN default campus per seed school. Inserted only when the school has no campus
-- at all, so a re-run never duplicates rows and never collides with campuses created in the dev UI
-- (no explicit ids, and no second default against uq_campuses_one_default_per_school).
INSERT INTO campuses (school_id, code, name, is_default, status)
SELECT s.id, 'MAIN', 'Main campus', TRUE, 'ACTIVE'
FROM schools s
WHERE s.id IN (1, 2, 3)
  AND NOT EXISTS (SELECT 1 FROM campuses c WHERE c.school_id = s.id);

-- M2-02 (ADR-030): fictitious academic structure per seed school. Every statement is guarded by NOT EXISTS
-- on the natural keys (no explicit ids), so a re-run never duplicates rows and never collides with rows
-- created in the dev UI. The year is made current only when the school has no current year.
INSERT INTO academic_years (school_id, name, starts_on, ends_on, is_current, status)
SELECT s.id, '2026-27', '2026-04-01', '2027-03-31',
       NOT EXISTS (SELECT 1 FROM academic_years c WHERE c.school_id = s.id AND c.is_current),
       'ACTIVE'
FROM schools s
WHERE s.id IN (1, 2, 3)
  AND NOT EXISTS (SELECT 1 FROM academic_years y WHERE y.school_id = s.id AND y.name = '2026-27');

INSERT INTO grade_levels (school_id, code, name, display_order, status)
SELECT s.id, CAST(n.n AS CHAR), CONCAT('Class ', n.n), n.n, 'ACTIVE'
FROM schools s
JOIN (SELECT 1 AS n UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6
      UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11
      UNION ALL SELECT 12) n
WHERE s.id IN (1, 2, 3)
  AND NOT EXISTS (SELECT 1 FROM grade_levels g
                  WHERE g.school_id = s.id AND (g.code = CAST(n.n AS CHAR) OR g.display_order = n.n));

INSERT INTO sections (school_id, academic_year_id, campus_id, grade_level_id, name, status)
SELECT s.id, y.id, c.id, g.id, sec.name, 'ACTIVE'
FROM schools s
JOIN academic_years y ON y.school_id = s.id AND y.name = '2026-27'
JOIN campuses c ON c.school_id = s.id AND c.code = 'MAIN'
JOIN grade_levels g ON g.school_id = s.id AND g.code IN ('1', '2', '3', '4', '5')
JOIN (SELECT 'A' AS name UNION ALL SELECT 'B') sec
WHERE s.id IN (1, 2, 3)
  AND NOT EXISTS (SELECT 1 FROM sections x
                  WHERE x.school_id = s.id AND x.academic_year_id = y.id
                    AND x.grade_level_id = g.id AND x.name = sec.name);

INSERT INTO subjects (school_id, code, name, status)
SELECT s.id, sub.code, sub.name, 'ACTIVE'
FROM schools s
JOIN (SELECT 'ENG' AS code, 'English' AS name UNION ALL SELECT 'HIN', 'Hindi'
      UNION ALL SELECT 'MATH', 'Mathematics' UNION ALL SELECT 'EVS', 'Environmental Studies'
      UNION ALL SELECT 'SCI', 'Science' UNION ALL SELECT 'SST', 'Social Studies') sub
WHERE s.id IN (1, 2, 3)
  AND NOT EXISTS (SELECT 1 FROM subjects x WHERE x.school_id = s.id AND x.code = sub.code);
