package com.acme.schoolplatform.schoolconfig.api.rest;

import com.acme.schoolplatform.schoolconfig.api.rest.dto.AcademicYearPageResponse;
import com.acme.schoolplatform.schoolconfig.api.rest.dto.AcademicYearResponse;
import com.acme.schoolplatform.schoolconfig.application.ManageAcademicYears;
import com.acme.schoolplatform.shared.api.JsonBodies;
import com.acme.schoolplatform.shared.api.JsonObjectReader;
import com.acme.schoolplatform.shared.api.PageParams;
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
import java.util.Optional;

/**
 * listAcademicYears, createAcademicYear, getAcademicYear, updateAcademicYear, setCurrentAcademicYear
 * and archiveAcademicYear (ADR-030). School-scoped: X-School-Id is checked first.
 */
@Path("/api/v1/academic-years")
public class AcademicYearResource {

    /** Read-only in a year patch: use the set-current and archive commands instead. */
    static final String[] READ_ONLY = {"id", "schoolId", "status", "isCurrent"};

    private final ManageAcademicYears years;
    private final JsonBodies jsonBodies;

    public AcademicYearResource(ManageAcademicYears years, JsonBodies jsonBodies) {
        this.years = years;
        this.jsonBodies = jsonBodies;
    }

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    public AcademicYearPageResponse listAcademicYears(@QueryParam("status") String status,
            @QueryParam("page") String page, @QueryParam("size") String size) {
        FieldErrors errors = new FieldErrors();
        PageParams paging = PageParams.parse(page, size, errors);
        return AcademicYearPageResponse.of(years.list(
                new ManageAcademicYears.ListQuery(Optional.ofNullable(status), paging.page(), paging.size(),
                        errors.asList())));
    }

    @POST
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public Response createAcademicYear(byte[] body) {
        FieldErrors errors = new FieldErrors();
        JsonObjectReader in = JsonObjectReader.of(jsonBodies.readObject(body), errors);
        ManageAcademicYears.CreateCommand command = new ManageAcademicYears.CreateCommand(in.requiredText("name"),
                in.requiredText("startsOn"), in.requiredText("endsOn"), errors.asList());
        return Response.status(Response.Status.CREATED).entity(AcademicYearResponse.of(years.create(command)))
                .build();
    }

    @GET
    @Path("/{academicYearId}")
    @Produces(MediaType.APPLICATION_JSON)
    public AcademicYearResponse getAcademicYear(@PathParam("academicYearId") String academicYearId) {
        return AcademicYearResponse.of(years.get(AcademicStructureRequests.pathId(academicYearId)));
    }

    @PATCH
    @Path("/{academicYearId}")
    @Consumes(SchoolProfileResource.MERGE_PATCH_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public AcademicYearResponse updateAcademicYear(@PathParam("academicYearId") String academicYearId,
            byte[] body) {
        Long id = AcademicStructureRequests.pathId(academicYearId);
        FieldErrors errors = new FieldErrors();
        JsonObjectReader in = JsonObjectReader.of(jsonBodies.readObject(body), errors);
        in.rejectReadOnly(READ_ONLY);
        ManageAcademicYears.UpdateCommand command = new ManageAcademicYears.UpdateCommand(id,
                in.requiredLong("version"), in.patchText("name"), in.patchText("startsOn"), in.patchText("endsOn"),
                errors.asList());
        return AcademicYearResponse.of(years.update(command));
    }

    @POST
    @Path("/{academicYearId}/current")
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public AcademicYearResponse setCurrentAcademicYear(@PathParam("academicYearId") String academicYearId,
            byte[] body) {
        return AcademicYearResponse.of(years.setCurrent(command(academicYearId, body)));
    }

    @POST
    @Path("/{academicYearId}/archive")
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public AcademicYearResponse archiveAcademicYear(@PathParam("academicYearId") String academicYearId,
            byte[] body) {
        return AcademicYearResponse.of(years.archive(command(academicYearId, body)));
    }

    private ManageAcademicYears.VersionedCommand command(String academicYearId, byte[] body) {
        Long id = AcademicStructureRequests.pathId(academicYearId);
        FieldErrors errors = new FieldErrors();
        JsonObjectReader in = JsonObjectReader.of(jsonBodies.readObject(body), errors);
        return new ManageAcademicYears.VersionedCommand(id, in.requiredLong("version"), errors.asList());
    }
}
