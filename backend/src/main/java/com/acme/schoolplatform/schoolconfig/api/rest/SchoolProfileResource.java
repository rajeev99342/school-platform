package com.acme.schoolplatform.schoolconfig.api.rest;

import com.acme.schoolplatform.schoolconfig.api.rest.dto.SchoolProfileResponse;
import com.acme.schoolplatform.schoolconfig.application.GetSchoolProfile;
import com.acme.schoolplatform.schoolconfig.application.UpdateSchoolProfile;
import com.acme.schoolplatform.shared.api.JsonBodies;
import com.acme.schoolplatform.shared.api.JsonObjectReader;
import com.acme.schoolplatform.shared.validation.FieldErrors;
import jakarta.ws.rs.Consumes;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.PATCH;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;

/** getSchoolProfile and updateSchoolProfile (ADR-027). School-scoped: X-School-Id is checked first. */
@Path("/api/v1/school/profile")
public class SchoolProfileResource {

    public static final String MERGE_PATCH_JSON = "application/merge-patch+json";

    /** Read-only properties: sending any of them (even unchanged) is a field error. */
    static final String[] READ_ONLY = {"id", "code", "status", "defaultLanguage", "schoolId"};

    private final GetSchoolProfile getSchoolProfile;
    private final UpdateSchoolProfile updateSchoolProfile;
    private final JsonBodies jsonBodies;

    public SchoolProfileResource(GetSchoolProfile getSchoolProfile, UpdateSchoolProfile updateSchoolProfile,
            JsonBodies jsonBodies) {
        this.getSchoolProfile = getSchoolProfile;
        this.updateSchoolProfile = updateSchoolProfile;
        this.jsonBodies = jsonBodies;
    }

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    public SchoolProfileResponse getSchoolProfile() {
        return SchoolProfileResponse.of(getSchoolProfile.execute());
    }

    @PATCH
    @Consumes(MERGE_PATCH_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public SchoolProfileResponse updateSchoolProfile(byte[] body) {
        FieldErrors errors = new FieldErrors();
        JsonObjectReader in = JsonObjectReader.of(jsonBodies.readObject(body), errors);
        in.rejectReadOnly(READ_ONLY);
        UpdateSchoolProfile.Command command = new UpdateSchoolProfile.Command(in.requiredLong("version"),
                in.patchText("name"), in.patchText("shortName"), in.patchText("board"),
                in.patchText("managementType"), in.patchText("affiliationNumber"), in.patchText("udiseCode"),
                in.patchLong("establishedYear"), in.patchText("mediumOfInstruction"), in.patchText("contactPhone"),
                in.patchText("contactEmail"), in.patchText("website"), in.patchText("timezone"), errors.asList());
        return SchoolProfileResponse.of(updateSchoolProfile.execute(command));
    }
}
