package com.acme.schoolplatform.schoolconfig.api.rest;

import com.acme.schoolplatform.schoolconfig.api.rest.dto.GradeLevelResponse;
import com.acme.schoolplatform.schoolconfig.application.ManageGradeLevels;
import com.acme.schoolplatform.shared.api.JsonBodies;
import com.acme.schoolplatform.shared.api.JsonObjectReader;
import com.acme.schoolplatform.shared.validation.FieldErrors;
import jakarta.ws.rs.Consumes;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.PATCH;
import jakarta.ws.rs.POST;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.PathParam;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.QueryParam;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import java.util.List;
import java.util.Optional;

/** listGradeLevels, createGradeLevel and updateGradeLevel (ADR-030). School-scoped: X-School-Id is checked first. */
@Path("/api/v1/grade-levels")
public class GradeLevelResource {

    static final String[] READ_ONLY = {"id", "code", "schoolId"};

    private final ManageGradeLevels grades;
    private final JsonBodies jsonBodies;

    public GradeLevelResource(ManageGradeLevels grades, JsonBodies jsonBodies) {
        this.grades = grades;
        this.jsonBodies = jsonBodies;
    }

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    public List<GradeLevelResponse> listGradeLevels(@QueryParam("status") String status) {
        return grades.list(new ManageGradeLevels.ListQuery(Optional.ofNullable(status), List.of())).stream()
                .map(GradeLevelResponse::of).toList();
    }

    @POST
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public Response createGradeLevel(byte[] body) {
        FieldErrors errors = new FieldErrors();
        JsonObjectReader in = JsonObjectReader.of(jsonBodies.readObject(body), errors);
        ManageGradeLevels.CreateCommand command = new ManageGradeLevels.CreateCommand(in.requiredText("code"),
                in.requiredText("name"), in.requiredLong("displayOrder"), errors.asList());
        return Response.status(Response.Status.CREATED).entity(GradeLevelResponse.of(grades.create(command)))
                .build();
    }

    @PATCH
    @Path("/{gradeLevelId}")
    @Consumes(SchoolProfileResource.MERGE_PATCH_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public GradeLevelResponse updateGradeLevel(@PathParam("gradeLevelId") String gradeLevelId, byte[] body) {
        Long id = AcademicStructureRequests.pathId(gradeLevelId);
        FieldErrors errors = new FieldErrors();
        JsonObjectReader in = JsonObjectReader.of(jsonBodies.readObject(body), errors);
        in.rejectReadOnly(READ_ONLY);
        ManageGradeLevels.UpdateCommand command = new ManageGradeLevels.UpdateCommand(id, in.requiredLong("version"),
                in.patchText("name"), in.patchLong("displayOrder"), in.patchText("status"), errors.asList());
        return GradeLevelResponse.of(grades.update(command));
    }
}
