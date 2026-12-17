package com.acme.schoolplatform.shared.auth;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import org.junit.jupiter.api.Test;

class ActiveUserRequestFilterTest {

    @Test
    void appliesOnlyToApiPaths() {
        assertTrue(ActiveUserRequestFilter.isApiPath("/api/v1/me"));
        assertTrue(ActiveUserRequestFilter.isApiPath("/api"));
        assertTrue(ActiveUserRequestFilter.isApiPath("api/v1/me"));
        assertFalse(ActiveUserRequestFilter.isApiPath("/q/health"));
        assertFalse(ActiveUserRequestFilter.isApiPath("/apix"));
        assertFalse(ActiveUserRequestFilter.isApiPath(null));
    }
}
