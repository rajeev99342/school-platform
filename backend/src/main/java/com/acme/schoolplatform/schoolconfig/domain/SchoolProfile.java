package com.acme.schoolplatform.schoolconfig.domain;

import java.time.Instant;

/**
 * A school's profile (ADR-027). {@code id}, {@code code}, {@code codeFinalizedAt},
 * {@code defaultLanguage} and {@code status} are read-only here; everything else is editable
 * through {@code UpdateSchoolProfile}. {@code code} and {@code codeFinalizedAt} change only through
 * {@code FinalizeSchoolCode} (ADR-029): {@code codeFinalizedAt} is null while the code is temporary
 * or legacy. {@code version} is the optimistic-lock version.
 */
public record SchoolProfile(Long id, String code, Instant codeFinalizedAt, String name, String shortName,
        SchoolBoard board, SchoolManagementType managementType, String affiliationNumber, String udiseCode, Short establishedYear,
        String mediumOfInstruction, String contactPhone, String contactEmail, String website, String timezone,
        String defaultLanguage, String status, long version) {

    @Override
    public String toString() {
        // Never prints contact details (ADR-015).
        return "SchoolProfile[id=" + id + ", version=" + version + "]";
    }
}
