package com.acme.schoolplatform.shared.auth;

import static org.junit.jupiter.api.Assertions.assertDoesNotThrow;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertSame;
import static org.junit.jupiter.api.Assertions.assertThrows;

import java.util.Set;
import org.junit.jupiter.api.Test;

class CurrentSchoolTest {

    private static final SchoolAccess ACCESS =
            new SchoolAccess(7L, 70L, 700L, Set.of(Permission.SCHOOL_PROFILE_READ));

    @Test
    void getBeforeSetThrows() {
        CurrentSchool current = new CurrentSchool();
        assertThrows(IllegalStateException.class, current::get);
        assertThrows(IllegalStateException.class, current::schoolId);
        assertThrows(IllegalStateException.class, () -> current.require(Permission.SCHOOL_PROFILE_READ));
    }

    @Test
    void setTwiceThrows() {
        CurrentSchool current = new CurrentSchool();
        current.set(ACCESS);
        assertThrows(IllegalStateException.class, () -> current.set(ACCESS));
        assertThrows(NullPointerException.class, () -> new CurrentSchool().set(null));
        assertSame(ACCESS, current.get());
    }

    @Test
    void requireDelegatesToTheResolvedAccess() {
        CurrentSchool current = new CurrentSchool();
        current.set(ACCESS);
        assertEquals(7L, current.schoolId());
        assertDoesNotThrow(() -> current.require(Permission.SCHOOL_PROFILE_READ));
        assertThrows(PermissionDeniedException.class, () -> current.require(Permission.STUDENT_MANAGE));
    }
}
