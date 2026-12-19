package com.acme.schoolplatform.testsupport;

import com.acme.schoolplatform.shared.auth.CurrentSchool;
import com.acme.schoolplatform.shared.auth.WithoutSchoolContext;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;

/** Test-only: an opted-out method that wrongly uses CurrentSchool must fail (500), never run unscoped. */
@Path(OptOutCallsCurrentSchoolTestResource.PATH)
public class OptOutCallsCurrentSchoolTestResource {

    public static final String PATH = "/api/test-support/no-school-misuse";

    private final CurrentSchool currentSchool;

    public OptOutCallsCurrentSchoolTestResource(CurrentSchool currentSchool) {
        this.currentSchool = currentSchool;
    }

    @GET
    @WithoutSchoolContext(userLevel = true)
    @Produces(MediaType.TEXT_PLAIN)
    public String schoolId() {
        return currentSchool.schoolId().toString();
    }
}
