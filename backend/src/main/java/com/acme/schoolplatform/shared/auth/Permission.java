package com.acme.schoolplatform.shared.auth;

/**
 * School-scoped permissions (ADR-017, catalogue v1). Modules check permissions, never role codes.
 * Which role grants which permission is defined in code by the identity module's
 * {@code RolePermissions}, pinned by a golden-matrix test.
 *
 * <p>A permission only says what a caller may <em>attempt</em>. Permissions marked
 * {@link #requiresObjectCheck() object-scoped} (names containing {@code ASSIGNED}, {@code LINKED}
 * or {@code OWN}) are a coarse gate: the slice that uses them must also verify the target object
 * (teaching assignment, active guardian link, the caller's own record).
 *
 * <p>There is deliberately no wildcard permission. Platform permissions are a separate type
 * ({@link PlatformPermission}), so a platform admin can never satisfy a school permission.
 */
public enum Permission {
    SCHOOL_PROFILE_READ(false),
    SCHOOL_PROFILE_MANAGE(false),
    /** Set the school's permanent code, once (ADR-029); PRINCIPAL only. */
    SCHOOL_CODE_FINALIZE(false),
    ACADEMIC_STRUCTURE_READ(false),
    ACADEMIC_STRUCTURE_MANAGE(false),
    /** Create and edit subjects; SCHOOL_ADMIN and PRINCIPAL (ADR-031). */
    SUBJECT_MANAGE(false),
    STAFF_READ(false),
    STAFF_CREATE(false),
    STAFF_REMOVE(false),
    ROLE_ASSIGN(false),
    ROLE_REVOKE(false),
    STUDENT_READ_ALL(false),
    STUDENT_MANAGE(false),
    GUARDIAN_MANAGE(false),
    ATTENDANCE_READ_SCHOOL(false),
    ATTENDANCE_OVERRIDE(false),
    ATTENDANCE_CORRECTION_APPROVE(false),
    STUDENT_READ_ASSIGNED(true),
    STUDENT_ENROLL_ASSIGNED(true),
    JOIN_REQUEST_APPROVE_ASSIGNED(true),
    ATTENDANCE_MARK_ASSIGNED(true),
    RESOURCE_PUBLISH_ASSIGNED(true),
    ASSIGNMENT_MANAGE_ASSIGNED(true),
    SUBMISSION_REVIEW_ASSIGNED(true),
    STUDENT_PROFILE_READ_OWN(true),
    RESOURCE_READ_OWN_CLASS(true),
    SUBMISSION_CREATE_OWN(true),
    LINKED_CHILD_READ(true),
    LEAVE_REQUEST_CREATE_LINKED(true),
    NOTIFICATION_READ_OWN(true);

    private final boolean objectScoped;

    Permission(boolean objectScoped) {
        this.objectScoped = objectScoped;
    }

    /** True when holding this permission is never enough on its own: the target object must be checked too. */
    public boolean requiresObjectCheck() {
        return objectScoped;
    }
}
