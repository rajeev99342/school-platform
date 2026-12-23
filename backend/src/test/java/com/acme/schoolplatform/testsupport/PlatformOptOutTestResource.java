package com.acme.schoolplatform.testsupport;

import com.acme.schoolplatform.shared.api.ResourceNotFoundException;
import com.acme.schoolplatform.shared.auth.CurrentPlatformAdmin;
import com.acme.schoolplatform.shared.auth.PlatformPermission;
import com.acme.schoolplatform.shared.auth.WithoutSchoolContext;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.POST;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import java.net.URI;

/**
 * Test-only platform opt-outs (ADR-028) for the runtime guard: methods that forget
 * {@link CurrentPlatformAdmin#require} must never answer 2xx, and the guard must never change a
 * rejection. Not in production code.
 */
@Path(PlatformOptOutTestResource.PATH)
public class PlatformOptOutTestResource {

    public static final String PATH = "/api/test-support/platform-opt-out";

    private final CurrentPlatformAdmin platformAdmin;

    public PlatformOptOutTestResource(CurrentPlatformAdmin platformAdmin) {
        this.platformAdmin = platformAdmin;
    }

    /** Forgets require(): would leak "unchecked" to anyone. */
    @GET
    @Path("unchecked")
    @WithoutSchoolContext
    @Produces(MediaType.TEXT_PLAIN)
    public String unchecked() {
        return "unchecked";
    }

    /** Forgets require() and answers 201 with a Location header. */
    @POST
    @Path("unchecked")
    @WithoutSchoolContext
    @Produces(MediaType.APPLICATION_JSON)
    public Response uncheckedCreate() {
        return Response.created(URI.create(PATH + "/unchecked/1")).entity("{\"id\":\"1\"}").build();
    }

    /** Forgets require() but rejects anyway: the guard must keep the 404. */
    @GET
    @Path("unchecked-not-found")
    @WithoutSchoolContext
    @Produces(MediaType.TEXT_PLAIN)
    public String uncheckedNotFound() {
        throw new ResourceNotFoundException();
    }

    /** Asks for the acting user id without require(): not a grant. */
    @GET
    @Path("user-id-only")
    @WithoutSchoolContext
    @Produces(MediaType.TEXT_PLAIN)
    public String userIdOnly() {
        return platformAdmin.userId().toString();
    }

    /** Does the check: a platform admin gets 200, anyone else 403. */
    @GET
    @Path("checked")
    @WithoutSchoolContext
    @Produces(MediaType.TEXT_PLAIN)
    public String checked() {
        return platformAdmin.require(PlatformPermission.SCHOOL_READ).userId().toString();
    }
}
