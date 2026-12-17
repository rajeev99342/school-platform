package com.acme.schoolplatform.testsupport;

import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;

/**
 * Test-only school-scoped /api resource that never injects CurrentPrincipal or CurrentSchool
 * (M1-02 V-D4): proves the active-user and school-context filters run regardless.
 */
@Path(NoPrincipalTestResource.PATH)
public class NoPrincipalTestResource {

    public static final String PATH = "/api/test-support/no-principal";

    @GET
    @Produces(MediaType.TEXT_PLAIN)
    public String ok() {
        return "ok";
    }
}
