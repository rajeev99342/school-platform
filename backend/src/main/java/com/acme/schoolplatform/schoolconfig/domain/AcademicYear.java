package com.acme.schoolplatform.schoolconfig.domain;

import java.time.LocalDate;
import java.util.Objects;

/** An academic year of one school (ADR-030). {@code id} is null before the year is inserted. */
public record AcademicYear(Long id, Long schoolId, String name, LocalDate startsOn, LocalDate endsOn,
        boolean isCurrent, AcademicYearStatus status, long version) {

    public AcademicYear {
        Objects.requireNonNull(schoolId, "schoolId");
        Objects.requireNonNull(name, "name");
        Objects.requireNonNull(startsOn, "startsOn");
        Objects.requireNonNull(endsOn, "endsOn");
        Objects.requireNonNull(status, "status");
    }

    public boolean isArchived() {
        return status == AcademicYearStatus.ARCHIVED;
    }
}
