package com.acme.schoolplatform.shared.auth;

import jakarta.enterprise.context.RequestScoped;
import java.util.Optional;

/**
 * The platform-admin authority of the current /api request (ADR-028), the platform counterpart of
 * {@link CurrentSchool}. Platform endpoints are {@link WithoutSchoolContext} and ignore
 * {@code X-School-Id}; they call {@link #require(PlatformPermission)} instead. The
 * {@link PlatformAccessResolver} (the app-owned {@code platform_admins} registry, read from the
 * database) is consulted at most once per request, so removing an admin takes effect on the next
 * request. A caller that is not a platform admin, or lacks the permission, gets 403
 * {@code PERMISSION_DENIED}; every school role is refused here because school roles never grant
 * platform permissions.
 *
 * <p>A successful {@link #require} marks the request as checked ({@link #granted()}).
 * {@link PlatformAccessGuardResponseFilter} turns any 2xx answer of a platform opt-out that was
 * never checked into a 500, so a platform endpoint that forgets the check fails closed.
 */
@RequestScoped
public class CurrentPlatformAdmin {

    private final CurrentPrincipal currentPrincipal;
    private final PlatformAccessResolver resolver;
    private Optional<PlatformAccess> access;
    private boolean granted;

    public CurrentPlatformAdmin(CurrentPrincipal currentPrincipal, PlatformAccessResolver resolver) {
        this.currentPrincipal = currentPrincipal;
        this.resolver = resolver;
    }

    /**
     * The caller's platform access when it holds {@code permission}.
     *
     * @throws PermissionDeniedException when the caller is not a platform admin or lacks the permission
     */
    public PlatformAccess require(PlatformPermission permission) {
        PlatformAccess resolved = resolve().orElseThrow(PermissionDeniedException::new);
        resolved.require(permission);
        granted = true;
        return resolved;
    }

    /** The acting platform admin's user id; only after a successful {@link #require}. */
    public Long userId() {
        return resolve().orElseThrow(PermissionDeniedException::new).userId();
    }

    /** True once {@link #require} has succeeded during this request. */
    boolean granted() {
        return granted;
    }

    private Optional<PlatformAccess> resolve() {
        if (access == null) {
            Long userId = currentPrincipal.get().userId();
            Optional<PlatformAccess> resolved = resolver.resolve(userId.toString());
            if (resolved.isPresent() && !resolved.get().userId().equals(userId)) {
                throw new IllegalStateException("Resolved platform access belongs to another user");
            }
            access = resolved;
        }
        return access;
    }
}
