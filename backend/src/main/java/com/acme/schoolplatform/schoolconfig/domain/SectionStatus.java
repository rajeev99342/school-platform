package com.acme.schoolplatform.schoolconfig.domain;

/** Sections are never deleted (ADR-030). CHECK ck_sections_status (V7). */
public enum SectionStatus {
    ACTIVE, ARCHIVED
}
