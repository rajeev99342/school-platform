package com.acme.schoolplatform.identity.domain;

/** school_memberships.status. Only ACTIVE memberships grant access; rows are never deleted. */
public enum MembershipStatus {
    ACTIVE,
    SUSPENDED,
    REMOVED;

    public boolean isActive() {
        return this == ACTIVE;
    }
}
