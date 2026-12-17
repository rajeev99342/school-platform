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
        assertTrue(ActiveUserRequestFilter.isApiPath("/api;x=1/v1/me"), "same match as the no-store filter");
        assertTrue(ActiveUserRequestFilter.isApiPath("/api;x=1"));
        assertFalse(ActiveUserRequestFilter.isApiPath("/apix"));
        assertFalse(ActiveUserRequestFilter.isApiPath("/apix/v1/me"));
        // V-02: a percent-decoded CR/LF (%0D/%0A) in the JAX-RS path must not take the request
        // outside /api; the result matches the old startsWith("/api/") check.
        assertTrue(ActiveUserRequestFilter.isApiPath("/api/v1/x\n"));
        assertTrue(ActiveUserRequestFilter.isApiPath("/api/v1/x\r"));
        assertTrue(ActiveUserRequestFilter.isApiPath("/api/\n"));
        assertTrue(ActiveUserRequestFilter.isApiPath("/api;x=1\n/v1/me"));
        assertFalse(ActiveUserRequestFilter.isApiPath("/api\n"), "not /api or /api/..., as before");
        assertFalse(ActiveUserRequestFilter.isApiPath("/apix\n/v1"));
        assertFalse(ActiveUserRequestFilter.isApiPath(null));
    }
}
