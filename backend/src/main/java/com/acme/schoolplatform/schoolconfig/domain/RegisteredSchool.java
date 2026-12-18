package com.acme.schoolplatform.schoolconfig.domain;

import java.time.Instant;
import java.util.Objects;

/** A school's profile with its creation instant (UTC), for the Platform Admin (ADR-028). */
public record RegisteredSchool(SchoolProfile profile, Instant createdAt) {

    public RegisteredSchool {
        Objects.requireNonNull(profile, "profile");
        Objects.requireNonNull(createdAt, "createdAt");
    }
}
