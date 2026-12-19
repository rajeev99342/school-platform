package com.acme.schoolplatform.schoolconfig.api.rest;

import com.acme.schoolplatform.schoolconfig.api.rest.dto.SectionResponse;
import com.acme.schoolplatform.schoolconfig.application.ManageSections;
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

/**
 * listSections, createSection, getSection, updateSection and archiveSection (ADR-030). School-scoped:
 * X-School-Id is checked first.
 */
@Path("/api/v1/sections")
public class SectionResource {

    /** Read-only in a section patch; the year and grade are fixed at creation, archive via the command. */
    static final String[] READ_ONLY = {"id", "schoolId", "academicYearId", "gradeLevelId", "status"};

    private final ManageSections sections;
    private final JsonBodies jsonBodies;

    public SectionResource(ManageSections sections, JsonBodies jsonBodies) {
        this.sections = sections;
        this.jsonBodies = jsonBodies;
    }

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    public List<SectionResponse> listSections(@QueryParam("academicYearId") String academicYearId,
            @QueryParam("gradeLevelId") String gradeLevelId, @QueryParam("status") String status) {
        FieldErrors errors = new FieldErrors();
        Optional<Long> yearId = AcademicStructureRequests.queryId(academicYearId, "academicYearId", errors);
        Optional<Long> gradeId = AcademicStructureRequests.queryId(gradeLevelId, "gradeLevelId", errors);
        return sections.list(new ManageSections.ListQuery(yearId, gradeId, Optional.ofNullable(status),
                errors.asList())).stream().map(SectionResponse::of).toList();
    }

    @POST
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public Response createSection(byte[] body) {
        FieldErrors errors = new FieldErrors();
        JsonObjectReader in = JsonObjectReader.of(jsonBodies.readObject(body), errors);
        ManageSections.CreateCommand command = new ManageSections.CreateCommand(in.requiredLong("academicYearId"),
                in.requiredLong("gradeLevelId"), in.requiredLong("campusId"), in.requiredText("name"),
                in.optionalLong("capacity"), errors.asList());
        return Response.status(Response.Status.CREATED).entity(SectionResponse.of(sections.create(command))).build();
    }

    @GET
    @Path("/{sectionId}")
    @Produces(MediaType.APPLICATION_JSON)
    public SectionResponse getSection(@PathParam("sectionId") String sectionId) {
        return SectionResponse.of(sections.get(AcademicStructureRequests.pathId(sectionId)));
    }

    @PATCH
    @Path("/{sectionId}")
    @Consumes(SchoolProfileResource.MERGE_PATCH_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public SectionResponse updateSection(@PathParam("sectionId") String sectionId, byte[] body) {
        Long id = AcademicStructureRequests.pathId(sectionId);
        FieldErrors errors = new FieldErrors();
        JsonObjectReader in = JsonObjectReader.of(jsonBodies.readObject(body), errors);
        in.rejectReadOnly(READ_ONLY);
        ManageSections.UpdateCommand command = new ManageSections.UpdateCommand(id, in.requiredLong("version"),
                in.patchText("name"), in.patchLong("capacity"), in.patchLong("campusId"), errors.asList());
        return SectionResponse.of(sections.update(command));
    }

    @POST
    @Path("/{sectionId}/archive")
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public SectionResponse archiveSection(@PathParam("sectionId") String sectionId, byte[] body) {
        Long id = AcademicStructureRequests.pathId(sectionId);
        FieldErrors errors = new FieldErrors();
        JsonObjectReader in = JsonObjectReader.of(jsonBodies.readObject(body), errors);
        return SectionResponse.of(
                sections.archive(new ManageSections.ArchiveCommand(id, in.requiredLong("version"), errors.asList())));
    }
}
