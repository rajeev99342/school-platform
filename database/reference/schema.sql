-- School Management Platform - MySQL 8 reference schema
-- Version: 1.0 | Scope: MVP + academic AI foundations
-- IDs are application-generated UUID strings. Consider BINARY(16) only after measuring storage/index impact.
-- All school-owned rows carry school_id. Composite foreign keys prevent cross-school references.
-- Apply changes via Flyway migrations; do not use Hibernate schema generation in production.

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

CREATE TABLE schools (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  code VARCHAR(40) NOT NULL,
  name VARCHAR(200) NOT NULL,
  board VARCHAR(40) NULL,
  timezone VARCHAR(64) NOT NULL DEFAULT 'Asia/Kolkata',
  default_language VARCHAR(10) NOT NULL DEFAULT 'en',
  status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
  created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_schools_code (code),
  CONSTRAINT ck_schools_status CHECK (status IN ('ACTIVE','SUSPENDED','CLOSED'))
) ENGINE=InnoDB;

CREATE TABLE users (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  oidc_issuer VARCHAR(255) NOT NULL,
  oidc_subject VARCHAR(255) NOT NULL,
  email VARCHAR(254) NULL,
  phone_e164 VARCHAR(20) NULL,
  full_name VARCHAR(180) NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
  last_login_at DATETIME(6) NULL,
  created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_users_oidc_subject (oidc_issuer, oidc_subject),
  UNIQUE KEY uq_users_email (email),
  KEY ix_users_phone (phone_e164),
  CONSTRAINT ck_users_status CHECK (status IN ('INVITED','ACTIVE','LOCKED','DISABLED'))
) ENGINE=InnoDB;

CREATE TABLE school_memberships (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  user_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
  joined_at DATETIME(6) NULL,
  created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_membership_school_user (school_id,user_id),
  UNIQUE KEY uq_membership_school_id (school_id,id),
  KEY ix_membership_user (user_id),
  CONSTRAINT fk_membership_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_membership_user FOREIGN KEY (user_id) REFERENCES users(id),
  CONSTRAINT ck_membership_status CHECK (status IN ('INVITED','ACTIVE','SUSPENDED','REMOVED'))
) ENGINE=InnoDB;

CREATE TABLE school_roles (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  role_code VARCHAR(40) NOT NULL,
  display_name VARCHAR(80) NOT NULL,
  is_system_role BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_role_school_code (school_id,role_code),
  UNIQUE KEY uq_role_school_id (school_id,id),
  CONSTRAINT fk_role_school FOREIGN KEY (school_id) REFERENCES schools(id)
) ENGINE=InnoDB;

CREATE TABLE membership_roles (
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  membership_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  role_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  assigned_by_membership_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NULL,
  assigned_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (school_id,membership_id,role_id),
  CONSTRAINT fk_mr_membership FOREIGN KEY (school_id,membership_id) REFERENCES school_memberships(school_id,id),
  CONSTRAINT fk_mr_role FOREIGN KEY (school_id,role_id) REFERENCES school_roles(school_id,id),
  CONSTRAINT fk_mr_assigner FOREIGN KEY (school_id,assigned_by_membership_id) REFERENCES school_memberships(school_id,id)
) ENGINE=InnoDB;

CREATE TABLE campuses (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  code VARCHAR(40) NOT NULL,
  name VARCHAR(160) NOT NULL,
  address_json JSON NULL,
  is_default BOOLEAN NOT NULL DEFAULT FALSE,
  status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
  PRIMARY KEY (id),
  UNIQUE KEY uq_campus_school_code (school_id,code),
  UNIQUE KEY uq_campus_school_id (school_id,id),
  CONSTRAINT fk_campus_school FOREIGN KEY (school_id) REFERENCES schools(id)
) ENGINE=InnoDB;

CREATE TABLE academic_years (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  name VARCHAR(80) NOT NULL,
  starts_on DATE NOT NULL,
  ends_on DATE NOT NULL,
  is_current BOOLEAN NOT NULL DEFAULT FALSE,
  status VARCHAR(20) NOT NULL DEFAULT 'PLANNED',
  PRIMARY KEY (id),
  UNIQUE KEY uq_year_school_name (school_id,name),
  UNIQUE KEY uq_year_school_id (school_id,id),
  CONSTRAINT fk_year_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT ck_year_dates CHECK (ends_on >= starts_on)
) ENGINE=InnoDB;

CREATE TABLE grade_levels (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  code VARCHAR(30) NOT NULL,
  name VARCHAR(80) NOT NULL,
  display_order INT NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_grade_school_code (school_id,code),
  UNIQUE KEY uq_grade_school_id (school_id,id),
  CONSTRAINT fk_grade_school FOREIGN KEY (school_id) REFERENCES schools(id)
) ENGINE=InnoDB;

CREATE TABLE sections (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  campus_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  grade_level_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  name VARCHAR(40) NOT NULL,
  capacity INT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
  PRIMARY KEY (id),
  UNIQUE KEY uq_section_school_id (school_id,id),
  UNIQUE KEY uq_section_grade_name (school_id,grade_level_id,name),
  CONSTRAINT fk_section_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_section_campus FOREIGN KEY (school_id,campus_id) REFERENCES campuses(school_id,id),
  CONSTRAINT fk_section_grade FOREIGN KEY (school_id,grade_level_id) REFERENCES grade_levels(school_id,id)
) ENGINE=InnoDB;

CREATE TABLE subjects (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  code VARCHAR(40) NOT NULL,
  name VARCHAR(120) NOT NULL,
  description VARCHAR(500) NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  PRIMARY KEY (id),
  UNIQUE KEY uq_subject_school_code (school_id,code),
  UNIQUE KEY uq_subject_school_id (school_id,id),
  CONSTRAINT fk_subject_school FOREIGN KEY (school_id) REFERENCES schools(id)
) ENGINE=InnoDB;

CREATE TABLE students (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  campus_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  user_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NULL,
  admission_number VARCHAR(50) NOT NULL,
  first_name VARCHAR(100) NOT NULL,
  middle_name VARCHAR(100) NULL,
  last_name VARCHAR(100) NULL,
  date_of_birth DATE NULL,
  gender VARCHAR(20) NULL,
  admission_date DATE NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
  profile_json JSON NULL,
  created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_student_admission (school_id,admission_number),
  UNIQUE KEY uq_student_school_id (school_id,id),
  KEY ix_student_school_name (school_id,last_name,first_name),
  CONSTRAINT fk_student_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_student_campus FOREIGN KEY (school_id,campus_id) REFERENCES campuses(school_id,id),
  CONSTRAINT fk_student_user FOREIGN KEY (user_id) REFERENCES users(id),
  CONSTRAINT ck_student_status CHECK (status IN ('ACTIVE','INACTIVE','TRANSFERRED','ALUMNI'))
) ENGINE=InnoDB;

CREATE TABLE guardians (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  user_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NULL,
  full_name VARCHAR(180) NOT NULL,
  email VARCHAR(254) NULL,
  phone_e164 VARCHAR(20) NULL,
  preferred_language VARCHAR(10) NOT NULL DEFAULT 'en',
  PRIMARY KEY (id),
  UNIQUE KEY uq_guardian_school_id (school_id,id),
  KEY ix_guardian_phone (school_id,phone_e164),
  CONSTRAINT fk_guardian_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_guardian_user FOREIGN KEY (user_id) REFERENCES users(id)
) ENGINE=InnoDB;

CREATE TABLE student_guardians (
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  student_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  guardian_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  relationship VARCHAR(30) NOT NULL,
  is_primary BOOLEAN NOT NULL DEFAULT FALSE,
  can_receive_academic_updates BOOLEAN NOT NULL DEFAULT TRUE,
  can_receive_financial_updates BOOLEAN NOT NULL DEFAULT FALSE,
  can_pick_up BOOLEAN NOT NULL DEFAULT FALSE,
  PRIMARY KEY (school_id,student_id,guardian_id),
  CONSTRAINT fk_sg_student FOREIGN KEY (school_id,student_id) REFERENCES students(school_id,id),
  CONSTRAINT fk_sg_guardian FOREIGN KEY (school_id,guardian_id) REFERENCES guardians(school_id,id)
) ENGINE=InnoDB;

CREATE TABLE staff (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  campus_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  user_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NULL,
  employee_number VARCHAR(50) NOT NULL,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NULL,
  designation VARCHAR(100) NULL,
  employment_status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
  joined_on DATE NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_staff_employee (school_id,employee_number),
  UNIQUE KEY uq_staff_school_id (school_id,id),
  CONSTRAINT fk_staff_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_staff_campus FOREIGN KEY (school_id,campus_id) REFERENCES campuses(school_id,id),
  CONSTRAINT fk_staff_user FOREIGN KEY (user_id) REFERENCES users(id)
) ENGINE=InnoDB;

CREATE TABLE student_enrollments (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  student_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  academic_year_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  section_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  roll_number VARCHAR(30) NULL,
  starts_on DATE NOT NULL,
  ends_on DATE NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
  PRIMARY KEY (id),
  UNIQUE KEY uq_enrollment_school_id (school_id,id),
  UNIQUE KEY uq_enrollment_student_year (school_id,student_id,academic_year_id),
  KEY ix_enrollment_section (school_id,section_id,status),
  CONSTRAINT fk_enrollment_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_enrollment_student FOREIGN KEY (school_id,student_id) REFERENCES students(school_id,id),
  CONSTRAINT fk_enrollment_year FOREIGN KEY (school_id,academic_year_id) REFERENCES academic_years(school_id,id),
  CONSTRAINT fk_enrollment_section FOREIGN KEY (school_id,section_id) REFERENCES sections(school_id,id)
) ENGINE=InnoDB;

CREATE TABLE teaching_assignments (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  academic_year_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  section_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  subject_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  staff_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  is_class_teacher BOOLEAN NOT NULL DEFAULT FALSE,
  status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
  PRIMARY KEY (id),
  UNIQUE KEY uq_teaching_school_id (school_id,id),
  UNIQUE KEY uq_teaching_tuple (school_id,academic_year_id,section_id,subject_id,staff_id),
  KEY ix_teaching_staff (school_id,staff_id,academic_year_id),
  CONSTRAINT fk_teaching_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_teaching_year FOREIGN KEY (school_id,academic_year_id) REFERENCES academic_years(school_id,id),
  CONSTRAINT fk_teaching_section FOREIGN KEY (school_id,section_id) REFERENCES sections(school_id,id),
  CONSTRAINT fk_teaching_subject FOREIGN KEY (school_id,subject_id) REFERENCES subjects(school_id,id),
  CONSTRAINT fk_teaching_staff FOREIGN KEY (school_id,staff_id) REFERENCES staff(school_id,id)
) ENGINE=InnoDB;

CREATE TABLE timetable_entries (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  academic_year_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  teaching_assignment_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  weekday TINYINT NOT NULL,
  period_number TINYINT NOT NULL,
  starts_at TIME NOT NULL,
  ends_at TIME NOT NULL,
  room_label VARCHAR(50) NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_timetable_period (school_id,academic_year_id,teaching_assignment_id,weekday,period_number),
  CONSTRAINT fk_timetable_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_timetable_year FOREIGN KEY (school_id,academic_year_id) REFERENCES academic_years(school_id,id),
  CONSTRAINT fk_timetable_assignment FOREIGN KEY (school_id,teaching_assignment_id) REFERENCES teaching_assignments(school_id,id),
  CONSTRAINT ck_timetable_weekday CHECK (weekday BETWEEN 1 AND 7),
  CONSTRAINT ck_timetable_time CHECK (ends_at > starts_at)
) ENGINE=InnoDB;

CREATE TABLE file_assets (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  uploaded_by_user_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  storage_provider VARCHAR(30) NOT NULL,
  bucket_name VARCHAR(120) NOT NULL,
  object_key VARCHAR(700) NOT NULL,
  original_filename VARCHAR(255) NOT NULL,
  mime_type VARCHAR(120) NOT NULL,
  size_bytes BIGINT NOT NULL,
  sha256_hex CHAR(64) NULL,
  scan_status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
  status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
  created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_file_school_id (school_id,id),
  UNIQUE KEY uq_file_object (storage_provider,bucket_name,object_key),
  KEY ix_file_school_uploaded (school_id,uploaded_by_user_id,created_at),
  CONSTRAINT fk_file_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_file_uploader FOREIGN KEY (uploaded_by_user_id) REFERENCES users(id),
  CONSTRAINT ck_file_size CHECK (size_bytes >= 0)
) ENGINE=InnoDB;

CREATE TABLE learning_resources (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  academic_year_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  subject_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  uploaded_by_staff_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  title VARCHAR(200) NOT NULL,
  description TEXT NULL,
  resource_type VARCHAR(30) NOT NULL,
  file_asset_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NULL,
  external_url VARCHAR(1000) NULL,
  chapter_label VARCHAR(120) NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'DRAFT',
  published_at DATETIME(6) NULL,
  created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_resource_school_id (school_id,id),
  KEY ix_resource_subject_status (school_id,subject_id,status,created_at),
  CONSTRAINT fk_resource_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_resource_year FOREIGN KEY (school_id,academic_year_id) REFERENCES academic_years(school_id,id),
  CONSTRAINT fk_resource_subject FOREIGN KEY (school_id,subject_id) REFERENCES subjects(school_id,id),
  CONSTRAINT fk_resource_staff FOREIGN KEY (school_id,uploaded_by_staff_id) REFERENCES staff(school_id,id),
  CONSTRAINT fk_resource_file FOREIGN KEY (school_id,file_asset_id) REFERENCES file_assets(school_id,id)
) ENGINE=InnoDB;

CREATE TABLE resource_targets (
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  resource_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  section_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  PRIMARY KEY (school_id,resource_id,section_id),
  CONSTRAINT fk_rt_resource FOREIGN KEY (school_id,resource_id) REFERENCES learning_resources(school_id,id),
  CONSTRAINT fk_rt_section FOREIGN KEY (school_id,section_id) REFERENCES sections(school_id,id)
) ENGINE=InnoDB;

CREATE TABLE attendance_sessions (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  academic_year_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  section_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  teaching_assignment_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NULL,
  attendance_date DATE NOT NULL,
  period_label VARCHAR(40) NOT NULL DEFAULT 'DAILY',
  status VARCHAR(20) NOT NULL DEFAULT 'DRAFT',
  marked_by_staff_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  finalized_by_staff_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NULL,
  finalized_at DATETIME(6) NULL,
  created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_attendance_session (school_id,section_id,attendance_date,period_label),
  UNIQUE KEY uq_attendance_school_id (school_id,id),
  CONSTRAINT fk_att_session_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_att_session_year FOREIGN KEY (school_id,academic_year_id) REFERENCES academic_years(school_id,id),
  CONSTRAINT fk_att_session_section FOREIGN KEY (school_id,section_id) REFERENCES sections(school_id,id),
  CONSTRAINT fk_att_session_assignment FOREIGN KEY (school_id,teaching_assignment_id) REFERENCES teaching_assignments(school_id,id),
  CONSTRAINT fk_att_session_marker FOREIGN KEY (school_id,marked_by_staff_id) REFERENCES staff(school_id,id),
  CONSTRAINT fk_att_session_finalizer FOREIGN KEY (school_id,finalized_by_staff_id) REFERENCES staff(school_id,id),
  CONSTRAINT ck_att_session_status CHECK (status IN ('DRAFT','FINALIZED','REOPENED'))
) ENGINE=InnoDB;

CREATE TABLE attendance_records (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  attendance_session_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  student_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  attendance_status VARCHAR(20) NOT NULL,
  note VARCHAR(500) NULL,
  marked_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_att_record_student (school_id,attendance_session_id,student_id),
  UNIQUE KEY uq_att_record_school_id (school_id,id),
  KEY ix_att_record_student (school_id,student_id,attendance_session_id),
  CONSTRAINT fk_att_record_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_att_record_session FOREIGN KEY (school_id,attendance_session_id) REFERENCES attendance_sessions(school_id,id),
  CONSTRAINT fk_att_record_student FOREIGN KEY (school_id,student_id) REFERENCES students(school_id,id),
  CONSTRAINT ck_att_record_status CHECK (attendance_status IN ('PRESENT','ABSENT','LATE','EXCUSED'))
) ENGINE=InnoDB;

CREATE TABLE leave_requests (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  student_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  requested_by_user_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  starts_on DATE NOT NULL,
  ends_on DATE NOT NULL,
  reason VARCHAR(1000) NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
  reviewed_by_user_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NULL,
  reviewed_at DATETIME(6) NULL,
  reviewer_note VARCHAR(500) NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_leave_school_id (school_id,id),
  KEY ix_leave_student_status (school_id,student_id,status,starts_on),
  CONSTRAINT fk_leave_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_leave_student FOREIGN KEY (school_id,student_id) REFERENCES students(school_id,id),
  CONSTRAINT fk_leave_requester FOREIGN KEY (requested_by_user_id) REFERENCES users(id),
  CONSTRAINT fk_leave_reviewer FOREIGN KEY (reviewed_by_user_id) REFERENCES users(id),
  CONSTRAINT ck_leave_dates CHECK (ends_on >= starts_on),
  CONSTRAINT ck_leave_status CHECK (status IN ('PENDING','APPROVED','REJECTED','CANCELLED'))
) ENGINE=InnoDB;

CREATE TABLE assignments (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  teaching_assignment_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  created_by_staff_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  title VARCHAR(200) NOT NULL,
  instructions TEXT NULL,
  assigned_at DATETIME(6) NOT NULL,
  due_at DATETIME(6) NULL,
  max_marks DECIMAL(8,2) NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'DRAFT',
  PRIMARY KEY (id),
  UNIQUE KEY uq_assignment_school_id (school_id,id),
  KEY ix_assignment_class_due (school_id,teaching_assignment_id,status,due_at),
  CONSTRAINT fk_assignment_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_assignment_teaching FOREIGN KEY (school_id,teaching_assignment_id) REFERENCES teaching_assignments(school_id,id),
  CONSTRAINT fk_assignment_creator FOREIGN KEY (school_id,created_by_staff_id) REFERENCES staff(school_id,id)
) ENGINE=InnoDB;

CREATE TABLE assignment_submissions (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  assignment_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  student_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  submitted_at DATETIME(6) NULL,
  text_response LONGTEXT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'NOT_SUBMITTED',
  marks_awarded DECIMAL(8,2) NULL,
  teacher_feedback TEXT NULL,
  reviewed_by_staff_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NULL,
  reviewed_at DATETIME(6) NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_submission_student (school_id,assignment_id,student_id),
  UNIQUE KEY uq_submission_school_id (school_id,id),
  CONSTRAINT fk_submission_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_submission_assignment FOREIGN KEY (school_id,assignment_id) REFERENCES assignments(school_id,id),
  CONSTRAINT fk_submission_student FOREIGN KEY (school_id,student_id) REFERENCES students(school_id,id),
  CONSTRAINT fk_submission_reviewer FOREIGN KEY (school_id,reviewed_by_staff_id) REFERENCES staff(school_id,id)
) ENGINE=InnoDB;

CREATE TABLE question_bank_items (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  subject_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  created_by_staff_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  source_resource_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NULL,
  question_type VARCHAR(20) NOT NULL,
  prompt LONGTEXT NOT NULL,
  expected_answer LONGTEXT NULL,
  explanation LONGTEXT NULL,
  difficulty VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
  bloom_level VARCHAR(30) NULL,
  marks DECIMAL(8,2) NOT NULL DEFAULT 1,
  source_page_number INT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'DRAFT',
  created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_question_school_id (school_id,id),
  KEY ix_question_bank_filter (school_id,subject_id,question_type,difficulty,status),
  CONSTRAINT fk_question_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_question_subject FOREIGN KEY (school_id,subject_id) REFERENCES subjects(school_id,id),
  CONSTRAINT fk_question_creator FOREIGN KEY (school_id,created_by_staff_id) REFERENCES staff(school_id,id),
  CONSTRAINT fk_question_resource FOREIGN KEY (school_id,source_resource_id) REFERENCES learning_resources(school_id,id),
  CONSTRAINT ck_question_type CHECK (question_type IN ('MCQ','SHORT_ANSWER','LONG_ANSWER','TRUE_FALSE')),
  CONSTRAINT ck_question_difficulty CHECK (difficulty IN ('EASY','MEDIUM','HARD'))
) ENGINE=InnoDB;

CREATE TABLE question_options (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  question_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  option_key VARCHAR(10) NOT NULL,
  option_text TEXT NOT NULL,
  is_correct BOOLEAN NOT NULL DEFAULT FALSE,
  display_order TINYINT NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_question_option_key (school_id,question_id,option_key),
  UNIQUE KEY uq_question_option_id (school_id,id),
  CONSTRAINT fk_option_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_option_question FOREIGN KEY (school_id,question_id) REFERENCES question_bank_items(school_id,id)
) ENGINE=InnoDB;

CREATE TABLE assessments (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  teaching_assignment_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  created_by_staff_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  title VARCHAR(200) NOT NULL,
  instructions TEXT NULL,
  assessment_type VARCHAR(30) NOT NULL DEFAULT 'QUIZ',
  starts_at DATETIME(6) NULL,
  ends_at DATETIME(6) NULL,
  duration_minutes INT NULL,
  total_marks DECIMAL(8,2) NOT NULL,
  result_visibility VARCHAR(20) NOT NULL DEFAULT 'AFTER_REVIEW',
  status VARCHAR(20) NOT NULL DEFAULT 'DRAFT',
  published_at DATETIME(6) NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_assessment_school_id (school_id,id),
  KEY ix_assessment_assignment_schedule (school_id,teaching_assignment_id,status,starts_at),
  CONSTRAINT fk_assessment_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_assessment_teaching FOREIGN KEY (school_id,teaching_assignment_id) REFERENCES teaching_assignments(school_id,id),
  CONSTRAINT fk_assessment_creator FOREIGN KEY (school_id,created_by_staff_id) REFERENCES staff(school_id,id),
  CONSTRAINT ck_assessment_window CHECK (ends_at IS NULL OR starts_at IS NULL OR ends_at > starts_at)
) ENGINE=InnoDB;

CREATE TABLE assessment_questions (
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  assessment_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  question_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  display_order SMALLINT NOT NULL,
  marks DECIMAL(8,2) NOT NULL,
  PRIMARY KEY (school_id,assessment_id,question_id),
  UNIQUE KEY uq_assessment_question_order (school_id,assessment_id,display_order),
  CONSTRAINT fk_aq_assessment FOREIGN KEY (school_id,assessment_id) REFERENCES assessments(school_id,id),
  CONSTRAINT fk_aq_question FOREIGN KEY (school_id,question_id) REFERENCES question_bank_items(school_id,id)
) ENGINE=InnoDB;

CREATE TABLE assessment_attempts (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  assessment_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  student_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  attempt_number SMALLINT NOT NULL DEFAULT 1,
  started_at DATETIME(6) NOT NULL,
  submitted_at DATETIME(6) NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'IN_PROGRESS',
  score DECIMAL(8,2) NULL,
  reviewed_by_staff_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NULL,
  reviewed_at DATETIME(6) NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_attempt_school_id (school_id,id),
  UNIQUE KEY uq_attempt_number (school_id,assessment_id,student_id,attempt_number),
  KEY ix_attempt_student (school_id,student_id,status),
  CONSTRAINT fk_attempt_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_attempt_assessment FOREIGN KEY (school_id,assessment_id) REFERENCES assessments(school_id,id),
  CONSTRAINT fk_attempt_student FOREIGN KEY (school_id,student_id) REFERENCES students(school_id,id),
  CONSTRAINT fk_attempt_reviewer FOREIGN KEY (school_id,reviewed_by_staff_id) REFERENCES staff(school_id,id)
) ENGINE=InnoDB;

CREATE TABLE attempt_answers (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  attempt_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  question_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  selected_option_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NULL,
  answer_text LONGTEXT NULL,
  marks_awarded DECIMAL(8,2) NULL,
  is_correct BOOLEAN NULL,
  evaluated_at DATETIME(6) NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_attempt_answer_question (school_id,attempt_id,question_id),
  CONSTRAINT fk_answer_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_answer_attempt FOREIGN KEY (school_id,attempt_id) REFERENCES assessment_attempts(school_id,id),
  CONSTRAINT fk_answer_question FOREIGN KEY (school_id,question_id) REFERENCES question_bank_items(school_id,id),
  CONSTRAINT fk_answer_option FOREIGN KEY (school_id,selected_option_id) REFERENCES question_options(school_id,id)
) ENGINE=InnoDB;

CREATE TABLE ai_jobs (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  requested_by_user_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  source_resource_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NULL,
  job_type VARCHAR(40) NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'QUEUED',
  provider VARCHAR(50) NULL,
  model_name VARCHAR(100) NULL,
  prompt_version VARCHAR(40) NOT NULL,
  input_hash CHAR(64) NULL,
  request_json JSON NOT NULL,
  result_json JSON NULL,
  error_code VARCHAR(80) NULL,
  error_message_safe VARCHAR(500) NULL,
  input_tokens INT NULL,
  output_tokens INT NULL,
  estimated_cost DECIMAL(12,6) NULL,
  created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  started_at DATETIME(6) NULL,
  completed_at DATETIME(6) NULL,
  reviewed_at DATETIME(6) NULL,
  reviewed_by_user_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_ai_job_school_id (school_id,id),
  KEY ix_ai_job_school_status (school_id,status,created_at),
  CONSTRAINT fk_ai_job_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_ai_job_requester FOREIGN KEY (requested_by_user_id) REFERENCES users(id),
  CONSTRAINT fk_ai_job_resource FOREIGN KEY (school_id,source_resource_id) REFERENCES learning_resources(school_id,id),
  CONSTRAINT fk_ai_job_reviewer FOREIGN KEY (reviewed_by_user_id) REFERENCES users(id)
) ENGINE=InnoDB;

CREATE TABLE announcements (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  created_by_user_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  title VARCHAR(200) NOT NULL,
  body TEXT NOT NULL,
  audience_type VARCHAR(30) NOT NULL,
  publish_at DATETIME(6) NULL,
  expires_at DATETIME(6) NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'DRAFT',
  created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_announcement_school_id (school_id,id),
  KEY ix_announcement_publish (school_id,status,publish_at),
  CONSTRAINT fk_announcement_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_announcement_creator FOREIGN KEY (created_by_user_id) REFERENCES users(id)
) ENGINE=InnoDB;

CREATE TABLE announcement_targets (
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  announcement_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  section_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  PRIMARY KEY (school_id,announcement_id,section_id),
  CONSTRAINT fk_announcement_target_announcement FOREIGN KEY (school_id,announcement_id) REFERENCES announcements(school_id,id),
  CONSTRAINT fk_announcement_target_section FOREIGN KEY (school_id,section_id) REFERENCES sections(school_id,id)
) ENGINE=InnoDB;

CREATE TABLE notifications (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  recipient_user_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  notification_type VARCHAR(40) NOT NULL,
  title VARCHAR(180) NOT NULL,
  body VARCHAR(1000) NOT NULL,
  deep_link VARCHAR(500) NULL,
  source_type VARCHAR(40) NULL,
  source_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NULL,
  created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  read_at DATETIME(6) NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_notification_school_id (school_id,id),
  KEY ix_notification_inbox (school_id,recipient_user_id,created_at),
  CONSTRAINT fk_notification_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_notification_recipient FOREIGN KEY (recipient_user_id) REFERENCES users(id)
) ENGINE=InnoDB;

CREATE TABLE notification_deliveries (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  notification_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  channel VARCHAR(20) NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'QUEUED',
  provider_message_id VARCHAR(255) NULL,
  attempts SMALLINT NOT NULL DEFAULT 0,
  last_error_code VARCHAR(80) NULL,
  sent_at DATETIME(6) NULL,
  PRIMARY KEY (id),
  KEY ix_delivery_status (school_id,status),
  CONSTRAINT fk_delivery_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_delivery_notification FOREIGN KEY (school_id,notification_id) REFERENCES notifications(school_id,id)
) ENGINE=InnoDB;

CREATE TABLE user_devices (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  user_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  platform VARCHAR(20) NOT NULL,
  fcm_token VARCHAR(500) NOT NULL,
  device_label VARCHAR(120) NULL,
  last_seen_at DATETIME(6) NULL,
  revoked_at DATETIME(6) NULL,
  created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_user_device_token (fcm_token),
  KEY ix_user_device_user (user_id,revoked_at),
  CONSTRAINT fk_device_user FOREIGN KEY (user_id) REFERENCES users(id)
) ENGINE=InnoDB;

CREATE TABLE consent_records (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  student_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  guardian_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  purpose_code VARCHAR(60) NOT NULL,
  notice_version VARCHAR(40) NOT NULL,
  status VARCHAR(20) NOT NULL,
  captured_at DATETIME(6) NOT NULL,
  withdrawn_at DATETIME(6) NULL,
  evidence_reference VARCHAR(500) NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_consent_school_id (school_id,id),
  KEY ix_consent_student_purpose (school_id,student_id,purpose_code,status),
  CONSTRAINT fk_consent_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_consent_student FOREIGN KEY (school_id,student_id) REFERENCES students(school_id,id),
  CONSTRAINT fk_consent_guardian FOREIGN KEY (school_id,guardian_id) REFERENCES guardians(school_id,id)
) ENGINE=InnoDB;

CREATE TABLE audit_events (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  actor_user_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NULL,
  action_code VARCHAR(100) NOT NULL,
  entity_type VARCHAR(80) NOT NULL,
  entity_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NULL,
  request_id VARCHAR(80) NULL,
  before_json JSON NULL,
  after_json JSON NULL,
  ip_address VARCHAR(45) NULL,
  user_agent VARCHAR(500) NULL,
  occurred_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  KEY ix_audit_entity (school_id,entity_type,entity_id,occurred_at),
  KEY ix_audit_actor (school_id,actor_user_id,occurred_at),
  CONSTRAINT fk_audit_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_audit_actor FOREIGN KEY (actor_user_id) REFERENCES users(id)
) ENGINE=InnoDB;

SET FOREIGN_KEY_CHECKS = 1;

-- Seed role codes per school: SCHOOL_ADMIN, PRINCIPAL, TEACHER, STUDENT, PARENT.
-- PLATFORM_SUPER_ADMIN is global and should live in the identity provider/platform-admin registry,
-- not in a school role row.
-- For production: add a dedicated outbox table for reliable async event delivery and job retries,
-- plus billing/payment tables only when those product modules enter scope.

-- Policy, notifications and reliability support tables added after the core entities.
CREATE TABLE attendance_policies (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  academic_year_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  grade_level_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NULL,
  policy_code VARCHAR(60) NOT NULL,
  minimum_percentage DECIMAL(5,2) NOT NULL,
  warning_percentage DECIMAL(5,2) NOT NULL,
  effective_from DATE NOT NULL,
  effective_to DATE NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  PRIMARY KEY (id),
  UNIQUE KEY uq_att_policy_school_id (school_id,id),
  KEY ix_att_policy_lookup (school_id,academic_year_id,grade_level_id,is_active),
  CONSTRAINT fk_att_policy_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_att_policy_year FOREIGN KEY (school_id,academic_year_id) REFERENCES academic_years(school_id,id),
  CONSTRAINT fk_att_policy_grade FOREIGN KEY (school_id,grade_level_id) REFERENCES grade_levels(school_id,id),
  CONSTRAINT ck_att_policy_thresholds CHECK (minimum_percentage BETWEEN 0 AND 100 AND warning_percentage BETWEEN 0 AND 100)
) ENGINE=InnoDB;

CREATE TABLE attendance_alert_events (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  student_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  policy_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  alert_type VARCHAR(30) NOT NULL,
  attendance_percentage_snapshot DECIMAL(5,2) NOT NULL,
  generated_at DATETIME(6) NOT NULL,
  notification_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NULL,
  delivery_status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
  PRIMARY KEY (id),
  UNIQUE KEY uq_att_alert_school_id (school_id,id),
  KEY ix_att_alert_student (school_id,student_id,generated_at),
  CONSTRAINT fk_att_alert_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_att_alert_student FOREIGN KEY (school_id,student_id) REFERENCES students(school_id,id),
  CONSTRAINT fk_att_alert_policy FOREIGN KEY (school_id,policy_id) REFERENCES attendance_policies(school_id,id),
  CONSTRAINT fk_att_alert_notification FOREIGN KEY (school_id,notification_id) REFERENCES notifications(school_id,id)
) ENGINE=InnoDB;

CREATE TABLE assignment_files (
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  assignment_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  file_asset_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  PRIMARY KEY (school_id,assignment_id,file_asset_id),
  CONSTRAINT fk_assignment_file_assignment FOREIGN KEY (school_id,assignment_id) REFERENCES assignments(school_id,id),
  CONSTRAINT fk_assignment_file_asset FOREIGN KEY (school_id,file_asset_id) REFERENCES file_assets(school_id,id)
) ENGINE=InnoDB;

CREATE TABLE submission_files (
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  submission_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  file_asset_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  PRIMARY KEY (school_id,submission_id,file_asset_id),
  CONSTRAINT fk_submission_file_submission FOREIGN KEY (school_id,submission_id) REFERENCES assignment_submissions(school_id,id),
  CONSTRAINT fk_submission_file_asset FOREIGN KEY (school_id,file_asset_id) REFERENCES file_assets(school_id,id)
) ENGINE=InnoDB;

CREATE TABLE outbox_events (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  aggregate_type VARCHAR(80) NOT NULL,
  aggregate_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  event_type VARCHAR(120) NOT NULL,
  payload_json JSON NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
  attempts SMALLINT NOT NULL DEFAULT 0,
  available_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  claimed_at DATETIME(6) NULL,
  processed_at DATETIME(6) NULL,
  last_error_safe VARCHAR(500) NULL,
  created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  KEY ix_outbox_ready (status,available_at),
  KEY ix_outbox_school_aggregate (school_id,aggregate_type,aggregate_id),
  CONSTRAINT fk_outbox_school FOREIGN KEY (school_id) REFERENCES schools(id)
) ENGINE=InnoDB;

CREATE TABLE idempotency_records (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  user_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  idempotency_key VARCHAR(120) NOT NULL,
  operation_code VARCHAR(120) NOT NULL,
  request_hash CHAR(64) NOT NULL,
  response_status SMALLINT NULL,
  response_json JSON NULL,
  state VARCHAR(20) NOT NULL DEFAULT 'IN_PROGRESS',
  expires_at DATETIME(6) NOT NULL,
  created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_idempotency_scope (school_id,user_id,operation_code,idempotency_key),
  KEY ix_idempotency_expiry (expires_at),
  CONSTRAINT fk_idempotency_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_idempotency_user FOREIGN KEY (user_id) REFERENCES users(id)
) ENGINE=InnoDB;

ALTER TABLE question_bank_items
  ADD COLUMN ai_job_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NULL AFTER source_resource_id,
  ADD CONSTRAINT fk_question_ai_job FOREIGN KEY (school_id,ai_job_id) REFERENCES ai_jobs(school_id,id);

-- Data retention and privacy request lifecycle should be configured with counsel and each school's policy.
CREATE TABLE privacy_requests (
  id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  school_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  requester_user_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  student_id CHAR(36) CHARACTER SET ascii COLLATE ascii_bin NULL,
  request_type VARCHAR(40) NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'OPEN',
  description VARCHAR(1000) NULL,
  received_at DATETIME(6) NOT NULL,
  due_at DATETIME(6) NULL,
  closed_at DATETIME(6) NULL,
  resolution_note VARCHAR(1000) NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_privacy_request_school_id (school_id,id),
  KEY ix_privacy_request_status (school_id,status,received_at),
  CONSTRAINT fk_privacy_school FOREIGN KEY (school_id) REFERENCES schools(id),
  CONSTRAINT fk_privacy_requester FOREIGN KEY (requester_user_id) REFERENCES users(id),
  CONSTRAINT fk_privacy_student FOREIGN KEY (school_id,student_id) REFERENCES students(school_id,id)
) ENGINE=InnoDB;

-- Restore the session setting after the reference DDL.
SET FOREIGN_KEY_CHECKS = 1;
