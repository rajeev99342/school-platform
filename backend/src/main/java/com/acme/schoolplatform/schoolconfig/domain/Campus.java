package com.acme.schoolplatform.schoolconfig.domain;

import java.util.Objects;

/** A campus of one school (ADR-027). {@code id} is null before the campus is inserted. */
public record Campus(Long id, Long schoolId, String code, String name, PostalAddress address, boolean isDefault,
        CampusStatus status, long version) {

    public Campus {
        Objects.requireNonNull(schoolId, "schoolId");
        Objects.requireNonNull(code, "code");
        Objects.requireNonNull(name, "name");
        Objects.requireNonNull(address, "address");
        Objects.requireNonNull(status, "status");
    }

    public boolean isActive() {
        return status == CampusStatus.ACTIVE;
    }
}
