package com.acme.schoolplatform.schoolconfig.domain;

/**
 * A school's profile (ADR-027). {@code id}, {@code code}, {@code defaultLanguage} and
 * {@code status} are read-only here; everything else is editable through
 * {@code UpdateSchoolProfile}. {@code version} is the optimistic-lock version.
 */
public record SchoolProfile(Long id, String code, String name, String shortName, SchoolBoard board,
        SchoolManagementType managementType, String affiliationNumber, String udiseCode, Short establishedYear,
        String mediumOfInstruction, String contactPhone, String contactEmail, String website, String timezone,
        String defaultLanguage, String status, long version) {

    @Override
    public String toString() {
        // Never prints contact details (ADR-015).
        return "SchoolProfile[id=" + id + ", version=" + version + "]";
    }
}
