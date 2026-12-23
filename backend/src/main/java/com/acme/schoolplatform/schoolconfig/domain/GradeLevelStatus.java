package com.acme.schoolplatform.schoolconfig.domain;

/** Grade levels are never deleted (ADR-030). CHECK ck_grade_levels_status (V7). */
public enum GradeLevelStatus {
    ACTIVE, INACTIVE
}
