package com.acme.schoolplatform.schoolconfig.api.rest;

import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.as;
import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.assertFieldErrors;
import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.assertProblem;
import static org.junit.jupiter.api.Assertions.assertEquals;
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
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** M2-02 / ADR-030: section operations end to end. Synthetic data only. */
@QuarkusTest
class SectionResourceTest extends AcademicStructureTestBase {

    static final String PATH = "/api/v1/sections";

    /** A school with one active year, grade and campus, and an admin. */
    private record Setup(Member admin, String year, String grade, String campus) {
    }

    private Setup setup() throws SQLException {
        Member admin = member("SCHOOL_ADMIN");
        return new Setup(admin,
                db.year(admin.schoolId(), "2026-27", "2026-04-01", "2027-03-31", true, "ACTIVE"),
                db.grade(admin.schoolId(), "1", 1, "ACTIVE"),
                db.campus(admin.schoolId(), "MAIN", true, "ACTIVE"));
    }

    private static String body(Setup s, String name, String extra) {
        return "{\"academicYearId\":" + s.year() + ",\"gradeLevelId\":" + s.grade() + ",\"campusId\":" + s.campus()
                + ",\"name\":\"" + name + "\"" + extra + "}";
    }

    private String row(String id) throws SQLException {
        return db.value("SELECT CONCAT_WS('|', name, IFNULL(capacity, '~'), campus_id, status, version)"
                + " FROM sections WHERE id = ?", id);
    }

    // --- AC9: roles ------------------------------------------------------------------------------------------

    @ParameterizedTest
    @ValueSource(strings = {"SCHOOL_ADMIN", "PRINCIPAL", "TEACHER"})
    void readRolesListAndGet(String role) throws SQLException {
        Setup s = setup();
        Member m = memberOf(s.admin().schoolId(), role);
        String section = db.section(m.schoolId(), s.year(), s.grade(), s.campus(), "A", "ACTIVE");
        assertEquals(List.of("A"), get(m, PATH).jsonPath().getList("name"));
        assertEquals(200, get(m, PATH + "/" + section).statusCode());
    }

    @ParameterizedTest
    @ValueSource(strings = {"NON_TEACHING_STAFF", "STUDENT", "PARENT"})
    void otherRolesCannotRead(String role) throws SQLException {
        Setup s = setup();
        Member m = memberOf(s.admin().schoolId(), role);
        String section = db.section(m.schoolId(), s.year(), s.grade(), s.campus(), "A", "ACTIVE");
        assertProblem(get(m, PATH), 403, "PERMISSION_DENIED");
        assertProblem(get(m, PATH + "/" + section), 403, "PERMISSION_DENIED");
    }

    @ParameterizedTest
    @ValueSource(strings = {"PRINCIPAL", "TEACHER", "NON_TEACHING_STAFF", "STUDENT", "PARENT"})
    void onlyTheSchoolAdminWrites(String role) throws SQLException {
        Setup s = setup();
        Member m = memberOf(s.admin().schoolId(), role);
        String section = db.section(m.schoolId(), s.year(), s.grade(), s.campus(), "A", "ACTIVE");
        assertProblem(post(m, PATH, body(s, "B", "")), 403, "PERMISSION_DENIED");
        assertProblem(patch(m, PATH + "/" + section, "{\"version\":0,\"name\":\"X\"}"), 403, "PERMISSION_DENIED");
        assertProblem(post(m, PATH + "/" + section + "/archive", "{\"version\":0}"), 403, "PERMISSION_DENIED");
        assertProblem(post(m, PATH + "/999999999/archive", "{\"version\":0}"), 403, "PERMISSION_DENIED");
        assertEquals("A|~|" + s.campus() + "|ACTIVE|0", row(section));
        assertEquals(1, db.count("SELECT COUNT(*) FROM sections WHERE school_id = ?", m.schoolId()));
        assertEquals(0, auditRows(m.schoolId()));
    }

    @Test
    void foreignSchoolContextIsRejected() throws SQLException {
        Setup s = setup();
        Member b = member("SCHOOL_ADMIN");
        Member crossing = new Member(b.user(), s.admin().schoolId());
        assertProblem(get(crossing, PATH), 403, "SCHOOL_ACCESS_DENIED");
        assertProblem(post(crossing, PATH, body(s, "A", "")), 403, "SCHOOL_ACCESS_DENIED");
        assertProblem(as(s.admin().user(), null).when().get(PATH).then().extract(), 400, "SCHOOL_CONTEXT_REQUIRED");
    }

    // --- AC5: create ------------------------------------------------------------------------------------------

    @Test
    void createsAnActiveSectionIgnoringBodySchoolIdYearAndGradeSwitchesAndAudits() throws Exception {
        Setup s = setup();
        Member other = member("SCHOOL_ADMIN");
        ExtractableResponse<Response> created = post(s.admin(), PATH,
                body(s, "A", ",\"capacity\":40,\"schoolId\":" + other.schoolId() + ",\"status\":\"ARCHIVED\""));
        assertEquals(201, created.statusCode(), created.asString());
        JsonNode json = JSON.readTree(created.asString());
        Set<String> keys = new TreeSet<>();
        json.fieldNames().forEachRemaining(keys::add);
        assertEquals(new TreeSet<>(Set.of("id", "academicYearId", "gradeLevelId", "campusId", "name", "capacity",
                "status", "version")), keys);
        assertEquals("ACTIVE", json.get("status").asText());
        assertEquals(40, json.get("capacity").asInt());
        assertEquals(Long.parseLong(s.year()), json.get("academicYearId").asLong());
        assertEquals(0, db.count("SELECT COUNT(*) FROM sections WHERE school_id = ?", other.schoolId()));
        assertEquals(200, get(s.admin(), PATH + "/" + json.get("id").asText()).statusCode());

        ExtractableResponse<Response> noCapacity = post(s.admin(), PATH, body(s, "B", ""));
        assertEquals(201, noCapacity.statusCode());
        assertTrue(JSON.readTree(noCapacity.asString()).get("capacity").isNull());

        assertEquals(List.of("SECTION_CREATED", "SECTION_CREATED"), auditActions(s.admin().schoolId()));
        assertEquals("SECTION_CREATED|SUCCESS|SECTION|" + id(noCapacity) + "|" + s.admin().user().id(),
                lastAuditHeader(s.admin().schoolId()));
        assertNull(lastAudit(s.admin().schoolId(), "before_json"));
        assertEquals(JSON.readTree("{\"academicYearId\":" + s.year() + ",\"gradeLevelId\":" + s.grade()
                + ",\"campusId\":" + s.campus() + ",\"name\":\"B\",\"capacity\":null,\"status\":\"ACTIVE\"}"),
                lastAudit(s.admin().schoolId(), "after_json"));
    }

    @Test
    void invalidCreateBodiesAreFieldErrors() throws SQLException {
        Setup s = setup();
        Member m = s.admin();
        String ids = "\"academicYearId\":" + s.year() + ",\"gradeLevelId\":" + s.grade() + ",\"campusId\":"
                + s.campus();
        assertFieldErrors(post(m, PATH, "{" + ids + "}"), "VALIDATION_FAILED", "name");
        assertFieldErrors(post(m, PATH, "{" + ids + ",\"name\":\"\"}"), "VALIDATION_FAILED", "name");
        assertFieldErrors(post(m, PATH, "{" + ids + ",\"name\":\" A\"}"), "VALIDATION_FAILED", "name");
        assertFieldErrors(post(m, PATH, "{" + ids + ",\"name\":\"" + "A".repeat(41) + "\"}"), "VALIDATION_FAILED",
                "name");
        assertFieldErrors(post(m, PATH, "{" + ids + ",\"name\":\"A\",\"capacity\":0}"), "VALIDATION_FAILED",
                "capacity");
        assertFieldErrors(post(m, PATH, "{" + ids + ",\"name\":\"A\",\"capacity\":201}"), "VALIDATION_FAILED",
                "capacity");
        assertFieldErrors(post(m, PATH, "{" + ids + ",\"name\":\"A\",\"capacity\":\"5\"}"), "VALIDATION_FAILED",
                "capacity");
        assertFieldErrors(post(m, PATH, "{\"gradeLevelId\":" + s.grade() + ",\"campusId\":" + s.campus()
                + ",\"name\":\"A\"}"), "VALIDATION_FAILED", "academicYearId");
        assertFieldErrors(post(m, PATH, "{\"academicYearId\":" + s.year() + ",\"campusId\":" + s.campus()
                + ",\"name\":\"A\"}"), "VALIDATION_FAILED", "gradeLevelId");
        assertFieldErrors(post(m, PATH, "{\"academicYearId\":" + s.year() + ",\"gradeLevelId\":" + s.grade()
                + ",\"name\":\"A\"}"), "VALIDATION_FAILED", "campusId");
        assertFieldErrors(post(m, PATH, "{\"academicYearId\":0,\"gradeLevelId\":" + s.grade() + ",\"campusId\":"
                + s.campus() + ",\"name\":\"A\"}"), "VALIDATION_FAILED", "academicYearId");
        assertFieldErrors(post(m, PATH, "{\"academicYearId\":\"1\",\"gradeLevelId\":" + s.grade() + ",\"campusId\":"
                + s.campus() + ",\"name\":\"A\"}"), "VALIDATION_FAILED", "academicYearId");
        assertEquals(0, db.count("SELECT COUNT(*) FROM sections WHERE school_id = ?", m.schoolId()));
        assertEquals(0, auditRows(m.schoolId()));
    }

    @Test
    void foreignOrMissingParentsAreTheSame404() throws SQLException {
        Setup s = setup();
        Member b = member("SCHOOL_ADMIN");
        String foreignYear = db.year(b.schoolId(), "Y", "2026-04-01", "2027-03-31", true, "ACTIVE");
        String foreignGrade = db.grade(b.schoolId(), "1", 1, "ACTIVE");
        String foreignCampus = db.campus(b.schoolId(), "MAIN", true, "ACTIVE");
        ExtractableResponse<Response> missing = post(s.admin(), PATH, "{\"academicYearId\":999999999,\"gradeLevelId\":"
                + s.grade() + ",\"campusId\":" + s.campus() + ",\"name\":\"A\"}");
        assertProblem(missing, 404, "NOT_FOUND");
        assertEquals(missing.asString(), post(s.admin(), PATH, "{\"academicYearId\":" + foreignYear
                + ",\"gradeLevelId\":" + s.grade() + ",\"campusId\":" + s.campus() + ",\"name\":\"A\"}").asString());
        assertProblem(post(s.admin(), PATH, "{\"academicYearId\":" + s.year() + ",\"gradeLevelId\":" + foreignGrade
                + ",\"campusId\":" + s.campus() + ",\"name\":\"A\"}"), 404, "NOT_FOUND");
        assertProblem(post(s.admin(), PATH, "{\"academicYearId\":" + s.year() + ",\"gradeLevelId\":" + s.grade()
                + ",\"campusId\":" + foreignCampus + ",\"name\":\"A\"}"), 404, "NOT_FOUND");
        assertEquals(0, db.count("SELECT COUNT(*) FROM sections"
                + " WHERE school_id IN (?, ?)", s.admin().schoolId(), b.schoolId()));
        assertEquals(0, auditRows(s.admin().schoolId()));
    }

    @Test
    void archivedYearInactiveGradeAndInactiveCampusAreStateConflictsWithTheField() throws SQLException {
        Setup s = setup();
        String schoolId = s.admin().schoolId();
        String archivedYear = db.year(schoolId, "Old", "2020-04-01", "2021-03-31", false, "ARCHIVED");
        String inactiveGrade = db.grade(schoolId, "2", 2, "INACTIVE");
        String inactiveCampus = db.campus(schoolId, "OLD", false, "INACTIVE");
        ExtractableResponse<Response> year = post(s.admin(), PATH, "{\"academicYearId\":" + archivedYear
                + ",\"gradeLevelId\":" + s.grade() + ",\"campusId\":" + s.campus() + ",\"name\":\"A\"}");
        assertProblem(year, 409, "SECTION_STATE_CONFLICT");
        assertEquals(List.of("academicYearId"), year.jsonPath().getList("fieldErrors.field"));
        ExtractableResponse<Response> grade = post(s.admin(), PATH, "{\"academicYearId\":" + s.year()
                + ",\"gradeLevelId\":" + inactiveGrade + ",\"campusId\":" + s.campus() + ",\"name\":\"A\"}");
        assertProblem(grade, 409, "SECTION_STATE_CONFLICT");
        assertEquals(List.of("gradeLevelId"), grade.jsonPath().getList("fieldErrors.field"));
        ExtractableResponse<Response> campus = post(s.admin(), PATH, "{\"academicYearId\":" + s.year()
                + ",\"gradeLevelId\":" + s.grade() + ",\"campusId\":" + inactiveCampus + ",\"name\":\"A\"}");
        assertProblem(campus, 409, "SECTION_STATE_CONFLICT");
        assertEquals(List.of("campusId"), campus.jsonPath().getList("fieldErrors.field"));
        assertEquals(0, db.count("SELECT COUNT(*) FROM sections WHERE school_id = ?", schoolId));
    }

    @Test
    void duplicateNameIsPerYearAndGradeCaseInsensitiveAndIncludesArchivedSections() throws SQLException {
        Setup s = setup();
        String schoolId = s.admin().schoolId();
        db.section(schoolId, s.year(), s.grade(), s.campus(), "Rose", "ARCHIVED");
        ExtractableResponse<Response> dup = post(s.admin(), PATH, body(s, "ROSE", ""));
        assertProblem(dup, 409, "DUPLICATE_NAME");
        assertEquals(List.of("name"), dup.jsonPath().getList("fieldErrors.field"));
        String otherGrade = db.grade(schoolId, "2", 2, "ACTIVE");
        String otherYear = db.year(schoolId, "2027-28", "2027-04-01", "2028-03-31", false, "PLANNED");
        assertEquals(201, post(s.admin(), PATH, "{\"academicYearId\":" + s.year() + ",\"gradeLevelId\":" + otherGrade
                + ",\"campusId\":" + s.campus() + ",\"name\":\"Rose\"}").statusCode());
        assertEquals(201, post(s.admin(), PATH, "{\"academicYearId\":" + otherYear + ",\"gradeLevelId\":" + s.grade()
                + ",\"campusId\":" + s.campus() + ",\"name\":\"Rose\"}").statusCode());
    }

    // --- list -----------------------------------------------------------------------------------------------------

    @Test
    void listDefaultsToTheCurrentYearOrdersByGradeThenNameAndFilters() throws SQLException {
        Setup s = setup();
        String schoolId = s.admin().schoolId();
        String g2 = db.grade(schoolId, "2", 0, "ACTIVE");
        String other = db.year(schoolId, "2027-28", "2027-04-01", "2028-03-31", false, "PLANNED");
        db.section(schoolId, s.year(), s.grade(), s.campus(), "B", "ACTIVE");
        db.section(schoolId, s.year(), s.grade(), s.campus(), "A", "ARCHIVED");
        db.section(schoolId, s.year(), g2, s.campus(), "Z", "ACTIVE");
        db.section(schoolId, other, s.grade(), s.campus(), "Next", "ACTIVE");
        Member teacher = memberOf(schoolId, "TEACHER");

        assertEquals(List.of("Z", "A", "B"), get(teacher, PATH).jsonPath().getList("name"));
        assertEquals(List.of("Next"), get(teacher, PATH + "?academicYearId=" + other).jsonPath().getList("name"));
        assertEquals(List.of("A", "B"), get(teacher, PATH + "?gradeLevelId=" + s.grade()).jsonPath().getList("name"));
        assertEquals(List.of("Z", "B"), get(teacher, PATH + "?status=ACTIVE").jsonPath().getList("name"));
        assertEquals(List.of("A"), get(teacher, PATH + "?status=ARCHIVED").jsonPath().getList("name"));
        assertEquals(List.of(), get(teacher, PATH + "?gradeLevelId=999999999").jsonPath().getList("$"));
        assertFieldErrors(get(teacher, PATH + "?status=OPEN"), "VALIDATION_FAILED", "status");
        assertFieldErrors(get(teacher, PATH + "?academicYearId=abc"), "VALIDATION_FAILED", "academicYearId");
        assertFieldErrors(get(teacher, PATH + "?gradeLevelId=0"), "VALIDATION_FAILED", "gradeLevelId");
    }

    @Test
    void listWithoutACurrentYearIsEmptyAndAForeignYearIs404() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        Member b = member("SCHOOL_ADMIN");
        db.year(m.schoolId(), "Y", "2026-04-01", "2027-03-31", false, "PLANNED");
        assertEquals(200, get(m, PATH).statusCode());
        assertEquals(List.of(), get(m, PATH).jsonPath().getList("$"));
        String foreign = db.year(b.schoolId(), "Y", "2026-04-01", "2027-03-31", true, "ACTIVE");
        assertIndistinguishableNotFound(get(m, PATH + "?academicYearId=" + foreign),
                get(m, PATH + "?academicYearId=999999999"));
    }

    // --- update ------------------------------------------------------------------------------------------------------

    @Test
    void updatesNameCapacityAndCampusAndAudits() throws Exception {
        Setup s = setup();
        String schoolId = s.admin().schoolId();
        String north = db.campus(schoolId, "NORTH", false, "ACTIVE");
        String id = id(post(s.admin(), PATH, body(s, "A", ",\"capacity\":30")));
        ExtractableResponse<Response> updated = patch(s.admin(), PATH + "/" + id,
                "{\"version\":0,\"name\":\"Alpha\",\"capacity\":45,\"campusId\":" + north + "}");
        assertEquals(200, updated.statusCode(), updated.asString());
        assertEquals("Alpha|45|" + north + "|ACTIVE|1", row(id));
        assertEquals(JSON.readTree("{\"name\":\"A\",\"capacity\":30,\"campusId\":" + s.campus() + "}"),
                lastAudit(schoolId, "before_json"));
        assertEquals(JSON.readTree("{\"name\":\"Alpha\",\"capacity\":45,\"campusId\":" + north + "}"),
                lastAudit(schoolId, "after_json"));
        // Capacity 0 clears it.
        ExtractableResponse<Response> cleared = patch(s.admin(), PATH + "/" + id, "{\"version\":1,\"capacity\":0}");
        assertEquals(200, cleared.statusCode());
        assertTrue(JSON.readTree(cleared.asString()).get("capacity").isNull());
        assertEquals("Alpha|~|" + north + "|ACTIVE|2", row(id));
        assertEquals(List.of("SECTION_CREATED", "SECTION_UPDATED", "SECTION_UPDATED"), auditActions(schoolId));
    }

    @Test
    void patchValidationReadOnlyFieldsDuplicatesVersionAndNoChange() throws SQLException {
        Setup s = setup();
        String schoolId = s.admin().schoolId();
        String a = db.section(schoolId, s.year(), s.grade(), s.campus(), "A", "ACTIVE");
        db.section(schoolId, s.year(), s.grade(), s.campus(), "B", "ACTIVE");
        String p = PATH + "/" + a;
        Member m = s.admin();
        assertFieldErrors(patch(m, p, "{\"name\":\"X\"}"), "VALIDATION_FAILED", "version");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"name\":\"\"}"), "VALIDATION_FAILED", "name");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"name\":null}"), "VALIDATION_FAILED", "name");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"capacity\":201}"), "VALIDATION_FAILED", "capacity");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"capacity\":-1}"), "VALIDATION_FAILED", "capacity");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"capacity\":null}"), "VALIDATION_FAILED", "capacity");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"campusId\":0}"), "VALIDATION_FAILED", "campusId");
        for (String field : new String[] {"id", "schoolId", "academicYearId", "gradeLevelId", "status"}) {
            assertFieldErrors(patch(m, p, "{\"version\":0,\"" + field + "\":1}"), "VALIDATION_FAILED", field);
        }
        ExtractableResponse<Response> dup = patch(m, p, "{\"version\":0,\"name\":\"b\"}");
        assertProblem(dup, 409, "DUPLICATE_NAME");
        assertEquals(List.of("name"), dup.jsonPath().getList("fieldErrors.field"));
        assertProblem(patch(m, p, "{\"version\":3,\"name\":\"X\"}"), 409, "VERSION_CONFLICT");
        assertEquals("A|~|" + s.campus() + "|ACTIVE|0", row(a));
        ExtractableResponse<Response> same = patch(m, p, "{\"version\":0,\"name\":\"A\",\"campusId\":" + s.campus() + "}");
        assertEquals(200, same.statusCode());
        assertEquals(0, same.jsonPath().getLong("version"));
        assertEquals(0, auditRows(schoolId));
    }

    @Test
    void movingToAnInactiveCampusIsAStateConflictAndAForeignCampusIs404() throws SQLException {
        Setup s = setup();
        Member b = member("SCHOOL_ADMIN");
        String schoolId = s.admin().schoolId();
        String a = db.section(schoolId, s.year(), s.grade(), s.campus(), "A", "ACTIVE");
        String inactive = db.campus(schoolId, "OLD", false, "INACTIVE");
        String foreign = db.campus(b.schoolId(), "MAIN", true, "ACTIVE");
        ExtractableResponse<Response> response = patch(s.admin(), PATH + "/" + a,
                "{\"version\":0,\"campusId\":" + inactive + "}");
        assertProblem(response, 409, "SECTION_STATE_CONFLICT");
        assertEquals(List.of("campusId"), response.jsonPath().getList("fieldErrors.field"));
        assertIndistinguishableNotFound(patch(s.admin(), PATH + "/" + a, "{\"version\":0,\"campusId\":" + foreign + "}"),
                patch(s.admin(), PATH + "/" + a, "{\"version\":0,\"campusId\":999999999}"));
        assertEquals("A|~|" + s.campus() + "|ACTIVE|0", row(a));
    }

    @Test
    void aSectionOnACampusThatLaterBecameInactiveCanStillBeRenamed() throws SQLException {
        Setup s = setup();
        String schoolId = s.admin().schoolId();
        String oldCampus = db.campus(schoolId, "OLD", false, "INACTIVE");
        String a = db.section(schoolId, s.year(), s.grade(), oldCampus, "A", "ACTIVE");
        assertEquals(200, patch(s.admin(), PATH + "/" + a, "{\"version\":0,\"name\":\"Alpha\"}").statusCode());
    }

    // --- archive and state --------------------------------------------------------------------------------------------

    @Test
    void archivesASectionOnceAndAnArchivedSectionIsReadOnly() throws Exception {
        Setup s = setup();
        String schoolId = s.admin().schoolId();
        String a = id(post(s.admin(), PATH, body(s, "A", "")));
        ExtractableResponse<Response> archived = post(s.admin(), PATH + "/" + a + "/archive", "{\"version\":0}");
        assertEquals(200, archived.statusCode(), archived.asString());
        assertEquals("ARCHIVED", archived.jsonPath().getString("status"));
        assertEquals(1, archived.jsonPath().getLong("version"));
        assertEquals(List.of("SECTION_CREATED", "SECTION_ARCHIVED"), auditActions(schoolId));
        assertEquals(JSON.readTree("{\"status\":\"ACTIVE\"}"), lastAudit(schoolId, "before_json"));
        assertEquals(JSON.readTree("{\"status\":\"ARCHIVED\"}"), lastAudit(schoolId, "after_json"));

        assertProblem(post(s.admin(), PATH + "/" + a + "/archive", "{\"version\":1}"), 409, "SECTION_STATE_CONFLICT");
        assertProblem(patch(s.admin(), PATH + "/" + a, "{\"version\":1,\"name\":\"X\"}"), 409,
                "SECTION_STATE_CONFLICT");
        assertEquals(2, auditRows(schoolId));
        // The name stays reserved and the archived section is still listed and readable.
        assertProblem(post(s.admin(), PATH, body(s, "a", "")), 409, "DUPLICATE_NAME");
        assertEquals(200, get(s.admin(), PATH + "/" + a).statusCode());
    }

    @Test
    void sectionsOfAnArchivedYearAreReadOnly() throws SQLException {
        Setup s = setup();
        String schoolId = s.admin().schoolId();
        String archivedYear = db.year(schoolId, "Old", "2020-04-01", "2021-03-31", false, "ARCHIVED");
        String a = db.section(schoolId, archivedYear, s.grade(), s.campus(), "A", "ACTIVE");
        assertProblem(patch(s.admin(), PATH + "/" + a, "{\"version\":0,\"name\":\"X\"}"), 409,
                "SECTION_STATE_CONFLICT");
        assertProblem(post(s.admin(), PATH + "/" + a + "/archive", "{\"version\":0}"), 409, "SECTION_STATE_CONFLICT");
        assertEquals("A|~|" + s.campus() + "|ACTIVE|0", row(a));
        assertEquals(0, auditRows(schoolId));
    }

    @Test
    void archiveValidatesTheBodyAndVersion() throws SQLException {
        Setup s = setup();
        String a = db.section(s.admin().schoolId(), s.year(), s.grade(), s.campus(), "A", "ACTIVE");
        String p = PATH + "/" + a + "/archive";
        assertFieldErrors(post(s.admin(), p, "{}"), "VALIDATION_FAILED", "version");
        assertProblem(post(s.admin(), p, "{\"version\":9}"), 409, "VERSION_CONFLICT");
        assertProblem(post(s.admin(), p, "[]"), 400, "INVALID_REQUEST");
        assertEquals("A|~|" + s.campus() + "|ACTIVE|0", row(a));
    }

    // --- AC7: cross-tenant ---------------------------------------------------------------------------------------------

    @Test
    void foreignSectionIdsAreIndistinguishableFromMissingOnes() throws SQLException {
        Setup s = setup();
        Setup theirs = setup();
        String foreign = db.section(theirs.admin().schoolId(), theirs.year(), theirs.grade(), theirs.campus(), "A",
                "ACTIVE");
        Member a = s.admin();
        assertIndistinguishableNotFound(get(a, PATH + "/" + foreign), get(a, PATH + "/999999999"));
        assertIndistinguishableNotFound(patch(a, PATH + "/" + foreign, "{\"version\":0,\"name\":\"Hijack\"}"),
                patch(a, PATH + "/999999999", "{\"version\":0,\"name\":\"Hijack\"}"));
        assertIndistinguishableNotFound(post(a, PATH + "/" + foreign + "/archive", "{\"version\":0}"),
                post(a, PATH + "/999999999/archive", "{\"version\":0}"));
        assertEquals(404, get(a, PATH + "/abc").statusCode());
        assertEquals("A|~|" + theirs.campus() + "|ACTIVE|0", row(foreign));
        assertEquals(0, auditRows(theirs.admin().schoolId()));
        assertEquals(405, as(a.user(), a.schoolId()).when().delete(PATH + "/" + foreign).then().extract()
                .statusCode());
    }

    @Test
    void aSectionCannotBeCreatedInAnotherSchoolsYearEvenWithOwnGradeAndCampus() throws SQLException {
        Setup s = setup();
        Setup theirs = setup();
        ExtractableResponse<Response> response = post(s.admin(), PATH, "{\"academicYearId\":" + theirs.year()
                + ",\"gradeLevelId\":" + s.grade() + ",\"campusId\":" + s.campus() + ",\"name\":\"A\"}");
        assertProblem(response, 404, "NOT_FOUND");
        assertEquals(0, db.count("SELECT COUNT(*) FROM sections WHERE school_id = ?", theirs.admin().schoolId()));
    }
}
