package com.acme.schoolplatform.identity.domain;

import java.util.List;
import java.util.Objects;

/**
 * One of a user's ACTIVE memberships in an ACTIVE school, for GET /me, with its raw role codes as
 * stored (unknown codes are filtered by the application rule, never trusted).
 */
public record MembershipSummary(Long schoolId, Long membershipId, String schoolName, List<String> roleCodes) {

    public MembershipSummary {
        Objects.requireNonNull(schoolId, "schoolId");
        Objects.requireNonNull(membershipId, "membershipId");
        Objects.requireNonNull(schoolName, "schoolName");
        roleCodes = List.copyOf(roleCodes);
    }
}
