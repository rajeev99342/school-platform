package com.acme.schoolplatform.shared.auth;

import java.util.Collections;
import java.util.EnumSet;
import java.util.Objects;
import java.util.Set;

/**
 * What the caller may attempt in one school for the current request: the union of the permissions
 * of the roles on their single ACTIVE membership in an ACTIVE school (ADR-017). Role codes are
 * deliberately not exposed; modules check permissions only. Resolved per request, never cached.
 *
 * <p>Always holds at least one permission: a membership without usable roles has no access at all.
 */
public record SchoolAccess(Long schoolId, Long membershipId, Long userId, Set<Permission> permissions) {

    public SchoolAccess {
        Objects.requireNonNull(schoolId, "schoolId");
        Objects.requireNonNull(membershipId, "membershipId");
        Objects.requireNonNull(userId, "userId");
        Objects.requireNonNull(permissions, "permissions");
        if (permissions.isEmpty()) {
            throw new IllegalArgumentException("SchoolAccess needs at least one permission");
        }
        permissions = Collections.unmodifiableSet(EnumSet.copyOf(permissions));
    }

    public boolean has(Permission permission) {
        return permissions.contains(permission);
    }

    /**
     * Operation-level gate. For {@link Permission#requiresObjectCheck() object-scoped} permissions
     * ({@code _ASSIGNED}, {@code _LINKED}, {@code _OWN} and similar) passing this check is
     * <strong>not</strong> sufficient: the caller must also verify the target object (teaching
     * assignment, active guardian link, own record) before acting.
     *
     * @throws PermissionDeniedException when the permission is not held
     */
    public void require(Permission permission) {
        if (!has(permission)) {
            throw new PermissionDeniedException();
        }
    }
}
