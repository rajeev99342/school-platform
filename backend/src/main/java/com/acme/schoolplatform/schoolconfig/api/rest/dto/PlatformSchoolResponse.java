package com.acme.schoolplatform.schoolconfig.api.rest.dto;

import com.acme.schoolplatform.schoolconfig.application.PlatformSchool;
import java.time.Instant;

/** Contract {@code PlatformSchool} (ADR-028). No user, membership, student or guardian data. */
public record PlatformSchoolResponse(SchoolProfileResponse profile, CampusResponse defaultCampus, Instant createdAt) {

    public static PlatformSchoolResponse of(PlatformSchool s) {
        return new PlatformSchoolResponse(SchoolProfileResponse.of(s.profile()),
                s.defaultCampus() == null ? null : CampusResponse.of(s.defaultCampus()), s.createdAt());
    }

    @Override
    public String toString() {
        return "PlatformSchoolResponse[" + profile + "]";
    }
}
