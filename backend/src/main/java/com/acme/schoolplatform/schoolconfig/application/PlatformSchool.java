package com.acme.schoolplatform.schoolconfig.application;

import com.acme.schoolplatform.schoolconfig.domain.Campus;
import com.acme.schoolplatform.schoolconfig.domain.RegisteredSchool;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfile;
import java.time.Instant;
import java.util.Objects;

/**
 * A school as the Platform Admin sees it (ADR-028): profile, default campus ({@code null} when the
 * school has none) and creation instant. Holds no user, membership, student or guardian data.
 */
public record PlatformSchool(SchoolProfile profile, Campus defaultCampus, Instant createdAt) {

    public PlatformSchool {
        Objects.requireNonNull(profile, "profile");
        Objects.requireNonNull(createdAt, "createdAt");
    }

    static PlatformSchool of(RegisteredSchool school, Campus defaultCampus) {
        return new PlatformSchool(school.profile(), defaultCampus, school.createdAt());
    }
}
