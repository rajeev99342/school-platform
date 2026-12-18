package com.acme.schoolplatform.schoolconfig.domain;

import java.util.Objects;

/** A grade level (class 1, class 2, ...) of one school (ADR-030). */
public record GradeLevel(Long id, Long schoolId, String code, String name, int displayOrder, GradeLevelStatus status,
        long version) {

    public GradeLevel {
        Objects.requireNonNull(schoolId, "schoolId");
        Objects.requireNonNull(code, "code");
        Objects.requireNonNull(name, "name");
        Objects.requireNonNull(status, "status");
    }
}
