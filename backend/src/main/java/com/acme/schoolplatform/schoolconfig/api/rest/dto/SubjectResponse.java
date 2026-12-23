package com.acme.schoolplatform.schoolconfig.api.rest.dto;

import com.acme.schoolplatform.schoolconfig.domain.Subject;

/** Contract {@code Subject}. {@code isActive} is derived from the status; {@code description} is null when not set. */
public record SubjectResponse(Long id, String code, String name, String description, String status, boolean isActive,
        long version) {

    public static SubjectResponse of(Subject s) {
        return new SubjectResponse(s.id(), s.code(), s.name(), s.description(), s.status().name(), s.isActive(),
                s.version());
    }
}
