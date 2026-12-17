package com.acme.schoolplatform.shared.auth;

import jakarta.enterprise.context.RequestScoped;
import java.util.Objects;

/**
 * The school context of the current /api request (ADR-019): the caller's {@link SchoolAccess} in
 * the school selected by {@code X-School-Id}, resolved and checked by
 * {@link SchoolContextRequestFilter} before the resource method runs. Modules take the school id
 * for data access from here only, never from a path or body value.
 *
 * <p>Never returns null: on a {@link WithoutSchoolContext} method, or outside an /api request,
 * {@link #get()} throws {@link IllegalStateException} (a programming error, 500), so code can never
 * silently run without tenant scope.
 */
@RequestScoped
public class CurrentSchool {

    private SchoolAccess access;

    /** @throws IllegalStateException when no school context was resolved for this request */
    public SchoolAccess get() {
        if (access == null) {
            throw new IllegalStateException("No school context was resolved for this request");
        }
        return access;
    }

    public Long schoolId() {
        return get().schoolId();
    }

    /** Operation-level gate; see {@link SchoolAccess#require(Permission)} for object-scoped permissions. */
    public void require(Permission permission) {
        get().require(permission);
    }

    /** Set once per request by {@link SchoolContextRequestFilter}. */
    void set(SchoolAccess resolved) {
        Objects.requireNonNull(resolved, "resolved");
        if (access != null) {
            throw new IllegalStateException("The school context is already set for this request");
        }
        access = resolved;
    }
}
