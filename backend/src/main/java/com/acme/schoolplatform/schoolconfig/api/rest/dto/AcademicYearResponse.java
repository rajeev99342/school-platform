package com.acme.schoolplatform.schoolconfig.api.rest.dto;

import com.acme.schoolplatform.schoolconfig.domain.AcademicYear;

/** Contract {@code AcademicYear}. Dates are ISO yyyy-MM-dd. No schoolId: the school is the one in X-School-Id. */
public record AcademicYearResponse(Long id, String name, String startsOn, String endsOn, boolean isCurrent,
        String status, long version) {

    public static AcademicYearResponse of(AcademicYear y) {
        return new AcademicYearResponse(y.id(), y.name(), y.startsOn().toString(), y.endsOn().toString(),
                y.isCurrent(), y.status().name(), y.version());
    }
}
