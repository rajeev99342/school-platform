package com.acme.schoolplatform.schoolconfig.domain;

/** PLANNED on creation, ACTIVE once current, ARCHIVED is read-only. CHECK ck_academic_years_status (V7). */
public enum AcademicYearStatus {
    PLANNED, ACTIVE, ARCHIVED
}
