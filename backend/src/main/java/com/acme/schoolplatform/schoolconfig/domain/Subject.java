package com.acme.schoolplatform.schoolconfig.domain;

import java.util.Objects;

/** A subject taught in one school (ADR-030). {@code description} may be null. */
public record Subject(Long id, Long schoolId, String code, String name, String description, SubjectStatus status,
        long version) {

    public Subject {
        Objects.requireNonNull(schoolId, "schoolId");
        Objects.requireNonNull(code, "code");
        Objects.requireNonNull(name, "name");
        Objects.requireNonNull(status, "status");
    }

    public boolean isActive() {
        return status == SubjectStatus.ACTIVE;
    }
}
