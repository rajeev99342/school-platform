package com.acme.schoolplatform.shared.auth;

import java.util.Collections;
import java.util.EnumSet;
import java.util.Objects;
import java.util.Set;

/** A platform admin's platform-level permissions for the current request (never school permissions). */
public record PlatformAccess(Long userId, Set<PlatformPermission> permissions) {

    public PlatformAccess {
        Objects.requireNonNull(userId, "userId");
        Objects.requireNonNull(permissions, "permissions");
        if (permissions.isEmpty()) {
            throw new IllegalArgumentException("PlatformAccess needs at least one permission");
        }
        permissions = Collections.unmodifiableSet(EnumSet.copyOf(permissions));
    }

    public boolean has(PlatformPermission permission) {
        return permissions.contains(permission);
    }

    /** @throws PermissionDeniedException when the permission is not held */
    public void require(PlatformPermission permission) {
        if (!has(permission)) {
            throw new PermissionDeniedException();
        }
    }
}
