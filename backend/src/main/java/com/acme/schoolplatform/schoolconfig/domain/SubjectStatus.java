package com.acme.schoolplatform.schoolconfig.domain;

/** Subjects are never deleted (ADR-030). CHECK ck_subjects_status (V7). */
public enum SubjectStatus {
    ACTIVE, INACTIVE
}
