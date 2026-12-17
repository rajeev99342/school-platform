package com.acme.schoolplatform.identity.domain;

import java.time.Instant;
import java.util.Objects;

/**
 * A global platform user, created on first authenticated login (ADR-012). Holds no contact
 * details (ADR-015); {@code displayName} is never copied from token claims.
 */
public record User(Long id, OidcIdentity identity, UserStatus status, String displayName, Instant lastLoginAt) {

    public User {
        Objects.requireNonNull(id, "id");
        Objects.requireNonNull(identity, "identity");
        Objects.requireNonNull(status, "status");
    }

    public boolean isActive() {
        return status.isActive();
    }

    /** Never print the identity or display name. */
    @Override
    public String toString() {
        return "User[id=" + id + ", status=" + status + "]";
    }
}
