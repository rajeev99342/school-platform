package com.acme.schoolplatform.identity.domain;

import java.util.List;
import java.util.Objects;

/**
 * A user's ACTIVE membership in an ACTIVE school with its raw role codes as stored. Codes are kept
 * as strings so an unexpected value is ignored by the resolver instead of failing the request.
 */
public record ActiveMembershipRoles(Long schoolId, Long membershipId, Long userId, List<String> roleCodes) {

    public ActiveMembershipRoles {
        Objects.requireNonNull(schoolId, "schoolId");
        Objects.requireNonNull(membershipId, "membershipId");
        Objects.requireNonNull(userId, "userId");
        roleCodes = List.copyOf(roleCodes);
    }
}
