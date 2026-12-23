package com.acme.schoolplatform.schoolconfig.api.rest;

import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.as;
import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.assertFieldErrors;
import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.assertProblem;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;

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

/** M2-02 / ADR-030: grade level operations end to end. Synthetic data only. */
@QuarkusTest
class GradeLevelResourceTest extends AcademicStructureTestBase {

    static final String PATH = "/api/v1/grade-levels";

    private static String create(String code, int order) {
        return "{\"code\":\"" + code + "\",\"name\":\"Class " + code + "\",\"displayOrder\":" + order + "}";
    }

    private String row(String id) throws SQLException {
        return db.value("SELECT CONCAT_WS('|', code, name, display_order, status, version) FROM grade_levels"
                + " WHERE id = ?", id);
    }

    @ParameterizedTest
    @ValueSource(strings = {"SCHOOL_ADMIN", "PRINCIPAL", "TEACHER"})
    void readRolesList(String role) throws SQLException {
        Member m = member(role);
        db.grade(m.schoolId(), "1", 1, "ACTIVE");
        ExtractableResponse<Response> response = get(m, PATH);
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals(List.of("1"), response.jsonPath().getList("code"));
    }

    @ParameterizedTest
    @ValueSource(strings = {"NON_TEACHING_STAFF", "STUDENT", "PARENT"})
    void otherRolesCannotRead(String role) throws SQLException {
        assertProblem(get(member(role), PATH), 403, "PERMISSION_DENIED");
    }

    @ParameterizedTest
    @ValueSource(strings = {"PRINCIPAL", "TEACHER", "NON_TEACHING_STAFF", "STUDENT", "PARENT"})
    void onlyTheSchoolAdminWrites(String role) throws SQLException {
        Member m = member(role);
        String g = db.grade(m.schoolId(), "1", 1, "ACTIVE");
        assertProblem(post(m, PATH, create("2", 2)), 403, "PERMISSION_DENIED");
        assertProblem(patch(m, PATH + "/" + g, "{\"version\":0,\"name\":\"X\"}"), 403, "PERMISSION_DENIED");
        assertProblem(patch(m, PATH + "/999999999", "{\"version\":0}"), 403, "PERMISSION_DENIED");
        assertEquals("1|Grade 1|1|ACTIVE|0", row(g));
        assertEquals(1, db.count("SELECT COUNT(*) FROM grade_levels WHERE school_id = ?", m.schoolId()));
        assertEquals(0, auditRows(m.schoolId()));
    }

    @Test
    void foreignSchoolContextIsRejected() throws SQLException {
        Member a = member("SCHOOL_ADMIN");
        Member b = member("SCHOOL_ADMIN");
        String g = db.grade(a.schoolId(), "1", 1, "ACTIVE");
        Member crossing = new Member(b.user(), a.schoolId());
        assertProblem(get(crossing, PATH), 403, "SCHOOL_ACCESS_DENIED");
        assertProblem(post(crossing, PATH, create("2", 2)), 403, "SCHOOL_ACCESS_DENIED");
        assertProblem(patch(crossing, PATH + "/" + g, "{\"version\":0}"), 403, "SCHOOL_ACCESS_DENIED");
        assertProblem(as(a.user(), null).when().get(PATH).then().extract(), 400, "SCHOOL_CONTEXT_REQUIRED");
    }

    @Test
    void createsAnActiveGradeIgnoringABodySchoolIdAndAudits() throws Exception {
        Member m = member("SCHOOL_ADMIN");
        Member other = member("SCHOOL_ADMIN");
        ExtractableResponse<Response> created = post(m, PATH,
                "{\"code\":\"NUR\",\"name\":\"Nursery\",\"displayOrder\":0,\"schoolId\":" + other.schoolId()
                        + ",\"status\":\"INACTIVE\"}");
        assertEquals(201, created.statusCode(), created.asString());
        JsonNode body = JSON.readTree(created.asString());
        Set<String> keys = new TreeSet<>();
        body.fieldNames().forEachRemaining(keys::add);
        assertEquals(new TreeSet<>(Set.of("id", "code", "name", "displayOrder", "status", "version")), keys);
        assertEquals("ACTIVE", body.get("status").asText());
        assertEquals(0, body.get("displayOrder").asInt());
        assertEquals(0, body.get("version").asLong());
        assertEquals(m.schoolId(), db.value("SELECT school_id FROM grade_levels WHERE id = ?", body.get("id").asText()));
        assertEquals(0, db.count("SELECT COUNT(*) FROM grade_levels WHERE school_id = ?", other.schoolId()));
        assertEquals(List.of("GRADE_LEVEL_CREATED"), auditActions(m.schoolId()));
        assertEquals("GRADE_LEVEL_CREATED|SUCCESS|GRADE_LEVEL|" + body.get("id").asText() + "|" + m.user().id(),
                lastAuditHeader(m.schoolId()));
        assertNull(lastAudit(m.schoolId(), "before_json"));
        assertEquals(JSON.readTree("{\"code\":\"NUR\",\"name\":\"Nursery\",\"displayOrder\":0,\"status\":\"ACTIVE\"}"),
                lastAudit(m.schoolId(), "after_json"));
    }

    static Stream<Arguments> invalidCreates() {
        return Stream.of(
                Arguments.of("{\"name\":\"N\",\"displayOrder\":1}", "code"),
                Arguments.of("{\"code\":\"kg\",\"name\":\"N\",\"displayOrder\":1}", "code"),
                Arguments.of("{\"code\":\"-1\",\"name\":\"N\",\"displayOrder\":1}", "code"),
                Arguments.of("{\"code\":\"A B\",\"name\":\"N\",\"displayOrder\":1}", "code"),
                Arguments.of("{\"code\":\"" + "A".repeat(21) + "\",\"name\":\"N\",\"displayOrder\":1}", "code"),
                Arguments.of("{\"code\":\"\",\"name\":\"N\",\"displayOrder\":1}", "code"),
                Arguments.of("{\"code\":1,\"name\":\"N\",\"displayOrder\":1}", "code"),
                Arguments.of("{\"code\":\"1\",\"displayOrder\":1}", "name"),
                Arguments.of("{\"code\":\"1\",\"name\":\"\",\"displayOrder\":1}", "name"),
                Arguments.of("{\"code\":\"1\",\"name\":\" N\",\"displayOrder\":1}", "name"),
                Arguments.of("{\"code\":\"1\",\"name\":\"" + "N".repeat(81) + "\",\"displayOrder\":1}", "name"),
                Arguments.of("{\"code\":\"1\",\"name\":\"N\"}", "displayOrder"),
                Arguments.of("{\"code\":\"1\",\"name\":\"N\",\"displayOrder\":-1}", "displayOrder"),
                Arguments.of("{\"code\":\"1\",\"name\":\"N\",\"displayOrder\":1000}", "displayOrder"),
                Arguments.of("{\"code\":\"1\",\"name\":\"N\",\"displayOrder\":\"1\"}", "displayOrder"),
                Arguments.of("{\"code\":\"1\",\"name\":\"N\",\"displayOrder\":1.5}", "displayOrder"));
    }

    @ParameterizedTest
    @MethodSource("invalidCreates")
    void invalidCreateBodiesAreFieldErrors(String body, String field) throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        assertFieldErrors(post(m, PATH, body), "VALIDATION_FAILED", field);
        assertEquals(0, db.count("SELECT COUNT(*) FROM grade_levels WHERE school_id = ?", m.schoolId()));
        assertEquals(0, auditRows(m.schoolId()));
    }

    @Test
    void duplicateCodeAndOrderAreConflicts() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        db.grade(m.schoolId(), "KG1", 1, "INACTIVE");
        ExtractableResponse<Response> code = post(m, PATH, create("KG1", 2));
        assertProblem(code, 409, "DUPLICATE_CODE");
        assertEquals(List.of("code"), code.jsonPath().getList("fieldErrors.field"));
        ExtractableResponse<Response> order = post(m, PATH, create("KG2", 1));
        assertProblem(order, 409, "DUPLICATE_DISPLAY_ORDER");
        assertEquals(List.of("displayOrder"), order.jsonPath().getList("fieldErrors.field"));
        assertEquals(1, db.count("SELECT COUNT(*) FROM grade_levels WHERE school_id = ?", m.schoolId()));
        // Another school may reuse both.
        Member other = member("SCHOOL_ADMIN");
        assertEquals(201, post(other, PATH, create("KG1", 1)).statusCode());
    }

    @Test
    void listIsOrderedByDisplayOrderAndFilteredByStatus() throws SQLException {
        Member m = member("PRINCIPAL");
        db.grade(m.schoolId(), "C", 30, "ACTIVE");
        db.grade(m.schoolId(), "A", 10, "INACTIVE");
        db.grade(m.schoolId(), "B", 20, "ACTIVE");
        assertEquals(List.of("A", "B", "C"), get(m, PATH).jsonPath().getList("code"));
        assertEquals(List.of("B", "C"), get(m, PATH + "?status=ACTIVE").jsonPath().getList("code"));
        assertEquals(List.of("A"), get(m, PATH + "?status=INACTIVE").jsonPath().getList("code"));
        assertFieldErrors(get(m, PATH + "?status=OPEN"), "VALIDATION_FAILED", "status");
        Member other = member("PRINCIPAL");
        assertEquals(List.of(), get(other, PATH).jsonPath().getList("$"));
    }

    @Test
    void updatesNameOrderAndStatusAndAuditsChangedFields() throws Exception {
        Member m = member("SCHOOL_ADMIN");
        String g = id(post(m, PATH, create("1", 1)));
        ExtractableResponse<Response> updated = patch(m, PATH + "/" + g,
                "{\"version\":0,\"name\":\"First\",\"displayOrder\":5,\"status\":\"INACTIVE\"}");
        assertEquals(200, updated.statusCode(), updated.asString());
        assertEquals("1|First|5|INACTIVE|1", row(g));
        assertEquals(JSON.readTree("{\"name\":\"Class 1\",\"displayOrder\":1,\"status\":\"ACTIVE\"}"),
                lastAudit(m.schoolId(), "before_json"));
        assertEquals(JSON.readTree("{\"name\":\"First\",\"displayOrder\":5,\"status\":\"INACTIVE\"}"),
                lastAudit(m.schoolId(), "after_json"));
        assertEquals(List.of("GRADE_LEVEL_CREATED", "GRADE_LEVEL_UPDATED"), auditActions(m.schoolId()));
        // Reactivate.
        assertEquals(200, patch(m, PATH + "/" + g, "{\"version\":1,\"status\":\"ACTIVE\"}").statusCode());
        assertEquals("1|First|5|ACTIVE|2", row(g));
    }

    @Test
    void anOccupiedDisplayOrderIsAConflictNotASwapAndAGradeMayKeepItsOwn() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String one = db.grade(m.schoolId(), "1", 1, "ACTIVE");
        String two = db.grade(m.schoolId(), "2", 2, "ACTIVE");
        ExtractableResponse<Response> response = patch(m, PATH + "/" + one, "{\"version\":0,\"displayOrder\":2}");
        assertProblem(response, 409, "DUPLICATE_DISPLAY_ORDER");
        assertEquals(List.of("displayOrder"), response.jsonPath().getList("fieldErrors.field"));
        assertEquals("1|Grade 1|1|ACTIVE|0", row(one));
        assertEquals("2|Grade 2|2|ACTIVE|0", row(two));
        assertEquals(200, patch(m, PATH + "/" + one, "{\"version\":0,\"displayOrder\":1,\"name\":\"Uno\"}").statusCode());
    }

    @Test
    void patchValidationReadOnlyFieldsVersionAndNoChange() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String g = db.grade(m.schoolId(), "1", 1, "ACTIVE");
        String p = PATH + "/" + g;
        assertFieldErrors(patch(m, p, "{\"name\":\"X\"}"), "VALIDATION_FAILED", "version");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"name\":\"\"}"), "VALIDATION_FAILED", "name");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"name\":null}"), "VALIDATION_FAILED", "name");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"displayOrder\":1000}"), "VALIDATION_FAILED", "displayOrder");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"displayOrder\":\"2\"}"), "VALIDATION_FAILED", "displayOrder");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"status\":\"\"}"), "VALIDATION_FAILED", "status");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"status\":\"active\"}"), "VALIDATION_FAILED", "status");
        for (String field : new String[] {"id", "code", "schoolId"}) {
            assertFieldErrors(patch(m, p, "{\"version\":0,\"" + field + "\":\"2\"}"), "VALIDATION_FAILED", field);
        }
        assertProblem(patch(m, p, "{\"version\":4,\"name\":\"X\"}"), 409, "VERSION_CONFLICT");
        assertEquals("1|Grade 1|1|ACTIVE|0", row(g));
        ExtractableResponse<Response> same = patch(m, p, "{\"version\":0,\"name\":\"Grade 1\"}");
        assertEquals(200, same.statusCode());
        assertEquals(0, same.jsonPath().getLong("version"));
        assertEquals(0, auditRows(m.schoolId()));
    }

    @Test
    void foreignGradeIdsAreIndistinguishableFromMissingOnes() throws SQLException {
        Member a = member("SCHOOL_ADMIN");
        Member b = member("SCHOOL_ADMIN");
        String foreign = db.grade(b.schoolId(), "1", 1, "ACTIVE");
        assertIndistinguishableNotFound(patch(a, PATH + "/" + foreign, "{\"version\":0,\"name\":\"Hijack\"}"),
                patch(a, PATH + "/999999999", "{\"version\":0,\"name\":\"Hijack\"}"));
        assertEquals(404, patch(a, PATH + "/abc", "{\"version\":0}").statusCode());
        assertEquals("1|Grade 1|1|ACTIVE|0", row(foreign));
        assertEquals(0, auditRows(b.schoolId()));
    }

    @Test
    void thereIsNoHardDelete() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String g = db.grade(m.schoolId(), "1", 1, "ACTIVE");
        assertEquals(405, as(m.user(), m.schoolId()).when().delete(PATH + "/" + g).then().extract().statusCode());
        assertEquals(1, db.count("SELECT COUNT(*) FROM grade_levels WHERE id = ?", g));
    }
}
