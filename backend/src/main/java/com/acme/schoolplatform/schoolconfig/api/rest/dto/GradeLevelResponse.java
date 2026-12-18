package com.acme.schoolplatform.schoolconfig.api.rest.dto;

import com.acme.schoolplatform.schoolconfig.domain.GradeLevel;

/** Contract {@code GradeLevel}. */
public record GradeLevelResponse(Long id, String code, String name, int displayOrder, String status, long version) {

    public static GradeLevelResponse of(GradeLevel g) {
        return new GradeLevelResponse(g.id(), g.code(), g.name(), g.displayOrder(), g.status().name(), g.version());
    }
}
