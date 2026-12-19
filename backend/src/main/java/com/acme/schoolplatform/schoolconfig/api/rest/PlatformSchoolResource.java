package com.acme.schoolplatform.schoolconfig.api.rest;

import com.acme.schoolplatform.schoolconfig.api.rest.dto.PlatformSchoolPageResponse;
import com.acme.schoolplatform.schoolconfig.api.rest.dto.PlatformSchoolResponse;
import com.acme.schoolplatform.schoolconfig.application.CreateSchool;
import com.acme.schoolplatform.schoolconfig.application.GetPlatformSchool;
import com.acme.schoolplatform.schoolconfig.application.ListPlatformSchools;
import com.acme.schoolplatform.schoolconfig.application.UpdatePlatformDefaultCampus;
import com.acme.schoolplatform.schoolconfig.application.UpdatePlatformSchool;
import com.acme.schoolplatform.shared.api.JsonBodies;
import com.acme.schoolplatform.shared.api.JsonObjectReader;
import com.acme.schoolplatform.shared.api.PageParams;
import com.acme.schoolplatform.shared.auth.CurrentPlatformAdmin;
import com.acme.schoolplatform.shared.auth.PlatformPermission;
import com.acme.schoolplatform.shared.auth.WithoutSchoolContext;
import com.acme.schoolplatform.shared.validation.FieldErrors;
import com.acme.schoolplatform.shared.validation.PatchField;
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
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

/**
 * Platform school operations (ADR-028): listPlatformSchools, createPlatformSchool,
 * getPlatformSchool, updatePlatformSchool and updatePlatformSchoolDefaultCampus. Every method is
 * {@link WithoutSchoolContext} (pinned by the golden allowlist), so {@code X-School-Id} is ignored,
 * and starts with the platform permission check, so any other caller gets 403 PERMISSION_DENIED
 * before the body is read. The use cases check again (resolved once per request).
 */
@Path("/api/v1/platform/schools")
public class PlatformSchoolResource {

    /** Read-only in a create body. */
    static final String[] CREATE_READ_ONLY = {"id", "code", "status", "defaultLanguage", "schoolId"};
    /** Read-only in a school patch; status is editable here. */
    static final String[] PATCH_READ_ONLY = {"id", "code", "defaultLanguage", "schoolId"};
    /** Not editable through the platform default-campus patch. */
    static final String[] CAMPUS_READ_ONLY = {"id", "code", "schoolId", "isDefault", "status"};

    private final CurrentPlatformAdmin platformAdmin;
    private final ListPlatformSchools listSchools;
    private final CreateSchool createSchool;
    private final GetPlatformSchool getSchool;
    private final UpdatePlatformSchool updateSchool;
    private final UpdatePlatformDefaultCampus updateDefaultCampus;
    private final JsonBodies jsonBodies;

    public PlatformSchoolResource(CurrentPlatformAdmin platformAdmin, ListPlatformSchools listSchools,
            CreateSchool createSchool, GetPlatformSchool getSchool, UpdatePlatformSchool updateSchool,
            UpdatePlatformDefaultCampus updateDefaultCampus, JsonBodies jsonBodies) {
        this.platformAdmin = platformAdmin;
        this.listSchools = listSchools;
        this.createSchool = createSchool;
        this.getSchool = getSchool;
        this.updateSchool = updateSchool;
        this.updateDefaultCampus = updateDefaultCampus;
        this.jsonBodies = jsonBodies;
    }

    @GET
    @WithoutSchoolContext
    @Produces(MediaType.APPLICATION_JSON)
    public PlatformSchoolPageResponse listPlatformSchools(@QueryParam("status") String status,
            @QueryParam("page") String page, @QueryParam("size") String size) {
        platformAdmin.require(PlatformPermission.SCHOOL_READ);
        FieldErrors errors = new FieldErrors();
        PageParams paging = PageParams.parse(page, size, errors);
        return PlatformSchoolPageResponse.of(listSchools.execute(new ListPlatformSchools.Query(
                Optional.ofNullable(status), paging.page(), paging.size(), errors.asList())));
    }

    @POST
    @WithoutSchoolContext
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public Response createPlatformSchool(byte[] body) {
        platformAdmin.require(PlatformPermission.SCHOOL_CREATE);
        FieldErrors errors = new FieldErrors();
        JsonObjectReader in = JsonObjectReader.of(jsonBodies.readObject(body), errors);
        in.rejectReadOnly(CREATE_READ_ONLY);
        Optional<Map<String, PatchField<String>>> address = in.requiredObject("address").map(a -> {
            Map<String, PatchField<String>> fields = new HashMap<>();
            CampusResource.ADDRESS_FIELDS.forEach(f -> fields.put(f, a.patchText(f)));
            return fields;
        });
        CreateSchool.Command command = new CreateSchool.Command(in.patchText("name"), in.patchText("shortName"),
                in.patchText("board"), in.patchText("managementType"), in.patchText("affiliationNumber"),
                in.patchText("udiseCode"), in.patchLong("establishedYear"), in.patchText("mediumOfInstruction"),
                in.patchText("contactPhone"), in.patchText("contactEmail"), in.patchText("website"),
                in.patchText("timezone"), address, errors.asList());
        return Response.status(Response.Status.CREATED)
                .entity(PlatformSchoolResponse.of(createSchool.execute(command))).build();
    }

    @GET
    @Path("/{schoolId}")
    @WithoutSchoolContext
    @Produces(MediaType.APPLICATION_JSON)
    public PlatformSchoolResponse getPlatformSchool(@PathParam("schoolId") String schoolId) {
        platformAdmin.require(PlatformPermission.SCHOOL_READ);
        return PlatformSchoolResponse.of(getSchool.execute(CampusResource.parseId(schoolId)));
    }

    @PATCH
    @Path("/{schoolId}")
    @WithoutSchoolContext
    @Consumes(SchoolProfileResource.MERGE_PATCH_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public PlatformSchoolResponse updatePlatformSchool(@PathParam("schoolId") String schoolId, byte[] body) {
        platformAdmin.require(PlatformPermission.SCHOOL_UPDATE);
        FieldErrors errors = new FieldErrors();
        JsonObjectReader in = JsonObjectReader.of(jsonBodies.readObject(body), errors);
        in.rejectReadOnly(PATCH_READ_ONLY);
        UpdatePlatformSchool.Command command = new UpdatePlatformSchool.Command(CampusResource.parseId(schoolId),
                in.requiredLong("version"), in.patchText("name"), in.patchText("shortName"), in.patchText("board"),
                in.patchText("managementType"), in.patchText("affiliationNumber"), in.patchText("udiseCode"),
                in.patchLong("establishedYear"), in.patchText("mediumOfInstruction"), in.patchText("contactPhone"),
                in.patchText("contactEmail"), in.patchText("website"), in.patchText("timezone"), in.has("status"),
                in.patchText("status"), in.patchText("statusReason"), errors.asList());
        return PlatformSchoolResponse.of(updateSchool.execute(command));
    }

    @PATCH
    @Path("/{schoolId}/default-campus")
    @WithoutSchoolContext
    @Consumes(SchoolProfileResource.MERGE_PATCH_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public PlatformSchoolResponse updatePlatformSchoolDefaultCampus(@PathParam("schoolId") String schoolId,
            byte[] body) {
        platformAdmin.require(PlatformPermission.SCHOOL_UPDATE);
        FieldErrors errors = new FieldErrors();
        JsonObjectReader in = JsonObjectReader.of(jsonBodies.readObject(body), errors);
        in.rejectReadOnly(CAMPUS_READ_ONLY);
        Map<String, PatchField<String>> address = new HashMap<>();
        in.patchObject("address").ifPresent(a -> CampusResource.ADDRESS_FIELDS.forEach(f -> address.put(f,
                a.patchText(f))));
        UpdatePlatformDefaultCampus.Command command = new UpdatePlatformDefaultCampus.Command(
                CampusResource.parseId(schoolId), in.requiredLong("version"), in.patchText("name"), address,
                errors.asList());
        return PlatformSchoolResponse.of(updateDefaultCampus.execute(command));
    }
}
