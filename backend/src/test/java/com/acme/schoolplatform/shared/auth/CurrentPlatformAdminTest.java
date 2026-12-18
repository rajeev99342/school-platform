package com.acme.schoolplatform.shared.auth;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.EnumSet;
import java.util.Optional;
import java.util.concurrent.atomic.AtomicInteger;
import org.junit.jupiter.api.Test;

/** ADR-028: the platform counterpart of CurrentSchool fails closed and resolves once per request. */
class CurrentPlatformAdminTest {

    private static CurrentPrincipal principal(long userId) {
        return new CurrentPrincipal(null, null) {
            @Override
            public ResolvedPrincipal get() {
                return new ResolvedPrincipal(userId);
            }
        };
    }

    @Test
    void nonAdminIsDeniedForEveryPermission() {
        CurrentPlatformAdmin admin = new CurrentPlatformAdmin(principal(5), id -> Optional.empty());
        for (PlatformPermission permission : PlatformPermission.values()) {
            assertThrows(PermissionDeniedException.class, () -> admin.require(permission));
        }
        assertThrows(PermissionDeniedException.class, admin::userId);
    }

    @Test
    void adminWithThePermissionPassesAndMissingPermissionIsDenied() {
        CurrentPlatformAdmin admin = new CurrentPlatformAdmin(principal(5),
                id -> Optional.of(new PlatformAccess(5L, EnumSet.of(PlatformPermission.SCHOOL_READ))));
        assertEquals(5L, admin.require(PlatformPermission.SCHOOL_READ).userId());
        assertEquals(5L, admin.userId());
        assertThrows(PermissionDeniedException.class, () -> admin.require(PlatformPermission.SCHOOL_CREATE));
    }

    @Test
    void resolverIsCalledOncePerRequestWithTheCallersId() {
        AtomicInteger calls = new AtomicInteger();
        CurrentPlatformAdmin admin = new CurrentPlatformAdmin(principal(9), id -> {
            calls.incrementAndGet();
            assertEquals("9", id);
            return Optional.of(new PlatformAccess(9L, EnumSet.allOf(PlatformPermission.class)));
        });
        admin.require(PlatformPermission.SCHOOL_UPDATE);
        admin.require(PlatformPermission.SCHOOL_STATUS_CHANGE);
        admin.userId();
        assertEquals(1, calls.get());
    }

    @Test
    void onlyASuccessfulRequireGrantsTheRequest() {
        CurrentPlatformAdmin admin = new CurrentPlatformAdmin(principal(5),
                id -> Optional.of(new PlatformAccess(5L, EnumSet.of(PlatformPermission.SCHOOL_READ))));
        assertFalse(admin.granted());
        admin.userId();
        assertFalse(admin.granted(), "reading the user id is not a grant");
        assertThrows(PermissionDeniedException.class, () -> admin.require(PlatformPermission.SCHOOL_CREATE));
        assertFalse(admin.granted(), "a denied permission is not a grant");
        admin.require(PlatformPermission.SCHOOL_READ);
        assertTrue(admin.granted());

        CurrentPlatformAdmin nonAdmin = new CurrentPlatformAdmin(principal(6), id -> Optional.empty());
        assertThrows(PermissionDeniedException.class, () -> nonAdmin.require(PlatformPermission.SCHOOL_READ));
        assertFalse(nonAdmin.granted());
    }

    @Test
    void accessOfAnotherUserIsAProgrammingError() {
        CurrentPlatformAdmin admin = new CurrentPlatformAdmin(principal(9),
                id -> Optional.of(new PlatformAccess(10L, EnumSet.allOf(PlatformPermission.class))));
        assertThrows(IllegalStateException.class, () -> admin.require(PlatformPermission.SCHOOL_READ));
    }
}
