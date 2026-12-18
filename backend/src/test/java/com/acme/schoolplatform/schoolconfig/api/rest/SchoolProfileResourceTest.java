package com.acme.schoolplatform.schoolconfig.api.rest;

import static io.restassured.RestAssured.given;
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
import io.restassured.specification.RequestSpecification;
import jakarta.inject.Inject;
import java.sql.SQLException;
import java.time.Year;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.TreeSet;
import java.util.logging.Handler;
import java.util.logging.LogRecord;
import java.util.logging.Logger;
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
 * M2-01 / ADR-027: GET and PATCH /api/v1/school/profile end to end, with committed fixtures and
 * database-generated ids. Synthetic data only.
 */
@QuarkusTest
class SchoolProfileResourceTest {

    static final String PATH = "/api/v1/school/profile";
    static final String MERGE_PATCH = "application/merge-patch+json; charset=UTF-8";
    private static final ObjectMapper JSON = new ObjectMapper();
    private static final String PHONE = "+919800000001";
    private static final String EMAIL = "office@school.example.test";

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
        String school = db.school("ACTIVE");
        return memberOf(school, role);
    }

    private Member memberOf(String school, String role) throws SQLException {
        TestUser user = db.user("ACTIVE");
        db.membership(school, user.id(), "ACTIVE", role);
        return new Member(user, school);
    }

    static RequestSpecification as(TestUser user, String schoolId) {
        RequestSpecification spec = given().header("Authorization", "Bearer " + user.token());
        return schoolId == null ? spec : spec.header("X-School-Id", schoolId);
    }

    private static ExtractableResponse<Response> get(Member m) {
        return as(m.user(), m.schoolId()).when().get(PATH).then().extract();
    }

    private static ExtractableResponse<Response> patch(Member m, String body) {
        return as(m.user(), m.schoolId()).contentType(MERGE_PATCH).body(body).when().patch(PATH).then().extract();
    }

    static void assertProblem(ExtractableResponse<Response> response, int status, String code) {
        assertEquals(status, response.statusCode(), response.asString());
        assertEquals("application/problem+json", response.contentType());
        assertEquals(code, response.jsonPath().getString("code"));
        assertEquals(status, response.jsonPath().getInt("status"));
    }

    static void assertFieldErrors(ExtractableResponse<Response> response, String code, String... fields) {
        assertProblem(response, 400, code);
        List<String> actual = response.jsonPath().getList("fieldErrors.field");
        assertEquals(new TreeSet<>(List.of(fields)), new TreeSet<>(actual), response.asString());
    }

    private long version(String school) throws SQLException {
        return Long.parseLong(db.value("SELECT version FROM schools WHERE id = ?", school));
    }

    private long auditRows(String school) throws SQLException {
        return db.count("SELECT COUNT(*) FROM audit_events WHERE school_id = ?", school);
    }

    // --- AC1: every school role reads; ADR-019 denials ------------------------------------------------

    @ParameterizedTest
    @ValueSource(strings = {"SCHOOL_ADMIN", "PRINCIPAL", "TEACHER", "NON_TEACHING_STAFF", "STUDENT", "PARENT"})
    void everySchoolRoleReadsTheProfile(String role) throws SQLException {
        Member m = member(role);
        ExtractableResponse<Response> response = get(m);
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals(Long.parseLong(m.schoolId()), response.jsonPath().getLong("id"));
    }

    @Test
    void platformAdminIsDenied() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        db.platformAdmin(m.user().id());
        assertProblem(get(m), 403, "SCHOOL_ACCESS_DENIED");
        assertProblem(patch(m, "{\"version\":0,\"name\":\"Renamed school\"}"), 403, "SCHOOL_ACCESS_DENIED");
    }

    @Test
    void userOfAnotherSchoolIsDenied() throws SQLException {
        Member a = member("SCHOOL_ADMIN");
        Member b = member("SCHOOL_ADMIN");
        Member crossing = new Member(b.user(), a.schoolId());
        assertProblem(get(crossing), 403, "SCHOOL_ACCESS_DENIED");
        assertProblem(patch(crossing, "{\"version\":0,\"name\":\"Hijacked\"}"), 403, "SCHOOL_ACCESS_DENIED");
        assertEquals(0, version(a.schoolId()));
        assertEquals(0, auditRows(a.schoolId()));
    }

    @Test
    void missingOrMalformedSchoolHeaderIsRejected() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        assertProblem(as(m.user(), null).when().get(PATH).then().extract(), 400, "SCHOOL_CONTEXT_REQUIRED");
        assertProblem(as(m.user(), "abc").when().get(PATH).then().extract(), 403, "SCHOOL_ACCESS_DENIED");
        assertProblem(as(m.user(), "0" + m.schoolId()).when().get(PATH).then().extract(), 403,
                "SCHOOL_ACCESS_DENIED");
        assertProblem(as(m.user(), null).contentType(MERGE_PATCH).body("{\"version\":0}").when().patch(PATH)
                .then().extract(), 400, "SCHOOL_CONTEXT_REQUIRED");
    }

    // --- AC3: contract shape and tenant isolation ---------------------------------------------------

    @Test
    void profileMatchesTheContractAndShowsOnlyTheSelectedSchool() throws Exception {
        Member a = member("TEACHER");
        String other = db.school("ACTIVE", "Other School Name");
        db.update("UPDATE schools SET short_name = 'OTHER', udise_code = '99999999999', contact_email = ?"
                + " WHERE id = ?", "other@school.example.test", other);
        db.update("UPDATE schools SET short_name = 'GVS', board = 'ICSE', management_type = 'PRIVATE_AIDED',"
                + " affiliation_number = 'AFF-1', udise_code = '12345678901', established_year = 1990,"
                + " medium_of_instruction = 'English', contact_phone_e164 = ?, contact_email = ?,"
                + " website_url = 'https://school.example.test' WHERE id = ?", PHONE, EMAIL, a.schoolId());

        ExtractableResponse<Response> response = get(a);
        assertEquals(200, response.statusCode());
        assertEquals("application/json", response.contentType().split(";")[0]);
        JsonNode body = JSON.readTree(response.asString());
        Set<String> keys = new TreeSet<>();
        body.fieldNames().forEachRemaining(keys::add);
        assertEquals(new TreeSet<>(Set.of("id", "code", "codeFinalizedAt", "name", "shortName", "board",
                "managementType", "affiliationNumber", "udiseCode", "establishedYear", "mediumOfInstruction", "contactPhone",
                "contactEmail", "website", "timezone", "defaultLanguage", "status", "version")), keys);
        assertEquals(Long.parseLong(a.schoolId()), body.get("id").asLong());
        assertEquals("GVS", body.get("shortName").asText());
        assertEquals("ICSE", body.get("board").asText());
        assertEquals("PRIVATE_AIDED", body.get("managementType").asText());
        assertEquals("AFF-1", body.get("affiliationNumber").asText());
        assertEquals("12345678901", body.get("udiseCode").asText());
        assertEquals(1990, body.get("establishedYear").asInt());
        assertEquals("English", body.get("mediumOfInstruction").asText());
        assertEquals(PHONE, body.get("contactPhone").asText());
        assertEquals(EMAIL, body.get("contactEmail").asText());
        assertEquals("https://school.example.test", body.get("website").asText());
        assertEquals("Asia/Kolkata", body.get("timezone").asText());
        assertEquals("en", body.get("defaultLanguage").asText());
        assertEquals("ACTIVE", body.get("status").asText());
        assertEquals(0, body.get("version").asLong());
        assertTrue(body.get("codeFinalizedAt").isNull());
        assertFalse(response.asString().contains("Other School Name"));
        assertFalse(response.asString().contains("99999999999"));
        assertFalse(response.asString().contains("other@school"));
    }

    @Test
    void unsetOptionalFieldsAreNull() throws Exception {
        JsonNode body = JSON.readTree(get(member("STUDENT")).asString());
        assertTrue(body.get("shortName").isNull());
        assertTrue(body.get("managementType").isNull());
        assertTrue(body.get("establishedYear").isNull());
        assertEquals("CBSE", body.get("board").asText());
    }

    // --- AC2: who may write ---------------------------------------------------------------------

    @ParameterizedTest
    @ValueSource(strings = {"SCHOOL_ADMIN", "PRINCIPAL"})
    void managersUpdateTheProfile(String role) throws Exception {
        Member m = member(role);
        ExtractableResponse<Response> response = patch(m,
                "{\"version\":0,\"name\":\"Green Valley School\",\"board\":\"STATE_BOARD\",\"establishedYear\":1985,"
                + "\"timezone\":\"Asia/Kathmandu\",\"website\":\"http://gvs.example.test/home\"}");
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals("Green Valley School", response.jsonPath().getString("name"));
        assertEquals("STATE_BOARD", response.jsonPath().getString("board"));
        assertEquals(1985, response.jsonPath().getInt("establishedYear"));
        assertEquals("Asia/Kathmandu", response.jsonPath().getString("timezone"));
        assertEquals(1, response.jsonPath().getLong("version"));
        assertEquals(1, version(m.schoolId()));
        assertEquals("Green Valley School", db.value("SELECT name FROM schools WHERE id = ?", m.schoolId()));
        assertEquals(1, auditRows(m.schoolId()));
        // GET returns what PATCH returned.
        assertEquals(response.asString(), get(m).asString());
    }

    @ParameterizedTest
    @ValueSource(strings = {"TEACHER", "NON_TEACHING_STAFF", "STUDENT", "PARENT"})
    void otherRolesCannotUpdateTheProfile(String role) throws SQLException {
        Member m = member(role);
        String before = db.value("SELECT CONCAT_WS('|', name, version, updated_at) FROM schools WHERE id = ?",
                m.schoolId());
        assertProblem(patch(m, "{\"version\":0,\"name\":\"Renamed by " + role + "\"}"), 403, "PERMISSION_DENIED");
        // Also with an invalid body: the permission is checked before field rules.
        assertProblem(patch(m, "{\"version\":0,\"name\":\"\",\"code\":\"X\"}"), 403, "PERMISSION_DENIED");
        assertEquals(before, db.value("SELECT CONCAT_WS('|', name, version, updated_at) FROM schools WHERE id = ?",
                m.schoolId()));
        assertEquals(0, auditRows(m.schoolId()));
    }

    // --- AC4: read-only and unknown fields --------------------------------------------------------

    @ParameterizedTest
    @ValueSource(strings = {"id", "code", "status", "defaultLanguage", "schoolId"})
    void readOnlyFieldsAreRejected(String field) throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        assertFieldErrors(patch(m, "{\"version\":0,\"" + field + "\":\"x\"}"), "VALIDATION_FAILED", field);
        assertFieldErrors(patch(m, "{\"version\":0,\"" + field + "\":null}"), "VALIDATION_FAILED", field);
        assertEquals(0, version(m.schoolId()));
    }

    @Test
    void readOnlyFieldIsRejectedEvenWithItsCurrentValue() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        assertFieldErrors(patch(m, "{\"version\":0,\"id\":" + m.schoolId() + ",\"defaultLanguage\":\"en\"}"),
                "VALIDATION_FAILED", "id", "defaultLanguage");
    }

    @Test
    void unknownFieldsAreIgnored() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        ExtractableResponse<Response> response = patch(m,
                "{\"version\":0,\"name\":\"Known Field School\",\"logo\":\"x\",\"gradeRange\":{\"from\":1}}");
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals("Known Field School", response.jsonPath().getString("name"));
    }

    // --- AC5: validation ----------------------------------------------------------------------------

    static Stream<Arguments> invalidFields() {
        int nextYear = Year.now(ZoneId.of("Asia/Kolkata")).getValue() + 1;
        return Stream.of(
                Arguments.of("\"timezone\":\"+05:30\"", "timezone"),
                Arguments.of("\"timezone\":\"UTC+5\"", "timezone"),
                Arguments.of("\"timezone\":\"GMT+5\"", "timezone"),
                Arguments.of("\"timezone\":\"Etc/GMT-5\"", "timezone"),
                Arguments.of("\"timezone\":\"asia/kolkata\"", "timezone"),
                Arguments.of("\"timezone\":\"ASIA/KOLKATA\"", "timezone"),
                Arguments.of("\"timezone\":\"Asia/Kolkata \"", "timezone"),
                Arguments.of("\"timezone\":\"Mars/Olympus\"", "timezone"),
                Arguments.of("\"timezone\":\"\"", "timezone"),
                Arguments.of("\"udiseCode\":\"1234567890\"", "udiseCode"),
                Arguments.of("\"udiseCode\":\"123456789012\"", "udiseCode"),
                Arguments.of("\"udiseCode\":\"1234567890a\"", "udiseCode"),
                Arguments.of("\"udiseCode\":\"\u0661\u0662\u0663\u0664\u0665\u0666\u0667\u0668\u0669\u0660\u0661\"",
                        "udiseCode"),
                Arguments.of("\"contactPhone\":\"9876543210\"", "contactPhone"),
                Arguments.of("\"contactPhone\":\"+0123456789\"", "contactPhone"),
                Arguments.of("\"contactPhone\":\"+91 9876543210\"", "contactPhone"),
                Arguments.of("\"contactPhone\":\"+1234567\"", "contactPhone"),
                Arguments.of("\"contactEmail\":\"not-an-email\"", "contactEmail"),
                Arguments.of("\"contactEmail\":\"a b@example.test\"", "contactEmail"),
                Arguments.of("\"website\":\"ftp://school.example.test\"", "website"),
                Arguments.of("\"website\":\"javascript:alert(1)\"", "website"),
                Arguments.of("\"website\":\"https://\"", "website"),
                Arguments.of("\"website\":\"HTTPS://school.example.test\"", "website"),
                Arguments.of("\"website\":\"https://sch\u00f6ol.example.test\"", "website"),
                Arguments.of("\"establishedYear\":1799", "establishedYear"),
                Arguments.of("\"establishedYear\":" + nextYear, "establishedYear"),
                Arguments.of("\"establishedYear\":2000.5", "establishedYear"),
                Arguments.of("\"establishedYear\":\"2000\"", "establishedYear"),
                Arguments.of("\"establishedYear\":99999999999999999999", "establishedYear"),
                Arguments.of("\"establishedYear\":\"\"", "establishedYear"),
                Arguments.of("\"name\":\"A\"", "name"),
                Arguments.of("\"name\":\" Leading Space\"", "name"),
                Arguments.of("\"name\":\"Trailing Space \"", "name"),
                Arguments.of("\"name\":\"   \"", "name"),
                Arguments.of("\"name\":\"Bell\\u0007School\"", "name"),
                Arguments.of("\"name\":\"Tab\\tSchool\"", "name"),
                Arguments.of("\"name\":\"" + "N".repeat(201) + "\"", "name"),
                Arguments.of("\"name\":\"\"", "name"),
                Arguments.of("\"name\":42", "name"),
                Arguments.of("\"name\":null", "name"),
                Arguments.of("\"shortName\":\"   \"", "shortName"),
                Arguments.of("\"shortName\":\"" + "S".repeat(41) + "\"", "shortName"),
                Arguments.of("\"shortName\":null", "shortName"),
                Arguments.of("\"mediumOfInstruction\":\"\\n\"", "mediumOfInstruction"),
                Arguments.of("\"affiliationNumber\":\"AFF\u00e9\"", "affiliationNumber"),
                Arguments.of("\"affiliationNumber\":\"" + "1".repeat(31) + "\"", "affiliationNumber"),
                Arguments.of("\"board\":\"cbse\"", "board"),
                Arguments.of("\"board\":\"CBSE \"", "board"),
                Arguments.of("\"board\":\"NIOS\"", "board"),
                Arguments.of("\"board\":\"\"", "board"),
                Arguments.of("\"managementType\":\"private_unaided\"", "managementType"),
                Arguments.of("\"managementType\":\"\"", "managementType"),
                Arguments.of("\"managementType\":null", "managementType"),
                Arguments.of("\"version\":null", "version"),
                Arguments.of("\"version\":\"0\"", "version"));
    }

    @ParameterizedTest
    @MethodSource("invalidFields")
    void invalidFieldIsRejectedWithItsName(String fragment, String field) throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String body = fragment.startsWith("\"version\"") ? "{" + fragment + "}" : "{\"version\":0," + fragment + "}";
        assertFieldErrors(patch(m, body), "VALIDATION_FAILED", field);
        assertEquals(0, version(m.schoolId()));
        assertEquals(0, auditRows(m.schoolId()));
    }

    @Test
    void everyInvalidFieldIsReportedAtOnce() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        assertFieldErrors(patch(m, "{\"version\":0,\"udiseCode\":\"1\",\"contactPhone\":\"1\",\"timezone\":\"x\","
                + "\"code\":\"X\",\"name\":null}"),
                "VALIDATION_FAILED", "udiseCode", "contactPhone", "timezone", "code", "name");
    }

    @Test
    void missingVersionIsAFieldError() throws SQLException {
        assertFieldErrors(patch(member("SCHOOL_ADMIN"), "{\"name\":\"No Version School\"}"), "VALIDATION_FAILED",
                "version");
    }

    @Test
    void fieldErrorsNeverEchoTheValue() throws SQLException {
        ExtractableResponse<Response> response = patch(member("SCHOOL_ADMIN"),
                "{\"version\":0,\"contactPhone\":\"98-SECRET-99\",\"contactEmail\":\"secret-at-example\"}");
        assertFieldErrors(response, "VALIDATION_FAILED", "contactPhone", "contactEmail");
        assertFalse(response.asString().contains("SECRET"));
        assertFalse(response.asString().contains("secret-at-example"));
    }

    @ParameterizedTest
    @ValueSource(strings = {"{\"version\":0,", "[1,2]", "\"text\"", "null", "", "{\"version\":0}}"})
    void malformedOrNonObjectBodyIsInvalidRequest(String body) throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        ExtractableResponse<Response> response = patch(m, body);
        assertProblem(response, 400, "INVALID_REQUEST");
        assertNull(response.jsonPath().get("fieldErrors"));
    }

    @Test
    void invalidUtf8IsInvalidRequest() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        byte[] body = {'{', '"', 'n', 'a', 'm', 'e', '"', ':', '"', (byte) 0xC3, '"', '}'};
        assertProblem(as(m.user(), m.schoolId()).contentType(MERGE_PATCH).body(body).when().patch(PATH).then()
                .extract(), 400, "INVALID_REQUEST");
    }

    @ParameterizedTest
    @ValueSource(strings = {"application/json", "text/plain", "application/xml", "application/merge-patch+xml"})
    void otherContentTypesAreUnsupportedMediaType(String contentType) throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        ExtractableResponse<Response> response = as(m.user(), m.schoolId()).contentType(contentType)
                .body("{\"version\":0,\"name\":\"Changed Name\"}").when().patch(PATH).then().extract();
        assertProblem(response, 415, "UNSUPPORTED_MEDIA_TYPE");
        assertEquals(0, get(m).jsonPath().getInt("version"));
        assertEquals(0, auditRows(m.schoolId()));
    }

    @Test
    void acceptedValuesAtTheBoundaries() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        int thisYear = Year.now(ZoneId.of("Asia/Kolkata")).getValue();
        ExtractableResponse<Response> response = patch(m, "{\"version\":0,\"name\":\"AB\",\"establishedYear\":1800,"
                + "\"udiseCode\":\"01234567890\",\"contactPhone\":\"+12345678\",\"timezone\":\"UTC\","
                + "\"website\":\"https://x.example.test\",\"managementType\":\"CENTRAL_GOVERNMENT\","
                + "\"shortName\":\"\u0917\u094d\u0930\u0940\u0928 \u0935\u0948\u0932\u0940\"}");
        assertEquals(200, response.statusCode(), response.asString());
        response = patch(m, "{\"version\":1,\"name\":\"" + "N".repeat(200) + "\",\"establishedYear\":" + thisYear
                + "}");
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals(2, response.jsonPath().getLong("version"));
    }

    // --- clearing --------------------------------------------------------------------------------------

    @Test
    void emptyStringClearsAnOptionalTextField() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        db.update("UPDATE schools SET short_name = 'GVS', contact_phone_e164 = ?, website_url = 'https://a.test'"
                + " WHERE id = ?", PHONE, m.schoolId());
        ExtractableResponse<Response> response = patch(m,
                "{\"version\":0,\"shortName\":\"\",\"contactPhone\":\"\",\"website\":\"\"}");
        assertEquals(200, response.statusCode(), response.asString());
        assertNull(response.jsonPath().get("shortName"));
        assertNull(response.jsonPath().get("contactPhone"));
        assertNull(response.jsonPath().get("website"));
        assertNull(db.value("SELECT short_name FROM schools WHERE id = ?", m.schoolId()));
        assertNull(db.value("SELECT contact_phone_e164 FROM schools WHERE id = ?", m.schoolId()));
    }

    // --- AC6: optimistic locking ------------------------------------------------------------------------

    @Test
    void staleVersionIsAConflictAndChangesNothing() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        assertEquals(200, patch(m, "{\"version\":0,\"name\":\"First Rename\"}").statusCode());
        assertProblem(patch(m, "{\"version\":0,\"name\":\"Second Rename\"}"), 409, "VERSION_CONFLICT");
        assertProblem(patch(m, "{\"version\":7,\"name\":\"Future Rename\"}"), 409, "VERSION_CONFLICT");
        assertEquals("First Rename", db.value("SELECT name FROM schools WHERE id = ?", m.schoolId()));
        assertEquals(1, version(m.schoolId()));
        assertEquals(1, auditRows(m.schoolId()));
    }

    @Test
    void patchThatChangesNothingKeepsTheVersionAndWritesNoAudit() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        String name = db.value("SELECT name FROM schools WHERE id = ?", m.schoolId());
        ExtractableResponse<Response> response = patch(m, "{\"version\":0,\"name\":\"" + name + "\"}");
        assertEquals(200, response.statusCode());
        assertEquals(0, response.jsonPath().getLong("version"));
        assertEquals(0, auditRows(m.schoolId()));
    }

    // --- AC11: audit ----------------------------------------------------------------------------------

    @Test
    void successfulUpdateWritesOneAllowlistedAuditRowWithoutContactValues() throws Exception {
        Member m = member("PRINCIPAL");
        String oldName = db.value("SELECT name FROM schools WHERE id = ?", m.schoolId());
        assertEquals(200, patch(m, "{\"version\":0,\"name\":\"Audited School\",\"contactPhone\":\"" + PHONE
                + "\",\"contactEmail\":\"" + EMAIL + "\"}").statusCode());

        assertEquals(1, auditRows(m.schoolId()));
        assertEquals("SCHOOL_PROFILE_UPDATED|SUCCESS|SCHOOL|" + m.schoolId() + "|" + m.user().id(),
                db.value("SELECT CONCAT_WS('|', action_code, outcome, entity_type, entity_id, actor_user_id)"
                        + " FROM audit_events WHERE school_id = ?", m.schoolId()));
        JsonNode before = JSON.readTree(db.value("SELECT before_json FROM audit_events WHERE school_id = ?",
                m.schoolId()));
        JsonNode after = JSON.readTree(db.value("SELECT after_json FROM audit_events WHERE school_id = ?",
                m.schoolId()));
        assertEquals(oldName, before.get("name").asText());
        assertEquals("Audited School", after.get("name").asText());
        assertEquals(List.of("contactEmail", "contactPhone"),
                JSON.convertValue(after.get("changedNameOnlyFields"), List.class));
        assertFalse(before.has("contactPhone"));
        assertFalse(after.has("contactPhone"));
        assertFalse(after.has("contactEmail"));
        String raw = db.value("SELECT CONCAT(COALESCE(before_json, ''), after_json) FROM audit_events"
                + " WHERE school_id = ?", m.schoolId());
        assertFalse(raw.contains(PHONE), raw);
        assertFalse(raw.contains(EMAIL), raw);
        // Only changed fields are written.
        assertFalse(after.has("timezone"));
    }

    @Test
    void contactValuesNeverReachTheLogs() throws Exception {
        Member m = member("SCHOOL_ADMIN");
        List<String> messages = new ArrayList<>();
        Handler capture = new Handler() {
            @Override
            public void publish(LogRecord record) {
                synchronized (messages) {
                    messages.add(String.valueOf(record.getMessage()) + " " + java.util.Arrays.toString(
                            record.getParameters()) + " " + String.valueOf(record.getThrown()));
                }
            }

            @Override
            public void flush() {
            }

            @Override
            public void close() {
            }
        };
        Logger root = Logger.getLogger("");
        root.addHandler(capture);
        try {
            patch(m, "{\"version\":0,\"contactPhone\":\"" + PHONE + "\",\"contactEmail\":\"" + EMAIL + "\"}");
            patch(m, "{\"version\":0,\"contactPhone\":\"" + PHONE + "\"}"); // stale: 409
            patch(m, "{\"version\":1,\"contactPhone\":\"+91 98000\",\"contactEmail\":\"x" + EMAIL + " \"}");
        } finally {
            root.removeHandler(capture);
        }
        synchronized (messages) {
            assertFalse(messages.isEmpty(), "the log capture saw nothing; the check would be vacuous");
            for (Iterator<String> it = messages.iterator(); it.hasNext();) {
                String message = it.next();
                assertFalse(message.contains(PHONE) || message.contains("98000") || message.contains(EMAIL),
                        message);
            }
        }
    }

    // --- AC12: /me shows the new name ---------------------------------------------------------------

    @Test
    void meShowsTheNewSchoolNameAfterARename() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        assertEquals(200, patch(m, "{\"version\":0,\"name\":\"Renamed For Me\"}").statusCode());
        ExtractableResponse<Response> me = as(m.user(), null).when().get("/api/v1/me").then().extract();
        assertEquals(200, me.statusCode());
        assertEquals("Renamed For Me", me.jsonPath().getString("memberships[0].schoolName"));
    }
}
