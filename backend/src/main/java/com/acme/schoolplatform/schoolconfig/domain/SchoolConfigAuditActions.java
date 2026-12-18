package com.acme.schoolplatform.schoolconfig.domain;

/** Audit action codes and entity types written by schoolconfig (ADR-027, ADR-028, ADR-029). */
public final class SchoolConfigAuditActions {

    public static final String SCHOOL_CREATED = "SCHOOL_CREATED";
    public static final String SCHOOL_PROFILE_UPDATED = "SCHOOL_PROFILE_UPDATED";
    public static final String SCHOOL_STATUS_CHANGED = "SCHOOL_STATUS_CHANGED";
    public static final String SCHOOL_CODE_FINALIZED = "SCHOOL_CODE_FINALIZED";
    public static final String CAMPUS_CREATED = "CAMPUS_CREATED";
    public static final String CAMPUS_UPDATED = "CAMPUS_UPDATED";
    public static final String CAMPUS_STATUS_CHANGED = "CAMPUS_STATUS_CHANGED";
    public static final String CAMPUS_DEFAULT_CHANGED = "CAMPUS_DEFAULT_CHANGED";

    public static final String ENTITY_SCHOOL = "SCHOOL";
    public static final String ENTITY_CAMPUS = "CAMPUS";

    private SchoolConfigAuditActions() {
    }
}
