package com.acme.schoolplatform.shared.auth;

import java.util.Objects;

/** The authenticated caller mapped to an ACTIVE platform user (users.id). */
public record ResolvedPrincipal(Long userId) {

    public ResolvedPrincipal {
        Objects.requireNonNull(userId, "userId");
    }
}
