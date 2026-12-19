package com.acme.schoolplatform.identity.domain;

import static com.acme.schoolplatform.shared.auth.Permission.*;

import com.acme.schoolplatform.shared.auth.Permission;
import com.acme.schoolplatform.shared.auth.PlatformPermission;
import java.util.Collection;
import java.util.Collections;
import java.util.EnumMap;
import java.util.EnumSet;
import java.util.Map;
import java.util.Set;

/**
 * Code-defined role → permission catalogue (ADR-017, Q-ROLE-3). Any change must bump
 * {@link #VERSION} and add a new golden matrix to {@code RolePermissionsTest}.
 */
public final class RolePermissions {

    /**
     * 2: SCHOOL_READ added to the platform admin (ADR-028). 3: SCHOOL_CODE_FINALIZE added to
     * PRINCIPAL only (ADR-029). 4: SUBJECT_MANAGE added to
     * SCHOOL_ADMIN and PRINCIPAL (ADR-031).
     */
    public static final int VERSION = 4;

    private static final Map<RoleCode, Set<Permission>> CATALOGUE;
    private static final Set<PlatformPermission> PLATFORM_ADMIN = Collections.unmodifiableSet(EnumSet.of(
            PlatformPermission.SCHOOL_READ,
            PlatformPermission.SCHOOL_CREATE,
            PlatformPermission.SCHOOL_UPDATE,
            PlatformPermission.SCHOOL_STATUS_CHANGE,
            PlatformPermission.SCHOOL_LEADER_INVITE,
            PlatformPermission.SCHOOL_STAFF_RECORD_MANAGE,
            PlatformPermission.SCHOOL_USAGE_AGGREGATE_READ,
            PlatformPermission.PLATFORM_AUDIT_READ));

    static {
        EnumSet<Permission> schoolAdmin = EnumSet.of(
                SCHOOL_PROFILE_READ, SCHOOL_PROFILE_MANAGE, ACADEMIC_STRUCTURE_READ, ACADEMIC_STRUCTURE_MANAGE,
                SUBJECT_MANAGE, STAFF_READ, STAFF_CREATE, STAFF_REMOVE, ROLE_ASSIGN, ROLE_REVOKE, STUDENT_READ_ALL,
                STUDENT_MANAGE, GUARDIAN_MANAGE, ATTENDANCE_READ_SCHOOL, ATTENDANCE_OVERRIDE,
                ATTENDANCE_CORRECTION_APPROVE, NOTIFICATION_READ_OWN);

        EnumSet<Permission> principal = EnumSet.copyOf(schoolAdmin);
        principal.removeAll(EnumSet.of(ACADEMIC_STRUCTURE_MANAGE, ATTENDANCE_OVERRIDE));
        principal.add(SCHOOL_CODE_FINALIZE);

        EnumSet<Permission> teacher = EnumSet.of(
                SCHOOL_PROFILE_READ, ACADEMIC_STRUCTURE_READ, STAFF_CREATE, ROLE_ASSIGN, STUDENT_READ_ASSIGNED,
                STUDENT_ENROLL_ASSIGNED, JOIN_REQUEST_APPROVE_ASSIGNED, ATTENDANCE_MARK_ASSIGNED,
                RESOURCE_PUBLISH_ASSIGNED, ASSIGNMENT_MANAGE_ASSIGNED, SUBMISSION_REVIEW_ASSIGNED,
                NOTIFICATION_READ_OWN);

        EnumSet<Permission> nonTeachingStaff = EnumSet.of(SCHOOL_PROFILE_READ, NOTIFICATION_READ_OWN);

        EnumSet<Permission> student = EnumSet.of(
                SCHOOL_PROFILE_READ, STUDENT_PROFILE_READ_OWN, RESOURCE_READ_OWN_CLASS, SUBMISSION_CREATE_OWN,
                NOTIFICATION_READ_OWN);

        EnumSet<Permission> parent = EnumSet.of(
                SCHOOL_PROFILE_READ, LINKED_CHILD_READ, LEAVE_REQUEST_CREATE_LINKED, NOTIFICATION_READ_OWN);

        Map<RoleCode, Set<Permission>> catalogue = new EnumMap<>(RoleCode.class);
        catalogue.put(RoleCode.SCHOOL_ADMIN, Collections.unmodifiableSet(schoolAdmin));
        catalogue.put(RoleCode.PRINCIPAL, Collections.unmodifiableSet(principal));
        catalogue.put(RoleCode.TEACHER, Collections.unmodifiableSet(teacher));
        catalogue.put(RoleCode.NON_TEACHING_STAFF, Collections.unmodifiableSet(nonTeachingStaff));
        catalogue.put(RoleCode.STUDENT, Collections.unmodifiableSet(student));
        catalogue.put(RoleCode.PARENT, Collections.unmodifiableSet(parent));
        for (RoleCode role : RoleCode.values()) {
            if (!catalogue.containsKey(role)) {
                throw new ExceptionInInitializerError("No permissions defined for a role code");
            }
        }
        CATALOGUE = Collections.unmodifiableMap(catalogue);
    }

    private RolePermissions() {
    }

    public static Set<Permission> of(RoleCode role) {
        return CATALOGUE.get(role);
    }

    /** Union of the roles' permissions; empty for no roles. */
    public static Set<Permission> union(Collection<RoleCode> roles) {
        EnumSet<Permission> result = EnumSet.noneOf(Permission.class);
        for (RoleCode role : roles) {
            result.addAll(of(role));
        }
        return Collections.unmodifiableSet(result);
    }

    /** Permissions of a user listed in platform_admins. */
    public static Set<PlatformPermission> platformAdmin() {
        return PLATFORM_ADMIN;
    }

    /** The whole catalogue, for tests and documentation. */
    public static Map<RoleCode, Set<Permission>> catalogue() {
        return CATALOGUE;
    }
}
