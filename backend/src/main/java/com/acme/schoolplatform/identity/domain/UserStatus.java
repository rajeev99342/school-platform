package com.acme.schoolplatform.identity.domain;

/** Global account status (users.status). Only ACTIVE users may use the API. */
public enum UserStatus {
    ACTIVE,
    LOCKED,
    DISABLED;

    public boolean isActive() {
        return this == ACTIVE;
    }
}
