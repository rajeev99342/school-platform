package com.acme.schoolplatform.schoolconfig.domain;

/** Audit action codes and entity types written by schoolconfig (ADR-027, ADR-028, ADR-029, ADR-030). */
public final class SchoolConfigAuditActions {

    public static final String SCHOOL_CREATED = "SCHOOL_CREATED";
    public static final String SCHOOL_PROFILE_UPDATED = "SCHOOL_PROFILE_UPDATED";
    public static final String SCHOOL_STATUS_CHANGED = "SCHOOL_STATUS_CHANGED";
    public static final String SCHOOL_CODE_FINALIZED = "SCHOOL_CODE_FINALIZED";
    public static final String CAMPUS_CREATED = "CAMPUS_CREATED";
    public static final String CAMPUS_UPDATED = "CAMPUS_UPDATED";
    public static final String CAMPUS_STATUS_CHANGED = "CAMPUS_STATUS_CHANGED";
    public static final String CAMPUS_DEFAULT_CHANGED = "CAMPUS_DEFAULT_CHANGED";
    public static final String ACADEMIC_YEAR_CREATED = "ACADEMIC_YEAR_CREATED";
    public static final String ACADEMIC_YEAR_UPDATED = "ACADEMIC_YEAR_UPDATED";
    public static final String ACADEMIC_YEAR_SET_CURRENT = "ACADEMIC_YEAR_SET_CURRENT";
    public static final String ACADEMIC_YEAR_ARCHIVED = "ACADEMIC_YEAR_ARCHIVED";
    public static final String GRADE_LEVEL_CREATED = "GRADE_LEVEL_CREATED";
    public static final String GRADE_LEVEL_UPDATED = "GRADE_LEVEL_UPDATED";
    public static final String SECTION_CREATED = "SECTION_CREATED";
    public static final String SECTION_UPDATED = "SECTION_UPDATED";
    public static final String SECTION_ARCHIVED = "SECTION_ARCHIVED";
    public static final String SUBJECT_CREATED = "SUBJECT_CREATED";
    public static final String SUBJECT_UPDATED = "SUBJECT_UPDATED";

    public static final String ENTITY_SCHOOL = "SCHOOL";
    public static final String ENTITY_CAMPUS = "CAMPUS";
    public static final String ENTITY_ACADEMIC_YEAR = "ACADEMIC_YEAR";
    public static final String ENTITY_GRADE_LEVEL = "GRADE_LEVEL";
    public static final String ENTITY_SECTION = "SECTION";
    public static final String ENTITY_SUBJECT = "SUBJECT";

    private SchoolConfigAuditActions() {
    }
}
