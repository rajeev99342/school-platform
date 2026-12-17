package com.acme.schoolplatform.identity.domain;

import java.util.Optional;

/** Tenant-aware persistence port for school memberships. Every method takes the school id. */
public interface SchoolMembershipRepository {

    /**
     * One read: the user's membership in the school with its role codes, only when the membership
     * is ACTIVE, the school is ACTIVE and the user is not a platform admin (Q-ROLE-2). A membership
     * without role rows is returned with an empty code list.
     */
    Optional<ActiveMembershipRoles> findActiveMembershipRoles(Long schoolId, Long userId);
}
