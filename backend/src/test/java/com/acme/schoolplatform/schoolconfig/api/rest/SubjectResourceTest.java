package com.acme.schoolplatform.schoolconfig.api.rest;

import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.as;
import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.assertFieldErrors;
import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.assertProblem;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.fasterxml.jackson.databind.JsonNode;
import io.quarkus.test.junit.QuarkusTest;
import io.restassured.response.ExtractableResponse;
import io.restassured.response.Response;
import java.sql.SQLException;
import java.util.List;
import java.util.Set;
import java.util.TreeSet;
import java.util.stream.Stream;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.Arguments;
import org.junit.jupiter.params.provider.MethodSource;
import org.junit.jupiter.params.provider.ValueSource;

/** M2-02 / ADR-030: subject operations end to end. Synthetic data only. */
@QuarkusTest
class SubjectResourceTest extends AcademicStructureTestBase {

    static final String PATH = "/api/v1/subjects";

    private static String create(String code) {
        return "{\"code\":\"" + code + "\",\"name\":\"Subject " + code + "\"}";
    }

    private String row(String id) throws SQLException {
        return db.value("SELECT CONCAT_WS('|', code, name, IFNULL(description, '~'), status, version) FROM subjects"
                + " WHERE id = ?", id);
    }

    @ParameterizedTest
    @ValueSource(strings = {"SCHOOL_ADMIN", "PRINCIPAL", "TEACHER"})
    void readRolesList(String role) throws SQLException {
        Member m = member(role);
        db.subject(m.schoolId(), "ENG", "ACTIVE");
        assertEquals(List.of("ENG"), get(m, PATH).jsonPath().getList("code"));
    }

    @ParameterizedTest
    @ValueSource(strings = {"NON_TEACHING_STAFF", "STUDENT", "PARENT"})
    void otherRolesCannotRead(String role) throws SQLException {
        assertProblem(get(member(role), PATH), 403, "PERMISSION_DENIED");
    }

    @ParameterizedTest
    @ValueSource(strings = {"TEACHER", "NON_TEACHING_STAFF", "STUDENT", "PARENT"})
    void onlySchoolAdminAndPrincipalWrite(String role) throws SQLException {
        Member m = member(role);
        String s = db.subject(m.schoolId(), "ENG", "ACTIVE");
        assertProblem(post(m, PATH, create("HIN")), 403, "PERMISSION_DENIED");
        assertProblem(patch(m, PATH + "/" + s, "{\"version\":0,\"name\":\"X\"}"), 403, "PERMISSION_DENIED");
        assertProblem(patch(m, PATH + "/999999999", "{\"version\":0}"), 403, "PERMISSION_DENIED");
        assertEquals("ENG|Subject ENG|~|ACTIVE|0", row(s));
        assertEquals(1, db.count("SELECT COUNT(*) FROM subjects WHERE school_id = ?", m.schoolId()));
        assertEquals(0, auditRows(m.schoolId()));
    }

    @Test
    void foreignSchoolContextIsRejected() throws SQLException {
        Member a = member("SCHOOL_ADMIN");
        Member b = member("SCHOOL_ADMIN");
        String s = db.subject(a.schoolId(), "ENG", "ACTIVE");
        Member crossing = new Member(b.user(), a.schoolId());
        assertProblem(get(crossing, PATH), 403, "SCHOOL_ACCESS_DENIED");
        assertProblem(post(crossing, PATH, create("HIN")), 403, "SCHOOL_ACCESS_DENIED");
        assertProblem(patch(crossing, PATH + "/" + s, "{\"version\":0}"), 403, "SCHOOL_ACCESS_DENIED");
        assertProblem(as(a.user(), null).when().get(PATH).then().extract(), 400, "SCHOOL_CONTEXT_REQUIRED");
    }

    @Test
    void createsAnActiveSubjectWithDerivedIsActiveIgnoringABodySchoolId() throws Exception {
        Member m = member("SCHOOL_ADMIN");
        Member other = member("SCHOOL_ADMIN");
        ExtractableResponse<Response> created = post(m, PATH, "{\"code\":\"EVS\",\"name\":\"Environmental Studies\","
                + "\"description\":\"Plants and animals\",\"schoolId\":" + other.schoolId()
                + ",\"isActive\":false,\"status\":\"INACTIVE\"}");
        assertEquals(201, created.statusCode(), created.asString());
        JsonNode body = JSON.readTree(created.asString());
        Set<String> keys = new TreeSet<>();
        body.fieldNames().forEachRemaining(keys::add);
        assertEquals(new TreeSet<>(Set.of("id", "code", "name", "description", "status", "isActive", "version")), keys);
        assertEquals("ACTIVE", body.get("status").asText());
        assertTrue(body.get("isActive").asBoolean());
        assertEquals(0, db.count("SELECT COUNT(*) FROM subjects WHERE school_id = ?", other.schoolId()));

        ExtractableResponse<Response> noDescription = post(m, PATH, create("MATH"));
        assertEquals(201, noDescription.statusCode());
        assertTrue(JSON.readTree(noDescription.asString()).get("description").isNull());
        assertEquals(List.of("SUBJECT_CREATED", "SUBJECT_CREATED"), auditActions(m.schoolId()));
        assertEquals(JSON.readTree("{\"code\":\"MATH\",\"name\":\"Subject MATH\",\"status\":\"ACTIVE\"}"),
                lastAudit(m.schoolId(), "after_json"));
        assertNull(lastAudit(m.schoolId(), "before_json"));
    }

    static Stream<Arguments> invalidCreates() {
        return Stream.of(
                Arguments.of("{\"name\":\"N\"}", "code"),
                Arguments.of("{\"code\":\"eng\",\"name\":\"N\"}", "code"),
                Arguments.of("{\"code\":\"-E\",\"name\":\"N\"}", "code"),
                Arguments.of("{\"code\":\"" + "E".repeat(21) + "\",\"name\":\"N\"}", "code"),
                Arguments.of("{\"code\":5,\"name\":\"N\"}", "code"),
                Arguments.of("{\"code\":\"ENG\"}", "name"),
                Arguments.of("{\"code\":\"ENG\",\"name\":\"\"}", "name"),
                Arguments.of("{\"code\":\"ENG\",\"name\":\" N\"}", "name"),
                Arguments.of("{\"code\":\"ENG\",\"name\":\"" + "N".repeat(121) + "\"}", "name"),
                Arguments.of("{\"code\":\"ENG\",\"name\":\"N\",\"description\":\"\"}", "description"),
                Arguments.of("{\"code\":\"ENG\",\"name\":\"N\",\"description\":\"" + "d".repeat(501) + "\"}",
                        "description"),
                Arguments.of("{\"code\":\"ENG\",\"name\":\"N\",\"description\":3}", "description"));
    }

    @ParameterizedTest
    @MethodSource("invalidCreates")
    void invalidCreateBodiesAreFieldErrors(String body, String field) throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        assertFieldErrors(post(m, PATH, body), "VALIDATION_FAILED", field);
        assertEquals(0, db.count("SELECT COUNT(*) FROM subjects WHERE school_id = ?", m.schoolId()));
        assertEquals(0, auditRows(m.schoolId()));
    }

    @Test
    void duplicateCodeIsReservedEvenWhenInactive() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        db.subject(m.schoolId(), "ENG", "INACTIVE");
        ExtractableResponse<Response> response = post(m, PATH, create("ENG"));
        assertProblem(response, 409, "DUPLICATE_CODE");
        assertEquals(List.of("code"), response.jsonPath().getList("fieldErrors.field"));
        assertEquals(201, post(member("SCHOOL_ADMIN"), PATH, create("ENG")).statusCode());
        assertEquals(1, db.count("SELECT COUNT(*) FROM subjects WHERE school_id = ?", m.schoolId()));
    }

    @Test
    void listIsOrderedByCodeAndFilteredByStatus() throws SQLException {
        Member m = member("TEACHER");
        db.subject(m.schoolId(), "SCI", "ACTIVE");
        db.subject(m.schoolId(), "ENG", "INACTIVE");
        db.subject(m.schoolId(), "MATH", "ACTIVE");
        assertEquals(List.of("ENG", "MATH", "SCI"), get(m, PATH).jsonPath().getList("code"));
        assertEquals(List.of("MATH", "SCI"), get(m, PATH + "?status=ACTIVE").jsonPath().getList("code"));
        ExtractableResponse<Response> inactive = get(m, PATH + "?status=INACTIVE");
        assertEquals(List.of("ENG"), inactive.jsonPath().getList("code"));
        assertFalse(inactive.jsonPath().getBoolean("[0].isActive"));
        assertFieldErrors(get(m, PATH + "?status=x"), "VALIDATION_FAILED", "status");
    }

    @Test
    void principalCreatesAndUpdatesSubjectsWithAuditedActor() throws Exception {
        Member m = member("PRINCIPAL");
        ExtractableResponse<Response> created = post(m, PATH, create("ART"));
        assertEquals(201, created.statusCode(), created.asString());
        String s = id(created);
        assertEquals("SUBJECT_CREATED|SUCCESS|SUBJECT|" + s + "|" + m.user().id(), lastAuditHeader(m.schoolId()));
        ExtractableResponse<Response> updated = patch(m, PATH + "/" + s,
                "{\"version\":0,\"name\":\"Arts\",\"status\":\"INACTIVE\"}");
        assertEquals(200, updated.statusCode(), updated.asString());
        assertEquals("ART|Arts|~|INACTIVE|1", row(s));
        assertEquals("SUBJECT_UPDATED|SUCCESS|SUBJECT|" + s + "|" + m.user().id(), lastAuditHeader(m.schoolId()));
        assertEquals(List.of("SUBJECT_CREATED", "SUBJECT_UPDATED"), auditActions(m.schoolId()));
    }

    @Test
    void updatesNameDescriptionAndStatus() throws Exception {
        Member m = member("SCHOOL_ADMIN");
        String s = id(post(m, PATH, "{\"code\":\"SCI\",\"name\":\"Science\",\"description\":\"Old\"}"));
        ExtractableResponse<Response> updated = patch(m, PATH + "/" + s,
                "{\"version\":0,\"name\":\"General Science\",\"description\":\"New\",\"status\":\"INACTIVE\"}");
        assertEquals(200, updated.statusCode(), updated.asString());
        assertFalse(updated.jsonPath().getBoolean("isActive"));
        assertEquals("SCI|General Science|New|INACTIVE|1", row(s));
        // The description is free text: the audit names it as changed but never stores its value (S2-01).
        assertEquals(JSON.readTree("{\"name\":\"Science\",\"status\":\"ACTIVE\"}"),
                lastAudit(m.schoolId(), "before_json"));
        assertEquals(JSON.readTree("{\"name\":\"General Science\",\"status\":\"INACTIVE\","
                + "\"changedNameOnlyFields\":[\"description\"]}"), lastAudit(m.schoolId(), "after_json"));
        // An empty description clears it.
        ExtractableResponse<Response> cleared = patch(m, PATH + "/" + s, "{\"version\":1,\"description\":\"\"}");
        assertEquals(200, cleared.statusCode());
        assertTrue(JSON.readTree(cleared.asString()).get("description").isNull());
        assertEquals("SCI|General Science|~|INACTIVE|2", row(s));
        assertEquals(List.of("SUBJECT_CREATED", "SUBJECT_UPDATED", "SUBJECT_UPDATED"), auditActions(m.schoolId()));
    }

    @Test
    void patchValidationReadOnlyFieldsVersionAndNoChange() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String s = db.subject(m.schoolId(), "ENG", "ACTIVE");
        String p = PATH + "/" + s;
        assertFieldErrors(patch(m, p, "{\"name\":\"X\"}"), "VALIDATION_FAILED", "version");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"name\":\"\"}"), "VALIDATION_FAILED", "name");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"name\":null}"), "VALIDATION_FAILED", "name");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"description\":null}"), "VALIDATION_FAILED", "description");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"description\":\"" + "d".repeat(501) + "\"}"),
                "VALIDATION_FAILED", "description");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"status\":\"\"}"), "VALIDATION_FAILED", "status");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"status\":\"OFF\"}"), "VALIDATION_FAILED", "status");
        for (String field : new String[] {"id", "code", "schoolId", "isActive"}) {
            assertFieldErrors(patch(m, p, "{\"version\":0,\"" + field + "\":\"x\"}"), "VALIDATION_FAILED", field);
        }
        assertProblem(patch(m, p, "{\"version\":2,\"name\":\"X\"}"), 409, "VERSION_CONFLICT");
        assertEquals("ENG|Subject ENG|~|ACTIVE|0", row(s));
        ExtractableResponse<Response> same = patch(m, p, "{\"version\":0,\"status\":\"ACTIVE\"}");
        assertEquals(200, same.statusCode());
        assertEquals(0, same.jsonPath().getLong("version"));
        assertEquals(0, auditRows(m.schoolId()));
    }

    @Test
    void foreignSubjectIdsAreIndistinguishableFromMissingOnes() throws SQLException {
        Member a = member("SCHOOL_ADMIN");
        Member b = member("SCHOOL_ADMIN");
        String foreign = db.subject(b.schoolId(), "ENG", "ACTIVE");
        assertIndistinguishableNotFound(patch(a, PATH + "/" + foreign, "{\"version\":0,\"name\":\"Hijack\"}"),
                patch(a, PATH + "/999999999", "{\"version\":0,\"name\":\"Hijack\"}"));
        assertEquals("ENG|Subject ENG|~|ACTIVE|0", row(foreign));
        assertEquals(0, auditRows(b.schoolId()));
        assertEquals(405, as(a.user(), a.schoolId()).when().delete(PATH + "/" + foreign).then().extract()
                .statusCode());
    }
}
