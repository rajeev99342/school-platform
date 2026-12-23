package com.acme.schoolplatform.testsupport;

import com.acme.schoolplatform.shared.auth.CurrentPrincipal;
import com.acme.schoolplatform.shared.auth.WithoutSchoolContext;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;

/** Test-only /api resource whose method opts out of the school context (M1-04 tests). */
@Path(OptOutTestResource.PATH)
public class OptOutTestResource {

    public static final String PATH = "/api/test-support/no-school";

    private final CurrentPrincipal currentPrincipal;

    public OptOutTestResource(CurrentPrincipal currentPrincipal) {
        this.currentPrincipal = currentPrincipal;
    }

    @GET
    @WithoutSchoolContext(userLevel = true)
    @Produces(MediaType.TEXT_PLAIN)
    public String userId() {
        return currentPrincipal.get().userId().toString();
    }
}
