package com.acme.schoolplatform.schoolconfig.api.rest;

import com.acme.schoolplatform.schoolconfig.api.rest.dto.CampusPageResponse;
import com.acme.schoolplatform.schoolconfig.api.rest.dto.CampusResponse;
import com.acme.schoolplatform.schoolconfig.application.CreateCampus;
import com.acme.schoolplatform.schoolconfig.application.ListCampuses;
import com.acme.schoolplatform.schoolconfig.application.UpdateCampus;
import com.acme.schoolplatform.shared.api.JsonBodies;
import com.acme.schoolplatform.shared.api.JsonObjectReader;
import com.acme.schoolplatform.shared.api.PageParams;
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
import java.util.List;
import java.util.Map;
import java.util.Optional;

/** listCampuses, createCampus and updateCampus (ADR-027). School-scoped: X-School-Id is checked first. */
@Path("/api/v1/campuses")
public class CampusResource {

    static final List<String> ADDRESS_FIELDS = List.of("line1", "line2", "city", "district", "state", "pinCode",
            "mapUrl");
    /** Read-only in a campus patch; status is editable here. */
    static final String[] READ_ONLY = {"id", "code", "schoolId"};
    private static final String CANONICAL_ID = "[1-9][0-9]{0,15}";
    private static final long MAX_ID = 9007199254740991L;

    private final ListCampuses listCampuses;
    private final CreateCampus createCampus;
    private final UpdateCampus updateCampus;
    private final JsonBodies jsonBodies;

    public CampusResource(ListCampuses listCampuses, CreateCampus createCampus, UpdateCampus updateCampus,
            JsonBodies jsonBodies) {
        this.listCampuses = listCampuses;
        this.createCampus = createCampus;
        this.updateCampus = updateCampus;
        this.jsonBodies = jsonBodies;
    }

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    public CampusPageResponse listCampuses(@QueryParam("status") String status, @QueryParam("page") String page,
            @QueryParam("size") String size) {
        FieldErrors errors = new FieldErrors();
        PageParams paging = PageParams.parse(page, size, errors);
        return CampusPageResponse.of(listCampuses.execute(
                new ListCampuses.Query(Optional.ofNullable(status), paging.page(), paging.size(), errors.asList())));
    }

    @POST
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public Response createCampus(byte[] body) {
        FieldErrors errors = new FieldErrors();
        JsonObjectReader in = JsonObjectReader.of(jsonBodies.readObject(body), errors);
        Optional<String> code = in.requiredText("code");
        Optional<String> name = in.requiredText("name");
        Map<String, Optional<String>> address = new HashMap<>();
        in.requiredObject("address").ifPresent(a -> ADDRESS_FIELDS.forEach(f -> address.put(f, a.optionalText(f))));
        CreateCampus.Command command = new CreateCampus.Command(code, name, address, in.optionalBoolean("isDefault"),
                errors.asList());
        return Response.status(Response.Status.CREATED).entity(CampusResponse.of(createCampus.execute(command)))
                .build();
    }

    @PATCH
    @Path("/{campusId}")
    @Consumes(SchoolProfileResource.MERGE_PATCH_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public CampusResponse updateCampus(@PathParam("campusId") String campusId, byte[] body) {
        Long id = parseId(campusId);
        FieldErrors errors = new FieldErrors();
        JsonObjectReader in = JsonObjectReader.of(jsonBodies.readObject(body), errors);
        in.rejectReadOnly(READ_ONLY);
        Map<String, PatchField<String>> address = new HashMap<>();
        in.patchObject("address").ifPresent(a -> ADDRESS_FIELDS.forEach(f -> address.put(f, a.patchText(f))));
        UpdateCampus.Command command = new UpdateCampus.Command(id, in.requiredLong("version"), in.patchText("name"),
                address, in.patchBoolean("isDefault"), in.patchText("status"), errors.asList());
        return CampusResponse.of(updateCampus.execute(command));
    }

    /** Null for a malformed id: it cannot name a campus, so the use case answers 404 after the permission check. */
    private static Long parseId(String raw) {
        if (raw == null || !raw.matches(CANONICAL_ID)) {
            return null;
        }
        long id = Long.parseLong(raw);
        return id > MAX_ID ? null : id;
    }
}
