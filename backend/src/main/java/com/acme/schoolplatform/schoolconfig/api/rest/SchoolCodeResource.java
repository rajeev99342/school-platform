package com.acme.schoolplatform.schoolconfig.api.rest;

import com.acme.schoolplatform.schoolconfig.api.rest.dto.SchoolProfileResponse;
import com.acme.schoolplatform.schoolconfig.application.FinalizeSchoolCode;
import com.acme.schoolplatform.shared.api.JsonBodies;
import com.acme.schoolplatform.shared.api.JsonObjectReader;
import com.acme.schoolplatform.shared.validation.FieldErrors;
import jakarta.ws.rs.Consumes;
import jakarta.ws.rs.POST;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;

/**
 * finalizeSchoolCode (ADR-029). School-scoped: X-School-Id is checked first. Body
 * {@code SchoolCodeFinalization}: {@code code} and {@code version} are required (an explicit null is
 * "is required"); unknown fields, {@code schoolId} included, are ignored.
 */
@Path("/api/v1/school/code-finalization")
public class SchoolCodeResource {

    private final FinalizeSchoolCode finalizeSchoolCode;
    private final JsonBodies jsonBodies;

    public SchoolCodeResource(FinalizeSchoolCode finalizeSchoolCode, JsonBodies jsonBodies) {
        this.finalizeSchoolCode = finalizeSchoolCode;
        this.jsonBodies = jsonBodies;
    }

    @POST
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public SchoolProfileResponse finalizeSchoolCode(byte[] body) {
        FieldErrors errors = new FieldErrors();
        JsonObjectReader in = JsonObjectReader.of(jsonBodies.readObject(body), errors);
        FinalizeSchoolCode.Command command = new FinalizeSchoolCode.Command(in.requiredText("code"),
                in.requiredLong("version"), errors.asList());
        return SchoolProfileResponse.of(finalizeSchoolCode.execute(command));
    }
}
