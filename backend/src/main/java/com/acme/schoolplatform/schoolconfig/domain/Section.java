package com.acme.schoolplatform.schoolconfig.domain;

import java.util.Objects;

/** A class section of one grade in one academic year on one campus (ADR-030). {@code capacity} may be null. */
public record Section(Long id, Long schoolId, Long academicYearId, Long gradeLevelId, Long campusId, String name,
        Integer capacity, SectionStatus status, long version) {

    public Section {
        Objects.requireNonNull(schoolId, "schoolId");
        Objects.requireNonNull(academicYearId, "academicYearId");
        Objects.requireNonNull(gradeLevelId, "gradeLevelId");
        Objects.requireNonNull(campusId, "campusId");
        Objects.requireNonNull(name, "name");
        Objects.requireNonNull(status, "status");
    }
}
