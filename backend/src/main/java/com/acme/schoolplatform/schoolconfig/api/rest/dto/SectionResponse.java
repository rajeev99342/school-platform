package com.acme.schoolplatform.schoolconfig.api.rest.dto;

import com.acme.schoolplatform.schoolconfig.domain.Section;

/** Contract {@code Section}. {@code capacity} is null when not set. */
public record SectionResponse(Long id, Long academicYearId, Long gradeLevelId, Long campusId, String name,
        Integer capacity, String status, long version) {

    public static SectionResponse of(Section s) {
        return new SectionResponse(s.id(), s.academicYearId(), s.gradeLevelId(), s.campusId(), s.name(),
                s.capacity(), s.status().name(), s.version());
    }
}
