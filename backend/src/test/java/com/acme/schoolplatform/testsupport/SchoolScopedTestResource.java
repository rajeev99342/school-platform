package com.acme.schoolplatform.testsupport;

import com.acme.schoolplatform.shared.auth.CurrentSchool;
import com.acme.schoolplatform.shared.auth.Permission;
import jakarta.ws.rs.Consumes;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.POST;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import java.util.Map;

/** Test-only school-scoped /api resource (M1-04 tests). Not in production code. */
@Path(SchoolScopedTestResource.PATH)
public class SchoolScopedTestResource {

    public static final String PATH = "/api/test-support/school";

    private final CurrentSchool currentSchool;

    public SchoolScopedTestResource(CurrentSchool currentSchool) {
        this.currentSchool = currentSchool;
    }

    @GET
    @Produces(MediaType.TEXT_PLAIN)
    public String schoolId() {
        return currentSchool.schoolId().toString();
    }

    @POST
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.TEXT_PLAIN)
    public Response create(Map<String, Object> body) {
        currentSchool.require(Permission.STUDENT_MANAGE);
        return Response.status(Response.Status.CREATED).entity(currentSchool.schoolId().toString()).build();
    }
}
