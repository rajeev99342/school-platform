package com.acme.schoolplatform.identity.domain;

import static com.acme.schoolplatform.shared.auth.Permission.*;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.acme.schoolplatform.shared.auth.Permission;
import com.acme.schoolplatform.shared.auth.PlatformPermission;
import java.util.Arrays;
import java.util.EnumSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.EnumSource;

/**
 * M1-03 golden matrix (ADR-017). Changing the catalogue must bump {@link RolePermissions#VERSION}
 * and add the new version's matrix to {@link #GOLDEN}; editing an existing entry is not allowed.
 */
class RolePermissionsTest {

    private static final Map<RoleCode, Set<Permission>> V1 = Map.of(
            RoleCode.SCHOOL_ADMIN, EnumSet.of(SCHOOL_PROFILE_READ, SCHOOL_PROFILE_MANAGE, ACADEMIC_STRUCTURE_READ,
                    ACADEMIC_STRUCTURE_MANAGE, STAFF_READ, STAFF_CREATE, STAFF_REMOVE, ROLE_ASSIGN, ROLE_REVOKE,
                    STUDENT_READ_ALL, STUDENT_MANAGE, GUARDIAN_MANAGE, ATTENDANCE_READ_SCHOOL, ATTENDANCE_OVERRIDE,
                    ATTENDANCE_CORRECTION_APPROVE, NOTIFICATION_READ_OWN),
            RoleCode.PRINCIPAL, EnumSet.of(SCHOOL_PROFILE_READ, SCHOOL_PROFILE_MANAGE, ACADEMIC_STRUCTURE_READ,
                    STAFF_READ, STAFF_CREATE, STAFF_REMOVE, ROLE_ASSIGN, ROLE_REVOKE, STUDENT_READ_ALL,
                    STUDENT_MANAGE, GUARDIAN_MANAGE, ATTENDANCE_READ_SCHOOL, ATTENDANCE_CORRECTION_APPROVE,
                    NOTIFICATION_READ_OWN),
            RoleCode.TEACHER, EnumSet.of(SCHOOL_PROFILE_READ, ACADEMIC_STRUCTURE_READ, STAFF_CREATE, ROLE_ASSIGN,
                    STUDENT_READ_ASSIGNED, STUDENT_ENROLL_ASSIGNED, JOIN_REQUEST_APPROVE_ASSIGNED,
                    ATTENDANCE_MARK_ASSIGNED, RESOURCE_PUBLISH_ASSIGNED, ASSIGNMENT_MANAGE_ASSIGNED,
                    SUBMISSION_REVIEW_ASSIGNED, NOTIFICATION_READ_OWN),
            RoleCode.NON_TEACHING_STAFF, EnumSet.of(SCHOOL_PROFILE_READ, NOTIFICATION_READ_OWN),
            RoleCode.STUDENT, EnumSet.of(SCHOOL_PROFILE_READ, STUDENT_PROFILE_READ_OWN, RESOURCE_READ_OWN_CLASS,
                    SUBMISSION_CREATE_OWN, NOTIFICATION_READ_OWN),
            RoleCode.PARENT, EnumSet.of(SCHOOL_PROFILE_READ, LINKED_CHILD_READ, LEAVE_REQUEST_CREATE_LINKED,
                    NOTIFICATION_READ_OWN));

    private static final Set<PlatformPermission> PLATFORM_V1 = EnumSet.of(PlatformPermission.SCHOOL_CREATE,
            PlatformPermission.SCHOOL_UPDATE, PlatformPermission.SCHOOL_STATUS_CHANGE,
            PlatformPermission.SCHOOL_LEADER_INVITE, PlatformPermission.SCHOOL_STAFF_RECORD_MANAGE,
            PlatformPermission.SCHOOL_USAGE_AGGREGATE_READ, PlatformPermission.PLATFORM_AUDIT_READ);

    /** Version 2 (ADR-028): the school matrix is unchanged; the platform admin gains SCHOOL_READ. */
    private static final Map<RoleCode, Set<Permission>> V2 = V1;

    private static final Set<PlatformPermission> PLATFORM_V2 = EnumSet.of(PlatformPermission.SCHOOL_READ,
            PlatformPermission.SCHOOL_CREATE, PlatformPermission.SCHOOL_UPDATE,
            PlatformPermission.SCHOOL_STATUS_CHANGE, PlatformPermission.SCHOOL_LEADER_INVITE,
            PlatformPermission.SCHOOL_STAFF_RECORD_MANAGE, PlatformPermission.SCHOOL_USAGE_AGGREGATE_READ,
            PlatformPermission.PLATFORM_AUDIT_READ);

    /** Version 3 (ADR-029): PRINCIPAL alone gains SCHOOL_CODE_FINALIZE; the platform admin is unchanged. */
    private static final Map<RoleCode, Set<Permission>> V3 = Map.of(
            RoleCode.SCHOOL_ADMIN, V2.get(RoleCode.SCHOOL_ADMIN),
            RoleCode.PRINCIPAL, EnumSet.of(SCHOOL_PROFILE_READ, SCHOOL_PROFILE_MANAGE, SCHOOL_CODE_FINALIZE,
                    ACADEMIC_STRUCTURE_READ, STAFF_READ, STAFF_CREATE, STAFF_REMOVE, ROLE_ASSIGN, ROLE_REVOKE,
                    STUDENT_READ_ALL, STUDENT_MANAGE, GUARDIAN_MANAGE, ATTENDANCE_READ_SCHOOL,
                    ATTENDANCE_CORRECTION_APPROVE, NOTIFICATION_READ_OWN),
            RoleCode.TEACHER, V2.get(RoleCode.TEACHER),
            RoleCode.NON_TEACHING_STAFF, V2.get(RoleCode.NON_TEACHING_STAFF),
            RoleCode.STUDENT, V2.get(RoleCode.STUDENT),
            RoleCode.PARENT, V2.get(RoleCode.PARENT));

    private static final Set<PlatformPermission> PLATFORM_V3 = PLATFORM_V2;

    /** Version 4 (ADR-031): SCHOOL_ADMIN and PRINCIPAL gain SUBJECT_MANAGE; the platform admin is unchanged. */
    private static final Map<RoleCode, Set<Permission>> V4 = Map.of(
            RoleCode.SCHOOL_ADMIN, withSubjectManage(V3.get(RoleCode.SCHOOL_ADMIN)),
            RoleCode.PRINCIPAL, withSubjectManage(V3.get(RoleCode.PRINCIPAL)),
            RoleCode.TEACHER, V3.get(RoleCode.TEACHER),
            RoleCode.NON_TEACHING_STAFF, V3.get(RoleCode.NON_TEACHING_STAFF),
            RoleCode.STUDENT, V3.get(RoleCode.STUDENT),
            RoleCode.PARENT, V3.get(RoleCode.PARENT));

    private static final Set<PlatformPermission> PLATFORM_V4 = PLATFORM_V3;

    private static Set<Permission> withSubjectManage(Set<Permission> base) {
        EnumSet<Permission> copy = EnumSet.copyOf(base);
        copy.add(SUBJECT_MANAGE);
        return copy;
    }

    private static final Map<Integer, Map<RoleCode, Set<Permission>>> GOLDEN =
            Map.of(1, V1, 2, V2, 3, V3, 4, V4);
    private static final Map<Integer, Set<PlatformPermission>> PLATFORM_GOLDEN =
            Map.of(1, PLATFORM_V1, 2, PLATFORM_V2, 3, PLATFORM_V3, 4, PLATFORM_V4);

    @Test
    void catalogueMatchesTheGoldenMatrixOfItsVersion() {
        assertEquals(4, RolePermissions.VERSION, "bump only together with a new golden matrix");
        Map<RoleCode, Set<Permission>> golden = GOLDEN.get(RolePermissions.VERSION);
        assertNotNull(golden, "no golden matrix for catalogue version " + RolePermissions.VERSION);
        assertEquals(golden, RolePermissions.catalogue());
        assertEquals(PLATFORM_GOLDEN.get(RolePermissions.VERSION), RolePermissions.platformAdmin());
    }

    @Test
    void version2OnlyAddsSchoolReadToThePlatformAdmin() {
        assertEquals(GOLDEN.get(1), GOLDEN.get(2));
        Set<PlatformPermission> added = EnumSet.copyOf(PLATFORM_GOLDEN.get(2));
        added.removeAll(PLATFORM_GOLDEN.get(1));
        assertEquals(EnumSet.of(PlatformPermission.SCHOOL_READ), added);
        assertTrue(PLATFORM_GOLDEN.get(2).containsAll(PLATFORM_GOLDEN.get(1)));
        assertTrue(RolePermissions.platformAdmin().contains(PlatformPermission.SCHOOL_READ));
    }

    @Test
    void version3OnlyAddsSchoolCodeFinalizeToThePrincipal() {
        for (RoleCode role : RoleCode.values()) {
            Set<Permission> added = EnumSet.noneOf(Permission.class);
            added.addAll(GOLDEN.get(3).get(role));
            added.removeAll(GOLDEN.get(2).get(role));
            Set<Permission> expected = role == RoleCode.PRINCIPAL ? EnumSet.of(SCHOOL_CODE_FINALIZE)
                    : EnumSet.noneOf(Permission.class);
            assertEquals(expected, added, role.name());
            assertTrue(GOLDEN.get(3).get(role).containsAll(GOLDEN.get(2).get(role)), role.name());
        }
        assertEquals(PLATFORM_GOLDEN.get(2), PLATFORM_GOLDEN.get(3));
        // Only the Principal can set the permanent code; not even the School Admin (ADR-029).
        for (RoleCode role : RoleCode.values()) {
            assertEquals(role == RoleCode.PRINCIPAL, RolePermissions.of(role).contains(SCHOOL_CODE_FINALIZE),
                    role.name());
        }
    }

    @Test
    void version4OnlyAddsSubjectManageToSchoolAdminAndPrincipal() {
        for (RoleCode role : RoleCode.values()) {
            Set<Permission> added = EnumSet.noneOf(Permission.class);
            added.addAll(GOLDEN.get(4).get(role));
            added.removeAll(GOLDEN.get(3).get(role));
            boolean leader = role == RoleCode.SCHOOL_ADMIN || role == RoleCode.PRINCIPAL;
            assertEquals(leader ? EnumSet.of(SUBJECT_MANAGE) : EnumSet.noneOf(Permission.class), added, role.name());
            assertTrue(GOLDEN.get(4).get(role).containsAll(GOLDEN.get(3).get(role)), role.name());
            assertEquals(leader, RolePermissions.of(role).contains(SUBJECT_MANAGE), role.name());
        }
        assertEquals(PLATFORM_GOLDEN.get(3), PLATFORM_GOLDEN.get(4));
        // The Principal still cannot manage years, grades or sections.
        assertFalse(RolePermissions.of(RoleCode.PRINCIPAL).contains(ACADEMIC_STRUCTURE_MANAGE));
    }

    @ParameterizedTest
    @EnumSource(RoleCode.class)
    void everyRoleCodeHasANonEmptyCatalogueEntry(RoleCode role) {
        assertFalse(RolePermissions.of(role).isEmpty());
        assertTrue(V1.containsKey(role), "golden matrix misses a role");
    }

    @Test
    void roleCodesArePinned() {
        assertEquals(List.of("SCHOOL_ADMIN", "PRINCIPAL", "TEACHER", "NON_TEACHING_STAFF", "STUDENT", "PARENT"),
                Arrays.stream(RoleCode.values()).map(Enum::name).toList());
    }

    @Test
    void teachersAndNonTeachingStaffHaveNoSchoolWideStudentOrGuardianAccess() {
        for (RoleCode role : List.of(RoleCode.TEACHER, RoleCode.NON_TEACHING_STAFF)) {
            for (Permission forbidden : List.of(STUDENT_READ_ALL, GUARDIAN_MANAGE, ATTENDANCE_READ_SCHOOL)) {
                assertFalse(RolePermissions.of(role).contains(forbidden), role + " has " + forbidden);
            }
        }
    }

    @Test
    void nonTeachingStaffOnlyReadsTheSchoolProfileAndOwnNotifications() {
        // Q-ROLE-3
        assertEquals(EnumSet.of(SCHOOL_PROFILE_READ, NOTIFICATION_READ_OWN),
                RolePermissions.of(RoleCode.NON_TEACHING_STAFF));
    }

    @Test
    void platformPermissionsNeverReadStudentOrGuardianData() {
        for (PlatformPermission permission : PlatformPermission.values()) {
            String name = permission.name();
            for (String word : List.of("STUDENT", "GUARDIAN", "PARENT", "CHILD", "ATTENDANCE", "SUBMISSION")) {
                assertFalse(name.contains(word), name);
            }
        }
    }

    @Test
    void platformAndSchoolPermissionsAreDisjointTypes() {
        assertFalse(Permission.class.isAssignableFrom(PlatformPermission.class));
        assertFalse(PlatformPermission.class.isAssignableFrom(Permission.class));
        Set<String> school = EnumSet.allOf(Permission.class).stream().map(Enum::name)
                .collect(java.util.stream.Collectors.toSet());
        for (PlatformPermission permission : PlatformPermission.values()) {
            assertFalse(school.contains(permission.name()), permission.name());
        }
    }

    @Test
    void noWildcardPermissionExists() {
        for (Permission permission : Permission.values()) {
            assertFalse(permission.name().equals("ALL") || permission.name().contains("ANY")
                    || permission.name().contains("WILDCARD"), permission.name());
        }
    }

    @Test
    void namesWithAssignedLinkedOrOwnRequireAnObjectCheck() {
        for (Permission permission : Permission.values()) {
            String name = permission.name();
            boolean scopedName = name.contains("ASSIGNED") || name.contains("LINKED") || name.contains("OWN");
            assertEquals(scopedName, permission.requiresObjectCheck(), name);
        }
    }

    @Test
    void unionCombinesRolesAndIsEmptyForNoRoles() {
        Set<Permission> union = RolePermissions.union(List.of(RoleCode.TEACHER, RoleCode.PARENT));
        assertTrue(union.containsAll(V1.get(RoleCode.TEACHER)));
        assertTrue(union.containsAll(V1.get(RoleCode.PARENT)));
        assertEquals(V1.get(RoleCode.TEACHER).size() + 2, union.size());
        assertTrue(RolePermissions.union(List.of()).isEmpty());
    }

    @Test
    void catalogueIsImmutable() {
        assertThrows(UnsupportedOperationException.class,
                () -> RolePermissions.of(RoleCode.STUDENT).add(STUDENT_READ_ALL));
        assertThrows(UnsupportedOperationException.class,
                () -> RolePermissions.catalogue().put(RoleCode.STUDENT, Set.of()));
        assertThrows(UnsupportedOperationException.class,
                () -> RolePermissions.platformAdmin().clear());
    }

    @Test
    void roleCodeParsingIsExact() {
        assertEquals(RoleCode.NON_TEACHING_STAFF, RoleCode.fromCode("NON_TEACHING_STAFF").orElseThrow());
        for (String bad : new String[] {null, "", "teacher", "TEACHER ", " TEACHER", "PLATFORM_SUPER_ADMIN"}) {
            assertTrue(RoleCode.fromCode(bad).isEmpty(), String.valueOf(bad));
        }
    }
}
