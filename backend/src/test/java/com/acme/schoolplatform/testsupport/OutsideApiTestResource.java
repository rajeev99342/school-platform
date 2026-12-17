package com.acme.schoolplatform.testsupport;

import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;

/** Test-only JAX-RS resource outside /api: the /api-only filters must leave it alone. Returns a constant. */
@Path(OutsideApiTestResource.PATH)
public class OutsideApiTestResource {

    public static final String PATH = "/test-support/outside-api";

    @GET
    @Produces(MediaType.TEXT_PLAIN)
    public String ok() {
        return "ok";
    }
}
