package com.acme.schoolplatform.testsupport;

import com.acme.schoolplatform.shared.auth.CurrentPrincipal;
import com.acme.schoolplatform.shared.auth.WithoutSchoolContext;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;

/**
 * Test-only /api resource that returns the resolved user id (M1-02 tests). Not in production code.
 * User-level, like /me, so it opts out of the school context (ADR-019).
 */
@Path("/api/test-support/principal")
public class PrincipalTestResource {

    public static final String PATH = "/api/test-support/principal";

    private final CurrentPrincipal currentPrincipal;

    public PrincipalTestResource(CurrentPrincipal currentPrincipal) {
        this.currentPrincipal = currentPrincipal;
    }

    @GET
    @WithoutSchoolContext(userLevel = true)
    @Produces(MediaType.TEXT_PLAIN)
    public String userId() {
        return currentPrincipal.get().userId().toString();
    }
}
