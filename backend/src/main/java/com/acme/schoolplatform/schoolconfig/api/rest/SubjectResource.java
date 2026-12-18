package com.acme.schoolplatform.schoolconfig.api.rest;

import com.acme.schoolplatform.schoolconfig.api.rest.dto.SubjectResponse;
import com.acme.schoolplatform.schoolconfig.application.ManageSubjects;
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

/** listSubjects, createSubject and updateSubject (ADR-030). School-scoped: X-School-Id is checked first. */
@Path("/api/v1/subjects")
public class SubjectResource {

    static final String[] READ_ONLY = {"id", "code", "schoolId", "isActive"};

    private final ManageSubjects subjects;
    private final JsonBodies jsonBodies;

    public SubjectResource(ManageSubjects subjects, JsonBodies jsonBodies) {
        this.subjects = subjects;
        this.jsonBodies = jsonBodies;
    }

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    public List<SubjectResponse> listSubjects(@QueryParam("status") String status) {
        return subjects.list(new ManageSubjects.ListQuery(Optional.ofNullable(status), List.of())).stream()
                .map(SubjectResponse::of).toList();
    }

    @POST
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public Response createSubject(byte[] body) {
        FieldErrors errors = new FieldErrors();
        JsonObjectReader in = JsonObjectReader.of(jsonBodies.readObject(body), errors);
        ManageSubjects.CreateCommand command = new ManageSubjects.CreateCommand(in.requiredText("code"),
                in.requiredText("name"), in.optionalText("description"), errors.asList());
        return Response.status(Response.Status.CREATED).entity(SubjectResponse.of(subjects.create(command))).build();
    }

    @PATCH
    @Path("/{subjectId}")
    @Consumes(SchoolProfileResource.MERGE_PATCH_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public SubjectResponse updateSubject(@PathParam("subjectId") String subjectId, byte[] body) {
        Long id = AcademicStructureRequests.pathId(subjectId);
        FieldErrors errors = new FieldErrors();
        JsonObjectReader in = JsonObjectReader.of(jsonBodies.readObject(body), errors);
        in.rejectReadOnly(READ_ONLY);
        ManageSubjects.UpdateCommand command = new ManageSubjects.UpdateCommand(id, in.requiredLong("version"),
                in.patchText("name"), in.patchText("description"), in.patchText("status"), errors.asList());
        return SubjectResponse.of(subjects.update(command));
    }
}
