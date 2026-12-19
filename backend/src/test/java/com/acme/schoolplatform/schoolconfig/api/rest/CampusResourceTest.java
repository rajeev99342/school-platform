package com.acme.schoolplatform.schoolconfig.api.rest;

import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.as;
import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.assertFieldErrors;
import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.assertProblem;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.acme.schoolplatform.testsupport.TenantRows;
import com.acme.schoolplatform.testsupport.TenantRows.TestUser;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import io.quarkus.test.junit.QuarkusTest;
import io.restassured.response.ExtractableResponse;
import io.restassured.response.Response;
import jakarta.inject.Inject;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.TreeSet;
import java.util.concurrent.Callable;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.stream.Stream;
import javax.sql.DataSource;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.Arguments;
import org.junit.jupiter.params.provider.MethodSource;
import org.junit.jupiter.params.provider.ValueSource;

/**
 * M2-01 / ADR-027: GET/POST /api/v1/campuses and PATCH /api/v1/campuses/{id} end to end, with
 * committed fixtures and database-generated ids. Synthetic data only.
 */
@QuarkusTest
class CampusResourceTest {

    static final String PATH = "/api/v1/campuses";
    private static final String JSON_UTF8 = "application/json; charset=UTF-8";
    private static final ObjectMapper JSON = new ObjectMapper();

    @Inject
    DataSource dataSource;

    private TenantRows db;

    @BeforeEach
    void setUp() {
        db = new TenantRows(dataSource);
    }

    @AfterEach
    void tearDown() throws SQLException {
        db.cleanUp();
    }

    private record Member(TestUser user, String schoolId) {
    }

    private Member member(String role) throws SQLException {
        return memberOf(db.school("ACTIVE"), role);
    }

    private Member memberOf(String school, String role) throws SQLException {
        TestUser user = db.user("ACTIVE");
        db.membership(school, user.id(), "ACTIVE", role);
        return new Member(user, school);
    }

    private static ExtractableResponse<Response> list(Member m, String query) {
        return as(m.user(), m.schoolId()).when().get(PATH + (query == null ? "" : "?" + query)).then().extract();
    }

    private static ExtractableResponse<Response> create(Member m, String body) {
        return as(m.user(), m.schoolId()).contentType(JSON_UTF8).body(body).when().post(PATH).then().extract();
    }

    private static ExtractableResponse<Response> create(Member m, String code, boolean isDefault) {
        return create(m, "{\"code\":\"" + code + "\",\"name\":\"Campus " + code + "\",\"address\":{},\"isDefault\":"
                + isDefault + "}");
    }

    private static ExtractableResponse<Response> patch(Member m, Object id, String body) {
        return as(m.user(), m.schoolId()).contentType(SchoolProfileResourceTest.MERGE_PATCH).body(body)
                .when().patch(PATH + "/" + id).then().extract();
    }

    private String campusRow(String id) throws SQLException {
        return db.value("SELECT CONCAT_WS('|', code, name, is_default, status, version) FROM campuses WHERE id = ?",
                id);
    }

    private long campusVersion(String id) throws SQLException {
        return Long.parseLong(db.value("SELECT version FROM campuses WHERE id = ?", id));
    }

    private long campuses(String school) throws SQLException {
        return db.count("SELECT COUNT(*) FROM campuses WHERE school_id = ?", school);
    }

    private long auditRows(String school) throws SQLException {
        return db.count("SELECT COUNT(*) FROM audit_events WHERE school_id = ?", school);
    }

    private List<String> auditActions(String school) throws SQLException {
        List<String> actions = new ArrayList<>();
        long n = auditRows(school);
        for (long i = 0; i < n; i++) {
            actions.add(db.value("SELECT action_code FROM audit_events WHERE school_id = ? ORDER BY id LIMIT 1 OFFSET "
                    + i, school));
        }
        return actions;
    }

    private JsonNode lastAudit(String school, String column) throws Exception {
        String raw = db.value("SELECT " + column + " FROM audit_events WHERE school_id = ? ORDER BY id DESC LIMIT 1",
                school);
        return raw == null ? null : JSON.readTree(raw);
    }

    private static String id(ExtractableResponse<Response> response) {
        assertTrue(response.statusCode() == 200 || response.statusCode() == 201, response.asString());
        return response.jsonPath().getString("id");
    }

    // --- AC1: every school role lists; ADR-019 denials ---------------------------------------------------

    @ParameterizedTest
    @ValueSource(strings = {"SCHOOL_ADMIN", "PRINCIPAL", "TEACHER", "NON_TEACHING_STAFF", "STUDENT", "PARENT"})
    void everySchoolRoleListsCampuses(String role) throws SQLException {
        Member m = member(role);
        db.campus(m.schoolId(), "MAIN", true, "ACTIVE");
        ExtractableResponse<Response> response = list(m, null);
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals(List.of("MAIN"), response.jsonPath().getList("items.code"));
    }

    @Test
    void platformAdminAndOtherSchoolsAreDenied() throws SQLException {
        Member a = member("SCHOOL_ADMIN");
        String campus = db.campus(a.schoolId(), "MAIN", true, "ACTIVE");
        Member admin = memberOf(a.schoolId(), "SCHOOL_ADMIN");
        db.platformAdmin(admin.user().id());
        assertProblem(list(admin, null), 403, "SCHOOL_ACCESS_DENIED");
        assertProblem(create(admin, "NEW", false), 403, "SCHOOL_ACCESS_DENIED");

        Member b = member("SCHOOL_ADMIN");
        Member crossing = new Member(b.user(), a.schoolId());
        assertProblem(list(crossing, null), 403, "SCHOOL_ACCESS_DENIED");
        assertProblem(create(crossing, "NEW", false), 403, "SCHOOL_ACCESS_DENIED");
        assertProblem(patch(crossing, campus, "{\"version\":0,\"name\":\"Hijacked\"}"), 403, "SCHOOL_ACCESS_DENIED");
        assertEquals(1, campuses(a.schoolId()));
        assertEquals("MAIN|Campus MAIN|1|ACTIVE|0", campusRow(campus));
    }

    @Test
    void missingOrMalformedSchoolHeaderIsRejected() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        assertProblem(as(m.user(), null).when().get(PATH).then().extract(), 400, "SCHOOL_CONTEXT_REQUIRED");
        assertProblem(as(m.user(), "x1").when().get(PATH).then().extract(), 403, "SCHOOL_ACCESS_DENIED");
        assertProblem(as(m.user(), null).contentType(JSON_UTF8).body("{}").when().post(PATH).then().extract(), 400,
                "SCHOOL_CONTEXT_REQUIRED");
        assertProblem(as(m.user(), "-1").contentType(SchoolProfileResourceTest.MERGE_PATCH).body("{}")
                .when().patch(PATH + "/1").then().extract(), 403, "SCHOOL_ACCESS_DENIED");
    }

    // --- AC2: who may write ---------------------------------------------------------------------------

    @ParameterizedTest
    @ValueSource(strings = {"SCHOOL_ADMIN", "PRINCIPAL"})
    void managersCreateAndUpdateCampuses(String role) throws Exception {
        Member m = member(role);
        ExtractableResponse<Response> created = create(m, "{\"code\":\"MAIN\",\"name\":\"Main campus\","
                + "\"address\":{\"line1\":\"12 MG Road\",\"city\":\"Bengaluru\",\"district\":\"Bengaluru Urban\","
                + "\"state\":\"KA\",\"pinCode\":\"560001\",\"mapUrl\":\"https://maps.example.test/x\"}}");
        assertEquals(201, created.statusCode(), created.asString());
        JsonNode body = JSON.readTree(created.asString());
        Set<String> keys = new TreeSet<>();
        body.fieldNames().forEachRemaining(keys::add);
        assertEquals(new TreeSet<>(Set.of("id", "code", "name", "address", "isDefault", "status", "version")), keys);
        Set<String> addressKeys = new TreeSet<>();
        body.get("address").fieldNames().forEachRemaining(addressKeys::add);
        assertEquals(new TreeSet<>(Set.of("line1", "line2", "city", "district", "state", "pinCode", "mapUrl")),
                addressKeys);
        assertEquals("MAIN", body.get("code").asText());
        assertEquals("KA", body.get("address").get("state").asText());
        assertTrue(body.get("address").get("line2").isNull());
        assertTrue(body.get("isDefault").asBoolean());
        assertEquals("ACTIVE", body.get("status").asText());
        assertEquals(0, body.get("version").asLong());

        String id = body.get("id").asText();
        ExtractableResponse<Response> updated = patch(m, id, "{\"version\":0,\"name\":\"Main Campus North\","
                + "\"address\":{\"line2\":\"Block B\",\"pinCode\":\"560002\"}}");
        assertEquals(200, updated.statusCode(), updated.asString());
        assertEquals("Main Campus North", updated.jsonPath().getString("name"));
        assertEquals("Block B", updated.jsonPath().getString("address.line2"));
        assertEquals("560002", updated.jsonPath().getString("address.pinCode"));
        assertEquals("12 MG Road", updated.jsonPath().getString("address.line1"));
        assertEquals(1, updated.jsonPath().getLong("version"));
        assertEquals(1, campusVersion(id));
        assertEquals(List.of("CAMPUS_CREATED", "CAMPUS_UPDATED"), auditActions(m.schoolId()));
    }

    @ParameterizedTest
    @ValueSource(strings = {"TEACHER", "NON_TEACHING_STAFF", "STUDENT", "PARENT"})
    void otherRolesCannotCreateOrUpdate(String role) throws SQLException {
        Member m = member(role);
        String campus = db.campus(m.schoolId(), "MAIN", true, "ACTIVE");
        String other = db.campus(m.schoolId(), "NORTH", false, "ACTIVE");
        assertProblem(create(m, "SOUTH", false), 403, "PERMISSION_DENIED");
        assertProblem(create(m, "{\"code\":\"bad code\"}"), 403, "PERMISSION_DENIED");
        assertProblem(patch(m, campus, "{\"version\":0,\"name\":\"Renamed\"}"), 403, "PERMISSION_DENIED");
        assertProblem(patch(m, other, "{\"version\":0,\"isDefault\":true}"), 403, "PERMISSION_DENIED");
        assertProblem(patch(m, other, "{\"version\":0,\"status\":\"INACTIVE\"}"), 403, "PERMISSION_DENIED");
        assertProblem(patch(m, "999999999", "{\"version\":0}"), 403, "PERMISSION_DENIED");
        assertEquals(2, campuses(m.schoolId()));
        assertEquals("MAIN|Campus MAIN|1|ACTIVE|0", campusRow(campus));
        assertEquals("NORTH|Campus NORTH|0|ACTIVE|0", campusRow(other));
        assertEquals(0, auditRows(m.schoolId()));
    }

    // --- AC5: validation ------------------------------------------------------------------------------

    static Stream<Arguments> invalidCreates() {
        String addr = ",\"address\":{}";
        return Stream.of(
                Arguments.of("{\"code\":\"main\",\"name\":\"N\"" + addr + "}", "code"),
                Arguments.of("{\"code\":\"-AB\",\"name\":\"N\"" + addr + "}", "code"),
                Arguments.of("{\"code\":\"A\",\"name\":\"N\"" + addr + "}", "code"),
                Arguments.of("{\"code\":\"A_B\",\"name\":\"N\"" + addr + "}", "code"),
                Arguments.of("{\"code\":\"MAIN \",\"name\":\"N\"" + addr + "}", "code"),
                Arguments.of("{\"code\":\"" + "A".repeat(21) + "\",\"name\":\"N\"" + addr + "}", "code"),
                Arguments.of("{\"code\":\"\",\"name\":\"N\"" + addr + "}", "code"),
                Arguments.of("{\"code\":7,\"name\":\"N\"" + addr + "}", "code"),
                Arguments.of("{\"name\":\"N\"" + addr + "}", "code"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"\"" + addr + "}", "name"),
                Arguments.of("{\"code\":\"AB\",\"name\":\" N\"" + addr + "}", "name"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"N\\u0000\"" + addr + "}", "name"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"" + "N".repeat(161) + "\"" + addr + "}", "name"),
                Arguments.of("{\"code\":\"AB\"" + addr + "}", "name"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"N\"}", "address"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"N\",\"address\":\"12 Road\"}", "address"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"N\",\"address\":{\"pinCode\":\"012345\"}}", "address.pinCode"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"N\",\"address\":{\"pinCode\":\"56000\"}}", "address.pinCode"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"N\",\"address\":{\"pinCode\":560001}}", "address.pinCode"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"N\",\"address\":{\"state\":\"ka\"}}", "address.state"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"N\",\"address\":{\"state\":\"KAR\"}}", "address.state"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"N\",\"address\":{\"state\":\"CT\"}}", "address.state"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"N\",\"address\":{\"state\":\"OR\"}}", "address.state"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"N\",\"address\":{\"state\":\"TG\"}}", "address.state"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"N\",\"address\":{\"state\":\"UT\"}}", "address.state"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"N\",\"address\":{\"state\":\"DD\"}}", "address.state"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"N\",\"address\":{\"state\":\"DN\"}}", "address.state"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"N\",\"address\":{\"state\":\"XX\"}}", "address.state"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"N\",\"address\":{\"mapUrl\":\"http://maps.example.test\"}}",
                        "address.mapUrl"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"N\",\"address\":{\"mapUrl\":\"https://\"}}", "address.mapUrl"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"N\",\"address\":{\"line1\":\"\"}}", "address.line1"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"N\",\"address\":{\"line1\":\"   \"}}", "address.line1"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"N\",\"address\":{\"city\":\"" + "C".repeat(101) + "\"}}",
                        "address.city"),
                Arguments.of("{\"code\":\"AB\",\"name\":\"N\",\"address\":{},\"isDefault\":\"yes\"}", "isDefault"));
    }

    @ParameterizedTest
    @MethodSource("invalidCreates")
    void invalidCreateIsRejectedWithTheFieldPath(String body, String field) throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        assertFieldErrors(create(m, body), "VALIDATION_FAILED", field);
        assertEquals(0, campuses(m.schoolId()));
        assertEquals(0, auditRows(m.schoolId()));
    }

    @Test
    void createIgnoresUnknownFieldsAndSchoolId() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        Member other = member("SCHOOL_ADMIN");
        ExtractableResponse<Response> response = create(m, "{\"code\":\"MAIN\",\"name\":\"Main\",\"address\":"
                + "{\"line1\":null,\"floor\":3},\"schoolId\":" + other.schoolId()
                + ",\"status\":\"INACTIVE\",\"version\":9,\"extra\":true}");
        assertEquals(201, response.statusCode(), response.asString());
        assertEquals("ACTIVE", response.jsonPath().getString("status"));
        assertEquals(0, response.jsonPath().getLong("version"));
        assertEquals(1, campuses(m.schoolId()));
        assertEquals(0, campuses(other.schoolId()));
    }

    @ParameterizedTest
    @ValueSource(strings = {"{\"code\":", "[]", "", "{\"code\":\"AB\"} x"})
    void malformedCreateBodyIsInvalidRequest(String body) throws SQLException {
        assertProblem(create(member("SCHOOL_ADMIN"), body), 400, "INVALID_REQUEST");
    }

    static Stream<Arguments> invalidPatches() {
        return Stream.of(
                Arguments.of("{\"version\":0,\"code\":\"OTHER\"}", "code"),
                Arguments.of("{\"version\":0,\"code\":\"MAIN\"}", "code"),
                Arguments.of("{\"version\":0,\"id\":1}", "id"),
                Arguments.of("{\"version\":0,\"schoolId\":1}", "schoolId"),
                Arguments.of("{\"version\":0,\"name\":\"\"}", "name"),
                Arguments.of("{\"version\":0,\"name\":null}", "name"),
                Arguments.of("{\"version\":0,\"name\":\"Trailing \"}", "name"),
                Arguments.of("{\"version\":0,\"status\":\"DELETED\"}", "status"),
                Arguments.of("{\"version\":0,\"status\":\"active\"}", "status"),
                Arguments.of("{\"version\":0,\"status\":\"\"}", "status"),
                Arguments.of("{\"version\":0,\"isDefault\":null}", "isDefault"),
                Arguments.of("{\"version\":0,\"isDefault\":\"true\"}", "isDefault"),
                Arguments.of("{\"version\":0,\"address\":null}", "address"),
                Arguments.of("{\"version\":0,\"address\":[]}", "address"),
                Arguments.of("{\"version\":0,\"address\":{\"pinCode\":\"0\"}}", "address.pinCode"),
                Arguments.of("{\"version\":0,\"address\":{\"city\":null}}", "address.city"),
                Arguments.of("{\"version\":0,\"address\":{\"mapUrl\":\"ftp://m.test\"}}", "address.mapUrl"),
                Arguments.of("{\"version\":0,\"address\":{\"state\":\"TG\"}}", "address.state"),
                Arguments.of("{\"version\":0,\"address\":{\"state\":\"ts\"}}", "address.state"),
                Arguments.of("{\"name\":\"No Version\"}", "version"));
    }

    @ParameterizedTest
    @MethodSource("invalidPatches")
    void invalidPatchIsRejectedWithTheFieldPath(String body, String field) throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String campus = db.campus(m.schoolId(), "MAIN", true, "ACTIVE");
        assertFieldErrors(patch(m, campus, body), "VALIDATION_FAILED", field);
        assertEquals("MAIN|Campus MAIN|1|ACTIVE|0", campusRow(campus));
        assertEquals(0, auditRows(m.schoolId()));
    }

    @ParameterizedTest
    @ValueSource(strings = {"application/json", "text/plain", "application/xml", "application/merge-patch+xml"})
    void otherContentTypesAreUnsupportedMediaType(String contentType) throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String campus = db.campus(m.schoolId(), "MAIN", true, "ACTIVE");
        ExtractableResponse<Response> response = as(m.user(), m.schoolId()).contentType(contentType)
                .body("{\"version\":0,\"name\":\"Renamed\"}").when().patch(PATH + "/" + campus).then().extract();
        assertProblem(response, 415, "UNSUPPORTED_MEDIA_TYPE");
        assertEquals("MAIN|Campus MAIN|1|ACTIVE|0", campusRow(campus));
        assertEquals(0, auditRows(m.schoolId()));
    }

    @Test
    void emptyStringClearsAnAddressField() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String id = id(create(m, "{\"code\":\"MAIN\",\"name\":\"Main\",\"address\":{\"city\":\"Pune\","
                + "\"pinCode\":\"411001\"}}"));
        ExtractableResponse<Response> response = patch(m, id, "{\"version\":0,\"address\":{\"city\":\"\"}}");
        assertEquals(200, response.statusCode(), response.asString());
        assertNull(response.jsonPath().get("address.city"));
        assertEquals("411001", response.jsonPath().getString("address.pinCode"));
        assertNull(db.value("SELECT city FROM campuses WHERE id = ?", id));
    }

    // --- AC6: optimistic locking ------------------------------------------------------------------------

    @Test
    void staleCampusVersionIsAConflictAndChangesNothing() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String id = id(create(m, "MAIN", true));
        assertEquals(200, patch(m, id, "{\"version\":0,\"name\":\"First\"}").statusCode());
        assertProblem(patch(m, id, "{\"version\":0,\"name\":\"Second\"}"), 409, "VERSION_CONFLICT");
        assertEquals("MAIN|First|1|ACTIVE|1", campusRow(id));
        assertEquals(2, auditRows(m.schoolId()));
    }

    // --- AC7: duplicate codes ------------------------------------------------------------------------

    @Test
    void duplicateCodeInTheSameSchoolIsAConflictWithAFieldError() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        id(create(m, "MAIN", true));
        ExtractableResponse<Response> response = create(m, "MAIN", false);
        assertProblem(response, 409, "DUPLICATE_CODE");
        assertEquals(List.of("code"), response.jsonPath().getList("fieldErrors.field"));
        assertEquals(1, campuses(m.schoolId()));
        assertEquals(1, auditRows(m.schoolId()));
    }

    @Test
    void codeOfAnInactiveCampusStaysReserved() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        db.campus(m.schoolId(), "MAIN", true, "ACTIVE");
        db.campus(m.schoolId(), "OLD", false, "INACTIVE");
        assertProblem(create(m, "OLD", false), 409, "DUPLICATE_CODE");
    }

    @Test
    void sameCodeInAnotherSchoolIsAllowed() throws SQLException {
        Member a = member("SCHOOL_ADMIN");
        Member b = member("SCHOOL_ADMIN");
        assertEquals(201, create(a, "MAIN", true).statusCode());
        assertEquals(201, create(b, "MAIN", true).statusCode());
    }

    @Test
    void concurrentCreatesOfOneCodeEndInOneCampusAndConflicts() throws Exception {
        Member m = member("SCHOOL_ADMIN");
        int n = 6;
        ExecutorService pool = Executors.newFixedThreadPool(n);
        CountDownLatch start = new CountDownLatch(1);
        List<Future<ExtractableResponse<Response>>> results = new ArrayList<>();
        try {
            for (int i = 0; i < n; i++) {
                Callable<ExtractableResponse<Response>> call = () -> {
                    start.await();
                    return create(m, "RACE", false);
                };
                results.add(pool.submit(call));
            }
            start.countDown();
            int created = 0;
            for (Future<ExtractableResponse<Response>> f : results) {
                ExtractableResponse<Response> r = f.get();
                if (r.statusCode() == 201) {
                    created++;
                } else {
                    assertProblem(r, 409, "DUPLICATE_CODE");
                    assertEquals(List.of("code"), r.jsonPath().getList("fieldErrors.field"));
                }
            }
            assertEquals(1, created);
        } finally {
            pool.shutdownNow();
        }
        assertEquals(1, campuses(m.schoolId()));
        assertEquals(1, db.count("SELECT COUNT(*) FROM campuses WHERE school_id = ? AND is_default", m.schoolId()));
        assertEquals(1, auditRows(m.schoolId()));
    }

    // --- AC8: object-level tenant isolation -------------------------------------------------------------

    @Test
    void anotherSchoolsCampusIsNotFoundLikeAMissingId() throws SQLException {
        Member a = member("SCHOOL_ADMIN");
        Member b = member("SCHOOL_ADMIN");
        db.campus(a.schoolId(), "MAIN", true, "ACTIVE");
        String foreign = db.campus(b.schoolId(), "MAIN", true, "ACTIVE");
        ExtractableResponse<Response> crossing = patch(a, foreign, "{\"version\":0,\"name\":\"Stolen\"}");
        assertProblem(crossing, 404, "NOT_FOUND");
        ExtractableResponse<Response> missing = patch(a, "9007199254740990", "{\"version\":0,\"name\":\"Stolen\"}");
        assertProblem(missing, 404, "NOT_FOUND");
        assertEquals(missing.asString(), crossing.asString());
        for (String malformed : List.of("abc", "0", "01", "9007199254740992")) {
            ExtractableResponse<Response> response = patch(a, malformed, "{\"version\":0}");
            assertProblem(response, 404, "NOT_FOUND");
            assertEquals(missing.asString(), response.asString());
        }
        assertEquals("MAIN|Campus MAIN|1|ACTIVE|0", campusRow(foreign));
        assertEquals(0, auditRows(a.schoolId()));
        assertEquals(0, auditRows(b.schoolId()));
        // The list never shows another school's campus.
        assertEquals(1, list(a, null).jsonPath().getList("items").size());
    }

    // --- AC9: default campus rules -----------------------------------------------------------------------

    @Test
    void firstCampusBecomesTheDefaultWhateverIsDefaultSays() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        ExtractableResponse<Response> first = create(m, "MAIN", false);
        assertTrue(first.jsonPath().getBoolean("isDefault"));
        ExtractableResponse<Response> second = create(m, "NORTH", false);
        assertFalse(second.jsonPath().getBoolean("isDefault"));
    }

    @Test
    void creatingWithIsDefaultMovesTheDefault() throws Exception {
        Member m = member("SCHOOL_ADMIN");
        String main = id(create(m, "MAIN", false));
        ExtractableResponse<Response> north = create(m, "NORTH", true);
        assertTrue(north.jsonPath().getBoolean("isDefault"));
        assertEquals("MAIN|Campus MAIN|0|ACTIVE|1", campusRow(main));
        assertEquals(List.of("CAMPUS_CREATED", "CAMPUS_CREATED"), auditActions(m.schoolId()));
        assertEquals(Long.parseLong(main), lastAudit(m.schoolId(), "after_json").get("previousDefaultCampusId")
                .asLong());
    }

    @Test
    void settingAnotherActiveCampusAsDefaultClearsTheOldDefault() throws Exception {
        Member m = member("PRINCIPAL");
        String main = id(create(m, "MAIN", true));
        String north = id(create(m, "NORTH", false));
        ExtractableResponse<Response> response = patch(m, north, "{\"version\":0,\"isDefault\":true}");
        assertEquals(200, response.statusCode(), response.asString());
        assertTrue(response.jsonPath().getBoolean("isDefault"));
        assertEquals(1, response.jsonPath().getLong("version"));
        assertEquals("MAIN|Campus MAIN|0|ACTIVE|1", campusRow(main));
        assertEquals(1, db.count("SELECT COUNT(*) FROM campuses WHERE school_id = ? AND is_default", m.schoolId()));
        assertEquals(List.of("CAMPUS_CREATED", "CAMPUS_CREATED", "CAMPUS_DEFAULT_CHANGED"),
                auditActions(m.schoolId()));
        JsonNode after = lastAudit(m.schoolId(), "after_json");
        assertTrue(after.get("isDefault").asBoolean());
        assertEquals(Long.parseLong(main), after.get("previousDefaultCampusId").asLong());
        assertFalse(lastAudit(m.schoolId(), "before_json").get("isDefault").asBoolean());
        assertEquals(List.of("NORTH", "MAIN"), list(m, null).jsonPath().getList("items.code"));
        // The old default's stale version now conflicts.
        assertProblem(patch(m, main, "{\"version\":0,\"name\":\"Old\"}"), 409, "VERSION_CONFLICT");
    }

    @Test
    void isDefaultFalseOnTheDefaultIsAStateConflict() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String main = id(create(m, "MAIN", true));
        id(create(m, "NORTH", false));
        assertProblem(patch(m, main, "{\"version\":0,\"isDefault\":false}"), 409, "CAMPUS_STATE_CONFLICT");
        assertEquals("MAIN|Campus MAIN|1|ACTIVE|0", campusRow(main));
    }

    @Test
    void theDefaultCampusCannotBeDeactivated() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String main = id(create(m, "MAIN", true));
        id(create(m, "NORTH", false));
        assertProblem(patch(m, main, "{\"version\":0,\"status\":\"INACTIVE\"}"), 409, "CAMPUS_STATE_CONFLICT");
        assertEquals("MAIN|Campus MAIN|1|ACTIVE|0", campusRow(main));
        assertEquals(2, auditRows(m.schoolId()));
    }

    @Test
    void theLastActiveCampusCannotBeDeactivated() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        // A legacy shape the application never creates: one ACTIVE campus that is not the default.
        String only = db.campus(m.schoolId(), "ONLY", false, "ACTIVE");
        db.campus(m.schoolId(), "OLD", false, "INACTIVE");
        assertProblem(patch(m, only, "{\"version\":0,\"status\":\"INACTIVE\"}"), 409, "CAMPUS_STATE_CONFLICT");
        assertEquals("ACTIVE", db.value("SELECT status FROM campuses WHERE id = ?", only));
    }

    @Test
    void anInactiveCampusCannotBecomeTheDefault() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String main = db.campus(m.schoolId(), "MAIN", true, "ACTIVE");
        String old = db.campus(m.schoolId(), "OLD", false, "INACTIVE");
        assertProblem(patch(m, old, "{\"version\":0,\"isDefault\":true}"), 409, "CAMPUS_STATE_CONFLICT");
        assertEquals("MAIN|Campus MAIN|1|ACTIVE|0", campusRow(main));
        assertEquals("OLD|Campus OLD|0|INACTIVE|0", campusRow(old));
    }

    @Test
    void aNonDefaultCampusIsDeactivatedAndReactivatedNeverDeleted() throws Exception {
        Member m = member("SCHOOL_ADMIN");
        id(create(m, "MAIN", true));
        String north = id(create(m, "NORTH", false));
        ExtractableResponse<Response> off = patch(m, north, "{\"version\":0,\"status\":\"INACTIVE\"}");
        assertEquals(200, off.statusCode(), off.asString());
        assertEquals("INACTIVE", off.jsonPath().getString("status"));
        assertEquals("CAMPUS_STATUS_CHANGED", auditActions(m.schoolId()).get(2));
        assertEquals("INACTIVE", lastAudit(m.schoolId(), "after_json").get("status").asText());
        assertEquals("ACTIVE", lastAudit(m.schoolId(), "before_json").get("status").asText());
        ExtractableResponse<Response> on = patch(m, north, "{\"version\":1,\"status\":\"ACTIVE\"}");
        assertEquals(200, on.statusCode(), on.asString());
        assertEquals(2, on.jsonPath().getLong("version"));
        // No delete operation exists: the row stays.
        ExtractableResponse<Response> delete = as(m.user(), m.schoolId()).when().delete(PATH + "/" + north).then()
                .extract();
        assertEquals(405, delete.statusCode());
        assertEquals(2, campuses(m.schoolId()));
    }

    @Test
    void reactivatingAndMakingDefaultInOnePatchIsAllowed() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String main = db.campus(m.schoolId(), "MAIN", true, "ACTIVE");
        String old = db.campus(m.schoolId(), "OLD", false, "INACTIVE");
        ExtractableResponse<Response> response = patch(m, old, "{\"version\":0,\"status\":\"ACTIVE\","
                + "\"isDefault\":true}");
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals("MAIN|Campus MAIN|0|ACTIVE|1", campusRow(main));
        assertEquals(List.of("CAMPUS_STATUS_CHANGED"), auditActions(m.schoolId()));
    }

    @Test
    void patchThatChangesNothingWritesNoAudit() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String main = db.campus(m.schoolId(), "MAIN", true, "ACTIVE");
        ExtractableResponse<Response> response = patch(m, main, "{\"version\":0,\"isDefault\":true,"
                + "\"status\":\"ACTIVE\",\"name\":\"Campus MAIN\"}");
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals(0, response.jsonPath().getLong("version"));
        assertEquals(0, auditRows(m.schoolId()));
    }

    @Test
    void aSchoolWithoutCampusesListsAnEmptyPage() throws SQLException {
        ExtractableResponse<Response> response = list(member("TEACHER"), null);
        assertEquals(200, response.statusCode());
        assertEquals(List.of(), response.jsonPath().getList("items"));
        assertEquals(0, response.jsonPath().getInt("page.page"));
        assertEquals(20, response.jsonPath().getInt("page.size"));
        assertEquals(0, response.jsonPath().getLong("page.totalElements"));
        assertEquals(0, response.jsonPath().getInt("page.totalPages"));
    }

    // --- AC10: paging, order and filter -------------------------------------------------------------

    @Test
    void listIsPagedDefaultFirstThenCodeThenId() throws SQLException {
        Member m = member("STUDENT");
        db.campus(m.schoolId(), "C-3", false, "ACTIVE");
        db.campus(m.schoolId(), "A-1", false, "INACTIVE");
        db.campus(m.schoolId(), "Z-9", true, "ACTIVE");
        db.campus(m.schoolId(), "B-2", false, "ACTIVE");
        db.campus(m.schoolId(), "D-4", false, "INACTIVE");
        assertEquals(List.of("Z-9", "A-1", "B-2", "C-3", "D-4"),
                list(m, "size=100").jsonPath().getList("items.code"));

        ExtractableResponse<Response> page1 = list(m, "page=1&size=2");
        assertEquals(List.of("B-2", "C-3"), page1.jsonPath().getList("items.code"));
        assertEquals(1, page1.jsonPath().getInt("page.page"));
        assertEquals(2, page1.jsonPath().getInt("page.size"));
        assertEquals(5, page1.jsonPath().getLong("page.totalElements"));
        assertEquals(3, page1.jsonPath().getInt("page.totalPages"));
        assertEquals(List.of(), list(m, "page=3&size=2").jsonPath().getList("items"));

        assertEquals(List.of("A-1", "D-4"), list(m, "status=INACTIVE").jsonPath().getList("items.code"));
        ExtractableResponse<Response> active = list(m, "status=ACTIVE");
        assertEquals(List.of("Z-9", "B-2", "C-3"), active.jsonPath().getList("items.code"));
        assertEquals(3, active.jsonPath().getLong("page.totalElements"));
    }

    @ParameterizedTest
    @ValueSource(strings = {"size=101:size", "size=0:size", "size=x:size", "page=-1:page", "page=1.5:page",
            "status=active:status", "status=DELETED:status"})
    void invalidListParametersAreFieldErrors(String spec) throws SQLException {
        String[] parts = spec.split(":");
        assertFieldErrors(list(member("TEACHER"), parts[0]), "VALIDATION_FAILED", parts[1]);
    }

    // --- AC11: audit -----------------------------------------------------------------------------------

    @Test
    void createWritesOneAllowlistedAuditRow() throws Exception {
        Member m = member("SCHOOL_ADMIN");
        String id = id(create(m, "{\"code\":\"MAIN\",\"name\":\"Main\",\"address\":{\"city\":\"Pune\"}}"));
        assertEquals(1, auditRows(m.schoolId()));
        assertEquals("CAMPUS_CREATED|SUCCESS|CAMPUS|" + id + "|" + m.user().id(),
                db.value("SELECT CONCAT_WS('|', action_code, outcome, entity_type, entity_id, actor_user_id)"
                        + " FROM audit_events WHERE school_id = ?", m.schoolId()));
        assertNull(lastAudit(m.schoolId(), "before_json"));
        JsonNode after = lastAudit(m.schoolId(), "after_json");
        assertEquals("MAIN", after.get("code").asText());
        assertEquals("Pune", after.get("address.city").asText());
        assertTrue(after.get("isDefault").asBoolean());
    }

    @Test
    void renameWritesOnlyTheChangedFields() throws Exception {
        Member m = member("SCHOOL_ADMIN");
        String id = id(create(m, "MAIN", true));
        assertEquals(200, patch(m, id, "{\"version\":0,\"name\":\"Renamed\"}").statusCode());
        JsonNode before = lastAudit(m.schoolId(), "before_json");
        JsonNode after = lastAudit(m.schoolId(), "after_json");
        assertEquals("{\"name\":\"Campus MAIN\"}", before.toString());
        assertEquals("{\"name\":\"Renamed\"}", after.toString());
    }
}
