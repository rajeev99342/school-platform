package com.acme.schoolplatform.schoolconfig.api.rest;

import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.as;
import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.assertFieldErrors;
import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.assertProblem;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.acme.schoolplatform.auditprivacy.domain.AuditEvent;
import com.acme.schoolplatform.auditprivacy.domain.AuditEventWriter;
import com.acme.schoolplatform.auditprivacy.infrastructure.persistence.PanacheAuditEventWriter;
import com.fasterxml.jackson.databind.JsonNode;
import io.quarkus.arc.ClientProxy;
import io.quarkus.test.junit.QuarkusMock;
import io.quarkus.test.junit.QuarkusTest;
import io.restassured.response.ExtractableResponse;
import io.restassured.response.Response;
import jakarta.inject.Inject;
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

/** M2-02 / ADR-030: academic year operations end to end. Synthetic data only. */
@QuarkusTest
class AcademicYearResourceTest extends AcademicStructureTestBase {

    static final String PATH = "/api/v1/academic-years";

    @Inject
    AuditEventWriter auditEventWriter;

    private static String create(String name, String from, String to) {
        return "{\"name\":\"" + name + "\",\"startsOn\":\"" + from + "\",\"endsOn\":\"" + to + "\"}";
    }

    private String yearRow(String id) throws SQLException {
        return db.value("SELECT CONCAT_WS('|', name, starts_on, ends_on, is_current, status, version)"
                + " FROM academic_years WHERE id = ?", id);
    }

    // --- AC9: roles --------------------------------------------------------------------------------------

    @ParameterizedTest
    @ValueSource(strings = {"SCHOOL_ADMIN", "PRINCIPAL", "TEACHER"})
    void readRolesListAndGet(String role) throws SQLException {
        Member m = member(role);
        String year = db.year(m.schoolId(), "2026-27", "2026-04-01", "2027-03-31", true, "ACTIVE");
        ExtractableResponse<Response> list = get(m, PATH);
        assertEquals(200, list.statusCode(), list.asString());
        assertEquals(List.of("2026-27"), list.jsonPath().getList("items.name"));
        assertEquals(200, get(m, PATH + "/" + year).statusCode());
    }

    @ParameterizedTest
    @ValueSource(strings = {"NON_TEACHING_STAFF", "STUDENT", "PARENT"})
    void otherRolesCannotRead(String role) throws SQLException {
        Member m = member(role);
        String year = db.year(m.schoolId(), "2026-27", "2026-04-01", "2027-03-31", true, "ACTIVE");
        assertProblem(get(m, PATH), 403, "PERMISSION_DENIED");
        assertProblem(get(m, PATH + "/" + year), 403, "PERMISSION_DENIED");
        assertProblem(get(m, PATH + "/999999999"), 403, "PERMISSION_DENIED");
    }

    @ParameterizedTest
    @ValueSource(strings = {"PRINCIPAL", "TEACHER", "NON_TEACHING_STAFF", "STUDENT", "PARENT"})
    void onlyTheSchoolAdminWrites(String role) throws SQLException {
        Member m = member(role);
        String year = db.year(m.schoolId(), "2026-27", "2026-04-01", "2027-03-31", false, "PLANNED");
        assertProblem(post(m, PATH, create("2027-28", "2027-04-01", "2028-03-31")), 403, "PERMISSION_DENIED");
        assertProblem(post(m, PATH, "{\"name\":\"\"}"), 403, "PERMISSION_DENIED");
        assertProblem(patch(m, PATH + "/" + year, "{\"version\":0,\"name\":\"X\"}"), 403, "PERMISSION_DENIED");
        assertProblem(post(m, PATH + "/" + year + "/current", "{\"version\":0}"), 403, "PERMISSION_DENIED");
        assertProblem(post(m, PATH + "/" + year + "/archive", "{\"version\":0}"), 403, "PERMISSION_DENIED");
        assertProblem(post(m, PATH + "/999999999/archive", "{\"version\":0}"), 403, "PERMISSION_DENIED");
        assertEquals("2026-27|2026-04-01|2027-03-31|0|PLANNED|0", yearRow(year));
        assertEquals(1, db.count("SELECT COUNT(*) FROM academic_years WHERE school_id = ?", m.schoolId()));
        assertEquals(0, auditRows(m.schoolId()));
    }

    @Test
    void foreignOrMissingSchoolContextIsRejected() throws SQLException {
        Member a = member("SCHOOL_ADMIN");
        Member b = member("SCHOOL_ADMIN");
        String year = db.year(a.schoolId(), "2026-27", "2026-04-01", "2027-03-31", false, "PLANNED");
        Member crossing = new Member(b.user(), a.schoolId());
        assertProblem(get(crossing, PATH), 403, "SCHOOL_ACCESS_DENIED");
        assertProblem(post(crossing, PATH, create("X", "2027-04-01", "2028-03-31")), 403, "SCHOOL_ACCESS_DENIED");
        assertProblem(patch(crossing, PATH + "/" + year, "{\"version\":0,\"name\":\"X\"}"), 403,
                "SCHOOL_ACCESS_DENIED");
        assertProblem(post(crossing, PATH + "/" + year + "/archive", "{\"version\":0}"), 403, "SCHOOL_ACCESS_DENIED");
        assertProblem(as(a.user(), null).when().get(PATH).then().extract(), 400, "SCHOOL_CONTEXT_REQUIRED");
        assertEquals("2026-27|2026-04-01|2027-03-31|0|PLANNED|0", yearRow(year));
    }

    // --- AC1: create, get, list ------------------------------------------------------------------------------

    @Test
    void createsAPlannedNotCurrentYearAndIgnoresABodySchoolId() throws Exception {
        Member m = member("SCHOOL_ADMIN");
        Member other = member("SCHOOL_ADMIN");
        ExtractableResponse<Response> created = post(m, PATH, "{\"name\":\"2026-27\",\"startsOn\":\"2026-04-01\","
                + "\"endsOn\":\"2027-03-31\",\"schoolId\":" + other.schoolId() + ",\"isCurrent\":true,"
                + "\"status\":\"ACTIVE\"}");
        assertEquals(201, created.statusCode(), created.asString());
        JsonNode body = JSON.readTree(created.asString());
        Set<String> keys = new TreeSet<>();
        body.fieldNames().forEachRemaining(keys::add);
        assertEquals(new TreeSet<>(Set.of("id", "name", "startsOn", "endsOn", "isCurrent", "status", "version")), keys);
        assertEquals("2026-04-01", body.get("startsOn").asText());
        assertEquals("2027-03-31", body.get("endsOn").asText());
        assertFalse(body.get("isCurrent").asBoolean());
        assertEquals("PLANNED", body.get("status").asText());
        assertEquals(0, body.get("version").asLong());
        String id = body.get("id").asText();
        assertEquals(m.schoolId(), db.value("SELECT school_id FROM academic_years WHERE id = ?", id));
        assertEquals(0, db.count("SELECT COUNT(*) FROM academic_years WHERE school_id = ?", other.schoolId()));

        ExtractableResponse<Response> fetched = get(m, PATH + "/" + id);
        assertEquals(200, fetched.statusCode());
        assertEquals(created.asString(), fetched.asString());
    }

    static Stream<Arguments> invalidCreates() {
        return Stream.of(
                Arguments.of("{\"startsOn\":\"2026-04-01\",\"endsOn\":\"2027-03-31\"}", "name"),
                Arguments.of("{\"name\":\"\",\"startsOn\":\"2026-04-01\",\"endsOn\":\"2027-03-31\"}", "name"),
                Arguments.of("{\"name\":\" Y\",\"startsOn\":\"2026-04-01\",\"endsOn\":\"2027-03-31\"}", "name"),
                Arguments.of("{\"name\":\"Y \",\"startsOn\":\"2026-04-01\",\"endsOn\":\"2027-03-31\"}", "name"),
                Arguments.of("{\"name\":\"" + "Y".repeat(81) + "\",\"startsOn\":\"2026-04-01\","
                        + "\"endsOn\":\"2027-03-31\"}", "name"),
                Arguments.of("{\"name\":7,\"startsOn\":\"2026-04-01\",\"endsOn\":\"2027-03-31\"}", "name"),
                Arguments.of("{\"name\":\"Y\",\"endsOn\":\"2027-03-31\"}", "startsOn"),
                Arguments.of("{\"name\":\"Y\",\"startsOn\":\"01-04-2026\",\"endsOn\":\"2027-03-31\"}", "startsOn"),
                Arguments.of("{\"name\":\"Y\",\"startsOn\":\"2026-02-30\",\"endsOn\":\"2027-03-31\"}", "startsOn"),
                Arguments.of("{\"name\":\"Y\",\"startsOn\":20260401,\"endsOn\":\"2027-03-31\"}", "startsOn"),
                Arguments.of("{\"name\":\"Y\",\"startsOn\":\"2026-04-01\"}", "endsOn"),
                Arguments.of("{\"name\":\"Y\",\"startsOn\":\"2026-04-01\",\"endsOn\":\"2026-04-01\"}", "endsOn"),
                Arguments.of("{\"name\":\"Y\",\"startsOn\":\"2026-04-01\",\"endsOn\":\"2026-03-31\"}", "endsOn"));
    }

    @ParameterizedTest
    @MethodSource("invalidCreates")
    void invalidCreateBodiesAreFieldErrors(String body, String field) throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        assertFieldErrors(post(m, PATH, body), "VALIDATION_FAILED", field);
        assertEquals(0, db.count("SELECT COUNT(*) FROM academic_years WHERE school_id = ?", m.schoolId()));
        assertEquals(0, auditRows(m.schoolId()));
    }

    @Test
    void malformedBodyIsInvalidRequest() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        assertProblem(post(m, PATH, "[]"), 400, "INVALID_REQUEST");
        assertProblem(post(m, PATH, "{"), 400, "INVALID_REQUEST");
    }

    @Test
    void duplicateNameIsReservedEvenByAnArchivedYearAndCaseInsensitive() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        db.year(m.schoolId(), "Year One", "2020-04-01", "2021-03-31", false, "ARCHIVED");
        ExtractableResponse<Response> response = post(m, PATH, create("YEAR ONE", "2026-04-01", "2027-03-31"));
        assertProblem(response, 409, "DUPLICATE_NAME");
        assertEquals(List.of("name"), response.jsonPath().getList("fieldErrors.field"));
        // Another school may use the name.
        Member other = member("SCHOOL_ADMIN");
        assertEquals(201, post(other, PATH, create("Year One", "2026-04-01", "2027-03-31")).statusCode());
        assertEquals(0, auditRows(m.schoolId()));
    }

    @Test
    void overlapWithANonArchivedYearIsRefusedAndArchivedYearsDoNotCount() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        db.year(m.schoolId(), "Y1", "2026-04-01", "2027-03-31", false, "PLANNED");
        db.year(m.schoolId(), "Old", "2020-04-01", "2021-03-31", false, "ARCHIVED");
        for (String[] range : new String[][] {{"2026-04-01", "2027-03-31"}, {"2026-01-01", "2026-04-01"},
                {"2027-03-31", "2028-03-30"}, {"2026-06-01", "2026-07-01"}, {"2025-01-01", "2028-01-01"}}) {
            ExtractableResponse<Response> response = post(m, PATH, create("N" + range[0] + range[1], range[0], range[1]));
            assertProblem(response, 409, "ACADEMIC_YEAR_OVERLAP");
            assertEquals(Set.of("startsOn", "endsOn"), Set.copyOf(response.jsonPath().getList("fieldErrors.field")));
        }
        assertEquals(1, db.count("SELECT COUNT(*) FROM academic_years WHERE school_id = ? AND status <> 'ARCHIVED'",
                m.schoolId()));
        // Adjacent ranges and ranges over an archived year are fine.
        assertEquals(201, post(m, PATH, create("Next", "2027-04-01", "2028-03-31")).statusCode());
        assertEquals(201, post(m, PATH, create("Over archived", "2020-06-01", "2020-07-01")).statusCode());
    }

    @Test
    void listIsNewestFirstPagedAndFilteredByStatus() throws SQLException {
        Member m = member("TEACHER");
        db.year(m.schoolId(), "Y1", "2024-04-01", "2025-03-31", false, "ARCHIVED");
        db.year(m.schoolId(), "Y3", "2026-04-01", "2027-03-31", true, "ACTIVE");
        db.year(m.schoolId(), "Y2", "2025-04-01", "2026-03-31", false, "PLANNED");
        ExtractableResponse<Response> all = get(m, PATH);
        assertEquals(List.of("Y3", "Y2", "Y1"), all.jsonPath().getList("items.name"));
        assertEquals(3, all.jsonPath().getLong("page.totalElements"));
        ExtractableResponse<Response> page = get(m, PATH + "?page=1&size=2");
        assertEquals(List.of("Y1"), page.jsonPath().getList("items.name"));
        assertEquals(2, page.jsonPath().getInt("page.totalPages"));
        assertEquals(List.of("Y1"), get(m, PATH + "?status=ARCHIVED").jsonPath().getList("items.name"));
        assertEquals(List.of("Y3"), get(m, PATH + "?status=ACTIVE").jsonPath().getList("items.name"));
        assertFieldErrors(get(m, PATH + "?status=active"), "VALIDATION_FAILED", "status");
        assertFieldErrors(get(m, PATH + "?size=0"), "VALIDATION_FAILED", "size");
    }

    // --- AC1/AC3: update ---------------------------------------------------------------------------------------

    @Test
    void updatesNameAndDatesAndAuditsOnlyChangedFields() throws Exception {
        Member m = member("SCHOOL_ADMIN");
        String id = id(post(m, PATH, create("2026-27", "2026-04-01", "2027-03-31")));
        ExtractableResponse<Response> updated = patch(m, PATH + "/" + id,
                "{\"version\":0,\"name\":\"AY 2026-27\",\"endsOn\":\"2027-04-15\"}");
        assertEquals(200, updated.statusCode(), updated.asString());
        assertEquals("AY 2026-27", updated.jsonPath().getString("name"));
        assertEquals("2027-04-15", updated.jsonPath().getString("endsOn"));
        assertEquals("2026-04-01", updated.jsonPath().getString("startsOn"));
        assertEquals(1, updated.jsonPath().getLong("version"));
        assertEquals(List.of("ACADEMIC_YEAR_CREATED", "ACADEMIC_YEAR_UPDATED"), auditActions(m.schoolId()));
        assertEquals(JSON.readTree("{\"endsOn\":\"2027-03-31\",\"name\":\"2026-27\"}"),
                lastAudit(m.schoolId(), "before_json"));
        assertEquals(JSON.readTree("{\"endsOn\":\"2027-04-15\",\"name\":\"AY 2026-27\"}"),
                lastAudit(m.schoolId(), "after_json"));
        assertEquals("ACADEMIC_YEAR_UPDATED|SUCCESS|ACADEMIC_YEAR|" + id + "|" + m.user().id(),
                lastAuditHeader(m.schoolId()));
    }

    @Test
    void aPatchThatChangesNothingWritesNoAuditAndKeepsTheVersion() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String id = id(post(m, PATH, create("2026-27", "2026-04-01", "2027-03-31")));
        ExtractableResponse<Response> same = patch(m, PATH + "/" + id, "{\"version\":0,\"name\":\"2026-27\"}");
        assertEquals(200, same.statusCode());
        assertEquals(0, same.jsonPath().getLong("version"));
        assertEquals(1, auditRows(m.schoolId()));
    }

    @Test
    void updateValidationDuplicatesOverlapAndStaleVersion() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String y1 = db.year(m.schoolId(), "Y1", "2026-04-01", "2027-03-31", false, "PLANNED");
        db.year(m.schoolId(), "Y2", "2027-04-01", "2028-03-31", false, "PLANNED");
        String p = PATH + "/" + y1;
        assertFieldErrors(patch(m, p, "{\"name\":\"X\"}"), "VALIDATION_FAILED", "version");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"name\":\"\"}"), "VALIDATION_FAILED", "name");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"name\":null}"), "VALIDATION_FAILED", "name");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"startsOn\":\"\"}"), "VALIDATION_FAILED", "startsOn");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"endsOn\":\"2026-04-01\"}"), "VALIDATION_FAILED", "endsOn");
        assertFieldErrors(patch(m, p, "{\"version\":0,\"startsOn\":\"2027-03-31\"}"), "VALIDATION_FAILED", "endsOn");
        ExtractableResponse<Response> dup = patch(m, p, "{\"version\":0,\"name\":\"y2\"}");
        assertProblem(dup, 409, "DUPLICATE_NAME");
        assertEquals(List.of("name"), dup.jsonPath().getList("fieldErrors.field"));
        assertProblem(patch(m, p, "{\"version\":0,\"endsOn\":\"2027-04-01\"}"), 409, "ACADEMIC_YEAR_OVERLAP");
        assertProblem(patch(m, p, "{\"version\":7,\"name\":\"Z\"}"), 409, "VERSION_CONFLICT");
        assertEquals("Y1|2026-04-01|2027-03-31|0|PLANNED|0", yearRow(y1));
        assertEquals(0, auditRows(m.schoolId()));
        // Own dates never overlap themselves.
        assertEquals(200, patch(m, p, "{\"version\":0,\"endsOn\":\"2027-03-30\"}").statusCode());
    }

    @ParameterizedTest
    @ValueSource(strings = {"id", "schoolId", "status", "isCurrent"})
    void readOnlyFieldsInAPatchAreFieldErrors(String field) throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String y = db.year(m.schoolId(), "Y1", "2026-04-01", "2027-03-31", false, "PLANNED");
        assertFieldErrors(patch(m, PATH + "/" + y, "{\"version\":0,\"" + field + "\":1}"), "VALIDATION_FAILED", field);
        assertEquals("Y1|2026-04-01|2027-03-31|0|PLANNED|0", yearRow(y));
    }

    @Test
    void anArchivedYearIsReadOnly() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String y = db.year(m.schoolId(), "Y1", "2020-04-01", "2021-03-31", false, "ARCHIVED");
        assertProblem(patch(m, PATH + "/" + y, "{\"version\":0,\"name\":\"Z\"}"), 409, "ACADEMIC_YEAR_STATE_CONFLICT");
        assertProblem(post(m, PATH + "/" + y + "/current", "{\"version\":0}"), 409, "ACADEMIC_YEAR_STATE_CONFLICT");
        assertProblem(post(m, PATH + "/" + y + "/archive", "{\"version\":0}"), 409, "ACADEMIC_YEAR_STATE_CONFLICT");
        assertEquals("Y1|2020-04-01|2021-03-31|0|ARCHIVED|0", yearRow(y));
        assertEquals(0, auditRows(m.schoolId()));
    }

    // --- AC2: set current ------------------------------------------------------------------------------------------

    @Test
    void settingCurrentMovesTheCurrentFlagAtomically() throws Exception {
        Member m = member("SCHOOL_ADMIN");
        String y1 = id(post(m, PATH, create("Y1", "2025-04-01", "2026-03-31")));
        String y2 = id(post(m, PATH, create("Y2", "2026-04-01", "2027-03-31")));
        ExtractableResponse<Response> first = post(m, PATH + "/" + y1 + "/current", "{\"version\":0}");
        assertEquals(200, first.statusCode(), first.asString());
        assertTrue(first.jsonPath().getBoolean("isCurrent"));
        assertEquals("ACTIVE", first.jsonPath().getString("status"));
        assertEquals(1, first.jsonPath().getLong("version"));

        ExtractableResponse<Response> second = post(m, PATH + "/" + y2 + "/current", "{\"version\":0}");
        assertEquals(200, second.statusCode(), second.asString());
        assertTrue(second.jsonPath().getBoolean("isCurrent"));
        assertEquals("ACTIVE", second.jsonPath().getString("status"));
        assertEquals("Y1|2025-04-01|2026-03-31|0|ACTIVE|2", yearRow(y1));
        assertEquals(1, db.count("SELECT COUNT(*) FROM academic_years WHERE school_id = ? AND is_current",
                m.schoolId()));
        assertEquals(List.of("ACADEMIC_YEAR_CREATED", "ACADEMIC_YEAR_CREATED", "ACADEMIC_YEAR_SET_CURRENT",
                "ACADEMIC_YEAR_SET_CURRENT"), auditActions(m.schoolId()));
        JsonNode after = lastAudit(m.schoolId(), "after_json");
        assertEquals(Long.parseLong(y1), after.get("previousCurrentYearId").asLong());
        assertTrue(after.get("isCurrent").asBoolean());
        assertEquals("PLANNED", lastAudit(m.schoolId(), "before_json").get("status").asText());
    }

    @Test
    void settingTheCurrentYearCurrentAgainReturnsItUnchanged() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String y = db.year(m.schoolId(), "Y1", "2026-04-01", "2027-03-31", true, "ACTIVE");
        ExtractableResponse<Response> response = post(m, PATH + "/" + y + "/current", "{\"version\":0}");
        assertEquals(200, response.statusCode());
        assertEquals(0, response.jsonPath().getLong("version"));
        assertEquals(0, auditRows(m.schoolId()));
        assertProblem(post(m, PATH + "/" + y + "/current", "{\"version\":5}"), 409, "VERSION_CONFLICT");
    }

    @Test
    void setCurrentAndArchiveValidateTheBodyAndVersion() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String y = db.year(m.schoolId(), "Y1", "2026-04-01", "2027-03-31", false, "PLANNED");
        for (String action : new String[] {"current", "archive"}) {
            String p = PATH + "/" + y + "/" + action;
            assertFieldErrors(post(m, p, "{}"), "VALIDATION_FAILED", "version");
            assertFieldErrors(post(m, p, "{\"version\":\"0\"}"), "VALIDATION_FAILED", "version");
            assertProblem(post(m, p, "{\"version\":3}"), 409, "VERSION_CONFLICT");
            assertProblem(post(m, p, "[]"), 400, "INVALID_REQUEST");
        }
        assertEquals("Y1|2026-04-01|2027-03-31|0|PLANNED|0", yearRow(y));
    }

    // --- AC11: archive ----------------------------------------------------------------------------------------------

    @Test
    void archivingARegularYearWorksAndTheCurrentYearCannotBeArchived() throws Exception {
        Member m = member("SCHOOL_ADMIN");
        String current = db.year(m.schoolId(), "Y2", "2026-04-01", "2027-03-31", true, "ACTIVE");
        String old = db.year(m.schoolId(), "Y1", "2025-04-01", "2026-03-31", false, "ACTIVE");
        assertProblem(post(m, PATH + "/" + current + "/archive", "{\"version\":0}"), 409,
                "ACADEMIC_YEAR_STATE_CONFLICT");
        ExtractableResponse<Response> archived = post(m, PATH + "/" + old + "/archive", "{\"version\":0}");
        assertEquals(200, archived.statusCode(), archived.asString());
        assertEquals("ARCHIVED", archived.jsonPath().getString("status"));
        assertFalse(archived.jsonPath().getBoolean("isCurrent"));
        assertEquals(1, archived.jsonPath().getLong("version"));
        assertEquals(List.of("ACADEMIC_YEAR_ARCHIVED"), auditActions(m.schoolId()));
        assertEquals("ACTIVE", lastAudit(m.schoolId(), "before_json").get("status").asText());
        assertEquals("ARCHIVED", lastAudit(m.schoolId(), "after_json").get("status").asText());
        assertEquals("Y2|2026-04-01|2027-03-31|1|ACTIVE|0", yearRow(current));
    }

    @Test
    void anArchivedYearStopsCountingForOverlap() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String y = id(post(m, PATH, create("Y1", "2026-04-01", "2027-03-31")));
        assertProblem(post(m, PATH, create("Y2", "2026-05-01", "2027-02-01")), 409, "ACADEMIC_YEAR_OVERLAP");
        assertEquals(200, post(m, PATH + "/" + y + "/archive", "{\"version\":0}").statusCode());
        assertEquals(201, post(m, PATH, create("Y2", "2026-05-01", "2027-02-01")).statusCode());
    }

    // --- AC7: cross-tenant ---------------------------------------------------------------------------------------

    @Test
    void foreignYearIdsAreIndistinguishableFromMissingOnes() throws SQLException {
        Member a = member("SCHOOL_ADMIN");
        Member b = member("SCHOOL_ADMIN");
        String foreign = db.year(b.schoolId(), "Theirs", "2026-04-01", "2027-03-31", true, "ACTIVE");
        String missing = "999999999";
        assertIndistinguishableNotFound(get(a, PATH + "/" + foreign), get(a, PATH + "/" + missing));
        assertIndistinguishableNotFound(
                patch(a, PATH + "/" + foreign, "{\"version\":0,\"name\":\"Hijack\"}"),
                patch(a, PATH + "/" + missing, "{\"version\":0,\"name\":\"Hijack\"}"));
        assertIndistinguishableNotFound(post(a, PATH + "/" + foreign + "/current", "{\"version\":0}"),
                post(a, PATH + "/" + missing + "/current", "{\"version\":0}"));
        assertIndistinguishableNotFound(post(a, PATH + "/" + foreign + "/archive", "{\"version\":0}"),
                post(a, PATH + "/" + missing + "/archive", "{\"version\":0}"));
        assertEquals(404, get(a, PATH + "/0").statusCode());
        assertEquals(404, get(a, PATH + "/abc").statusCode());
        assertEquals(404, get(a, PATH + "/01").statusCode());
        assertEquals("Theirs|2026-04-01|2027-03-31|1|ACTIVE|0", yearRow(foreign));
        assertEquals(List.of(), get(a, PATH).jsonPath().getList("items"));
        assertEquals(0, auditRows(a.schoolId()));
        assertEquals(0, auditRows(b.schoolId()));
    }

    @Test
    void thereIsNoHardDelete() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String y = db.year(m.schoolId(), "Y1", "2026-04-01", "2027-03-31", false, "PLANNED");
        ExtractableResponse<Response> response = as(m.user(), m.schoolId()).when().delete(PATH + "/" + y).then()
                .extract();
        assertEquals(405, response.statusCode(), response.asString());
        assertEquals(1, db.count("SELECT COUNT(*) FROM academic_years WHERE id = ?", y));
    }

    // --- AC8: audit and rollback ---------------------------------------------------------------------------------------

    @Test
    void createWritesOneAllowlistedAuditRow() throws Exception {
        Member m = member("SCHOOL_ADMIN");
        String id = id(post(m, PATH, create("2026-27", "2026-04-01", "2027-03-31")));
        assertEquals(1, auditRows(m.schoolId()));
        assertEquals("ACADEMIC_YEAR_CREATED|SUCCESS|ACADEMIC_YEAR|" + id + "|" + m.user().id(),
                lastAuditHeader(m.schoolId()));
        assertNull(lastAudit(m.schoolId(), "before_json"));
        JsonNode after = lastAudit(m.schoolId(), "after_json");
        assertEquals(new TreeSet<>(Set.of("name", "startsOn", "endsOn", "isCurrent", "status")), fieldNames(after));
        assertEquals("PLANNED", after.get("status").asText());
    }

    @Test
    void anAuditFailureRollsSetCurrentBack() throws SQLException {
        QuarkusMock.installMockForType(new FailingAudit(ClientProxy.unwrap(auditEventWriter)),
                AuditEventWriter.class);
        Member m = member("SCHOOL_ADMIN");
        String y1 = db.year(m.schoolId(), "Y1", "2025-04-01", "2026-03-31", true, "ACTIVE");
        String y2 = db.year(m.schoolId(), "Y2", "2026-04-01", "2027-03-31", false, "PLANNED");
        ExtractableResponse<Response> response = post(m, PATH + "/" + y2 + "/current", "{\"version\":0}");
        assertEquals(500, response.statusCode(), response.asString());
        assertEquals("Y1|2025-04-01|2026-03-31|1|ACTIVE|0", yearRow(y1));
        assertEquals("Y2|2026-04-01|2027-03-31|0|PLANNED|0", yearRow(y2));
        assertEquals(0, auditRows(m.schoolId()));
        assertEquals(500, post(m, PATH, create("Y3", "2028-04-01", "2029-03-31")).statusCode());
        assertEquals(2, db.count("SELECT COUNT(*) FROM academic_years WHERE school_id = ?", m.schoolId()));
    }

    private static Set<String> fieldNames(JsonNode node) {
        Set<String> names = new TreeSet<>();
        node.fieldNames().forEachRemaining(names::add);
        return names;
    }

    /** Fails the academic year audit rows after the data change ran. */
    static class FailingAudit extends PanacheAuditEventWriter {

        private final AuditEventWriter real;

        FailingAudit(AuditEventWriter real) {
            super(null);
            this.real = real;
        }

        @Override
        public void append(AuditEvent event) {
            if (event.actionCode().startsWith("ACADEMIC_YEAR_")) {
                throw new IllegalStateException("simulated audit write failure");
            }
            real.append(event);
        }
    }
}
