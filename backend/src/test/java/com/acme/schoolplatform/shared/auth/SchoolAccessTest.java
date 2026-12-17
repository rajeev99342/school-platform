package com.acme.schoolplatform.shared.auth;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.EnumSet;
import java.util.Set;
import org.junit.jupiter.api.Test;

class SchoolAccessTest {

    private static final Long SCHOOL = 3000001000001L;
    private static final Long MEMBERSHIP = 3000003000001L;
    private static final Long USER = 3000002000001L;

    @Test
    void requireThrowsPermissionDeniedProblemForMissingPermission() {
        SchoolAccess access = new SchoolAccess(SCHOOL, MEMBERSHIP, USER, EnumSet.of(Permission.SCHOOL_PROFILE_READ));
        access.require(Permission.SCHOOL_PROFILE_READ);
        PermissionDeniedException denied = assertThrows(PermissionDeniedException.class,
                () -> access.require(Permission.STUDENT_READ_ALL));
        assertEquals(403, denied.status());
        assertEquals("PERMISSION_DENIED", denied.code());
        assertFalse(denied.detail().contains("STUDENT_READ_ALL"), "detail must not name the permission");
    }

    @Test
    void permissionsAreAnImmutableCopy() {
        EnumSet<Permission> source = EnumSet.of(Permission.SCHOOL_PROFILE_READ);
        SchoolAccess access = new SchoolAccess(SCHOOL, MEMBERSHIP, USER, source);
        source.add(Permission.STUDENT_READ_ALL);
        assertFalse(access.has(Permission.STUDENT_READ_ALL));
        assertThrows(UnsupportedOperationException.class, () -> access.permissions().add(Permission.STUDENT_MANAGE));
    }

    @Test
    void accessWithoutPermissionsCannotExist() {
        assertThrows(IllegalArgumentException.class, () -> new SchoolAccess(SCHOOL, MEMBERSHIP, USER, Set.of()));
    }

    @Test
    void platformAccessRequire() {
        PlatformAccess access = new PlatformAccess(USER, EnumSet.of(PlatformPermission.SCHOOL_CREATE));
        assertTrue(access.has(PlatformPermission.SCHOOL_CREATE));
        assertThrows(PermissionDeniedException.class, () -> access.require(PlatformPermission.PLATFORM_AUDIT_READ));
    }
}
