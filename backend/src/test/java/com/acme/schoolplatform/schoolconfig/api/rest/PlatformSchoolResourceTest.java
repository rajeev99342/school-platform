package com.acme.schoolplatform.schoolconfig.api.rest;

import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.MERGE_PATCH;
import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.as;
import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.assertFieldErrors;
import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.assertProblem;
import static io.restassured.RestAssured.given;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.acme.schoolplatform.auditprivacy.domain.AuditEvent;
import com.acme.schoolplatform.auditprivacy.domain.AuditEventWriter;
import com.acme.schoolplatform.auditprivacy.infrastructure.persistence.PanacheAuditEventWriter;
import com.acme.schoolplatform.identity.application.ResolvePlatformAccess;
import com.acme.schoolplatform.schoolconfig.application.TemporarySchoolCodes;
import com.acme.schoolplatform.schoolconfig.domain.Campus;
import com.acme.schoolplatform.schoolconfig.domain.CampusRepository;
import com.acme.schoolplatform.schoolconfig.domain.CampusStatus;
import com.acme.schoolplatform.schoolconfig.infrastructure.persistence.PanacheCampusRepository;
import com.acme.schoolplatform.shared.auth.PlatformAccess;
import com.acme.schoolplatform.shared.auth.PlatformAccessResolver;
import com.acme.schoolplatform.shared.auth.PlatformPermission;
import com.acme.schoolplatform.shared.persistence.PageResult;
import com.acme.schoolplatform.testsupport.TenantRows;
import com.acme.schoolplatform.testsupport.TenantRows.TestUser;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ObjectNode;
import io.quarkus.arc.ClientProxy;
import io.quarkus.test.junit.QuarkusMock;
import io.quarkus.test.junit.QuarkusTest;
import io.restassured.response.ExtractableResponse;
import io.restassured.response.Response;
import io.restassured.specification.RequestSpecification;
import jakarta.inject.Inject;
import java.sql.SQLException;
import java.time.Duration;
import java.time.Instant;
import java.time.Year;
import java.time.ZoneId;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Deque;
import java.util.EnumSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.TreeSet;
import java.util.concurrent.atomic.AtomicLong;
import java.util.function.Consumer;
import java.util.regex.Pattern;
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
 * M2-01a / ADR-028: the platform school operations end to end, with committed fixtures and
 * database-generated ids. Synthetic data only.
 */
@QuarkusTest
class PlatformSchoolResourceTest {

    static final String PATH = "/api/v1/platform/schools";
    private static final String JSON_UTF8 = "application/json; charset=UTF-8";
    private static final ObjectMapper JSON = new ObjectMapper();
    private static final String PHONE = "+919800000002";
    private static final String EMAIL = "office@platform-school.example.test";
    private static final Pattern TEMPORARY_CODE = Pattern.compile("^TMP-[23456789ABCDEFGHJKLMNPQRSTUVWXYZ]{8}$");
    private static final AtomicLong SEQ = new AtomicLong();

    private static final Set<String> PROFILE_KEYS = Set.of("id", "code", "codeFinalizedAt", "name", "shortName",
            "board", "managementType", "affiliationNumber", "udiseCode", "establishedYear", "mediumOfInstruction",
            "contactPhone", "contactEmail", "website", "timezone", "defaultLanguage", "status", "version");
    private static final Set<String> CAMPUS_KEYS = Set.of("id", "code", "name", "address", "isDefault", "status",
            "version");

    @Inject
    DataSource dataSource;

    @Inject
    CampusRepository campusRepository;

    @Inject
    PlatformAccessResolver platformAccessResolver;

    @Inject
    AuditEventWriter auditEventWriter;

    private TenantRows db;
    private TestUser admin;

    @BeforeEach
    void setUp() throws SQLException {
        db = new TenantRows(dataSource);
        admin = db.user("ACTIVE");
        db.platformAdmin(admin.id());
    }

    @AfterEach
    void tearDown() throws SQLException {
        db.cleanUp();
    }

    // --- helpers ------------------------------------------------------------------------------------

    private static String uniqueName() {
        return "Platform School " + SEQ.incrementAndGet() + "-" + System.nanoTime();
    }

    private static ObjectNode validCreate(String name) {
        ObjectNode body = JSON.createObjectNode();
        body.put("name", name);
        body.put("shortName", "PSS");
        body.put("contactPhone", PHONE);
        ObjectNode address = body.putObject("address");
        address.put("line1", "12 MG Road");
        address.put("city", "Bengaluru");
        address.put("state", "KA");
        address.put("pinCode", "560001");
        return body;
    }

    private static String createBody(Consumer<ObjectNode> change) {
        ObjectNode body = validCreate(uniqueName());
        change.accept(body);
        return body.toString();
    }

    private static RequestSpecification asAdmin(TestUser user) {
        return given().header("Authorization", "Bearer " + user.token());
    }

    private ExtractableResponse<Response> create(TestUser user, String body) {
        ExtractableResponse<Response> response = asAdmin(user).contentType(JSON_UTF8).body(body).when().post(PATH)
                .then().extract();
        if (response.statusCode() == 201) {
            db.track(response.jsonPath().getString("profile.id"));
        }
        return response;
    }

    /** Creates a school through the API and returns its id. */
    private String createSchool() {
        ExtractableResponse<Response> response = create(admin, validCreate(uniqueName()).toString());
        assertEquals(201, response.statusCode(), response.asString());
        return response.jsonPath().getString("profile.id");
    }

    private static ExtractableResponse<Response> get(TestUser user, Object id) {
        return asAdmin(user).when().get(PATH + "/" + id).then().extract();
    }

    private static ExtractableResponse<Response> list(TestUser user, String query) {
        return asAdmin(user).when().get(PATH + (query == null ? "" : "?" + query)).then().extract();
    }

    private static ExtractableResponse<Response> patch(TestUser user, Object id, String body) {
        return asAdmin(user).contentType(MERGE_PATCH).body(body).when().patch(PATH + "/" + id).then().extract();
    }

    private static ExtractableResponse<Response> patchCampus(TestUser user, Object id, String body) {
        return asAdmin(user).contentType(MERGE_PATCH).body(body).when().patch(PATH + "/" + id + "/default-campus")
                .then().extract();
    }

    private long schoolVersion(String school) throws SQLException {
        return Long.parseLong(db.value("SELECT version FROM schools WHERE id = ?", school));
    }

    private long campusVersion(String school) throws SQLException {
        return Long.parseLong(db.value("SELECT version FROM campuses WHERE school_id = ? AND is_default", school));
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

    private long schoolsNamed(String name) throws SQLException {
        return db.count("SELECT COUNT(*) FROM schools WHERE name = ?", name);
    }

    private static Set<String> keys(JsonNode node) {
        Set<String> keys = new TreeSet<>();
        node.fieldNames().forEachRemaining(keys::add);
        return keys;
    }

    // --- AC1, AC10: create -------------------------------------------------------------------------

    @Test
    void createMakesTheSchoolAndItsDefaultCampusWithAuditRows() throws Exception {
        String name = uniqueName();
        ObjectNode body = validCreate(name);
        body.put("contactEmail", EMAIL);
        body.with("address").put("line2", "Near the park");
        ExtractableResponse<Response> response = create(admin, body.toString());
        assertEquals(201, response.statusCode(), response.asString());
        assertEquals("application/json", response.contentType().split(";")[0]);

        JsonNode school = JSON.readTree(response.asString());
        assertEquals(new TreeSet<>(Set.of("profile", "defaultCampus", "createdAt")), keys(school));
        JsonNode profile = school.get("profile");
        String id = profile.get("id").asText();
        assertEquals(new TreeSet<>(PROFILE_KEYS), keys(profile));
        assertTrue(TEMPORARY_CODE.matcher(profile.get("code").asText()).matches(), profile.get("code").asText());
        // ADR-029: a new school's temporary code is not finalized.
        assertTrue(profile.get("codeFinalizedAt").isNull());
        assertEquals(name, profile.get("name").asText());
        assertEquals("PSS", profile.get("shortName").asText());
        assertEquals("CBSE", profile.get("board").asText());
        assertEquals("Asia/Kolkata", profile.get("timezone").asText());
        assertEquals("en", profile.get("defaultLanguage").asText());
        assertEquals("ACTIVE", profile.get("status").asText());
        assertEquals(PHONE, profile.get("contactPhone").asText());
        assertEquals(EMAIL, profile.get("contactEmail").asText());
        assertTrue(profile.get("managementType").isNull());
        assertEquals(0, profile.get("version").asLong());

        JsonNode campus = school.get("defaultCampus");
        assertEquals(new TreeSet<>(CAMPUS_KEYS), keys(campus));
        assertEquals("MAIN", campus.get("code").asText());
        assertEquals("Main campus", campus.get("name").asText());
        assertTrue(campus.get("isDefault").asBoolean());
        assertEquals("ACTIVE", campus.get("status").asText());
        assertEquals("12 MG Road", campus.at("/address/line1").asText());
        assertEquals("Near the park", campus.at("/address/line2").asText());
        assertEquals("Bengaluru", campus.at("/address/city").asText());
        assertEquals("KA", campus.at("/address/state").asText());
        assertEquals("560001", campus.at("/address/pinCode").asText());
        assertTrue(campus.at("/address/district").isNull());
        Instant createdAt = Instant.parse(school.get("createdAt").asText());
        assertTrue(Duration.between(createdAt, Instant.now()).abs().toMinutes() < 5, createdAt.toString());

        // Stored rows.
        assertEquals("ACTIVE|en|CBSE|Asia/Kolkata", db.value(
                "SELECT CONCAT_WS('|', status, default_language, board, timezone) FROM schools WHERE id = ?", id));
        assertEquals(1, db.count("SELECT COUNT(*) FROM campuses WHERE school_id = ?", id));
        assertEquals("MAIN|1|ACTIVE", db.value("SELECT CONCAT_WS('|', code, is_default, status) FROM campuses"
                + " WHERE school_id = ?", id));

        // AC10: two audit rows in the new school, by the platform admin, no contact values.
        assertEquals(List.of("SCHOOL_CREATED", "CAMPUS_CREATED"), auditActions(id));
        assertEquals(2, db.count("SELECT COUNT(*) FROM audit_events WHERE school_id = ? AND actor_user_id = ?"
                + " AND outcome = 'SUCCESS'", id, admin.id()));
        assertEquals("SCHOOL|" + id, db.value("SELECT CONCAT_WS('|', entity_type, entity_id) FROM audit_events"
                + " WHERE school_id = ? AND action_code = 'SCHOOL_CREATED'", id));
        assertEquals("CAMPUS|" + campus.get("id").asText(), db.value("SELECT CONCAT_WS('|', entity_type, entity_id)"
                + " FROM audit_events WHERE school_id = ? AND action_code = 'CAMPUS_CREATED'", id));
        JsonNode created = JSON.readTree(db.value("SELECT after_json FROM audit_events WHERE school_id = ?"
                + " AND action_code = 'SCHOOL_CREATED'", id));
        assertEquals(name, created.get("name").asText());
        assertEquals(profile.get("code").asText(), created.get("code").asText());
        assertEquals("ACTIVE", created.get("status").asText());
        assertEquals(List.of("contactEmail", "contactPhone"),
                JSON.convertValue(created.get("changedNameOnlyFields"), List.class));
        assertNull(db.value("SELECT before_json FROM audit_events WHERE school_id = ? AND action_code ="
                + " 'SCHOOL_CREATED'", id));
        String raw = db.value("SELECT GROUP_CONCAT(after_json) FROM audit_events WHERE school_id = ?", id);
        assertFalse(raw.contains(PHONE), raw);
        assertFalse(raw.contains(EMAIL), raw);

        // GET returns what POST returned.
        assertEquals(school, JSON.readTree(get(admin, id).asString()));
    }

    @Test
    void createStoresEveryOptionalField() throws Exception {
        int thisYear = Year.now(ZoneId.of("Asia/Kolkata")).getValue();
        String body = createBody(b -> {
            b.put("board", "ICSE");
            b.put("managementType", "PRIVATE_AIDED");
            b.put("affiliationNumber", "AFF-77");
            b.put("udiseCode", "12345678901");
            b.put("establishedYear", thisYear);
            b.put("mediumOfInstruction", "English");
            b.put("contactEmail", EMAIL);
            b.put("website", "https://platform-school.example.test");
            b.put("timezone", "Asia/Kathmandu");
            b.with("address").put("district", "Bengaluru Urban");
            b.with("address").put("mapUrl", "https://maps.example.test/x");
            b.put("logo", "ignored unknown field");
        });
        ExtractableResponse<Response> response = create(admin, body);
        assertEquals(201, response.statusCode(), response.asString());
        JsonNode p = JSON.readTree(response.asString()).get("profile");
        assertEquals("ICSE", p.get("board").asText());
        assertEquals("PRIVATE_AIDED", p.get("managementType").asText());
        assertEquals("AFF-77", p.get("affiliationNumber").asText());
        assertEquals("12345678901", p.get("udiseCode").asText());
        assertEquals(thisYear, p.get("establishedYear").asInt());
        assertEquals("English", p.get("mediumOfInstruction").asText());
        assertEquals("https://platform-school.example.test", p.get("website").asText());
        assertEquals("Asia/Kathmandu", p.get("timezone").asText());
        assertEquals("Bengaluru Urban", response.jsonPath().getString("defaultCampus.address.district"));
        assertEquals("https://maps.example.test/x", response.jsonPath().getString("defaultCampus.address.mapUrl"));
    }

    @Test
    void emptyStringLeavesAnOptionalProfileTextFieldUnset() {
        ExtractableResponse<Response> response = create(admin, createBody(b -> {
            b.put("website", "");
            b.put("affiliationNumber", "");
            b.put("contactEmail", "");
            b.put("mediumOfInstruction", "");
        }));
        assertEquals(201, response.statusCode(), response.asString());
        assertNull(response.jsonPath().get("profile.website"));
        assertNull(response.jsonPath().get("profile.affiliationNumber"));
        assertNull(response.jsonPath().get("profile.contactEmail"));
    }

    @Test
    void missingRequiredFieldsAreAllReported() {
        assertFieldErrors(create(admin, "{\"address\":{}}"), "VALIDATION_FAILED", "name", "shortName",
                "contactPhone", "address.line1", "address.city", "address.state", "address.pinCode");
        assertFieldErrors(create(admin, "{\"name\":\"No Address School\",\"shortName\":\"NA\",\"contactPhone\":\""
                + PHONE + "\"}"), "VALIDATION_FAILED", "address");
        assertFieldErrors(create(admin, createBody(b -> {
            b.put("shortName", "");
            b.put("contactPhone", "");
        })), "VALIDATION_FAILED", "shortName", "contactPhone");
    }

    @ParameterizedTest
    @ValueSource(strings = {"id", "code", "status", "defaultLanguage", "schoolId"})
    void readOnlyFieldsAreRejectedOnCreate(String field) throws SQLException {
        String name = uniqueName();
        ObjectNode body = validCreate(name);
        body.put(field, "x");
        assertFieldErrors(create(admin, body.toString()), "VALIDATION_FAILED", field);
        body.putNull(field);
        assertFieldErrors(create(admin, body.toString()), "VALIDATION_FAILED", field);
        assertEquals(0, schoolsNamed(name));
    }

    static Stream<Arguments> invalidCreateFields() {
        int nextYear = Year.now(ZoneId.of("Asia/Kolkata")).getValue() + 1;
        return Stream.of(
                Arguments.of("name", "\"A\"", "name"),
                Arguments.of("name", "\" Leading\"", "name"),
                Arguments.of("name", "null", "name"),
                Arguments.of("name", "42", "name"),
                Arguments.of("shortName", "\"   \"", "shortName"),
                Arguments.of("shortName", "\"" + "S".repeat(41) + "\"", "shortName"),
                Arguments.of("board", "\"cbse\"", "board"),
                Arguments.of("board", "null", "board"),
                Arguments.of("board", "\"\"", "board"),
                Arguments.of("managementType", "\"private_aided\"", "managementType"),
                Arguments.of("affiliationNumber", "\"AFFé\"", "affiliationNumber"),
                Arguments.of("udiseCode", "\"1234567890\"", "udiseCode"),
                Arguments.of("establishedYear", "1799", "establishedYear"),
                Arguments.of("establishedYear", String.valueOf(nextYear), "establishedYear"),
                Arguments.of("establishedYear", "\"2000\"", "establishedYear"),
                Arguments.of("contactPhone", "\"9876543210\"", "contactPhone"),
                Arguments.of("contactPhone", "null", "contactPhone"),
                Arguments.of("contactEmail", "\"not-an-email\"", "contactEmail"),
                Arguments.of("website", "\"ftp://school.example.test\"", "website"),
                Arguments.of("website", "null", "website"),
                Arguments.of("timezone", "\"+05:30\"", "timezone"),
                Arguments.of("timezone", "\"asia/kolkata\"", "timezone"),
                Arguments.of("timezone", "\"\"", "timezone"),
                Arguments.of("address", "null", "address"),
                Arguments.of("address", "\"12 MG Road\"", "address"),
                Arguments.of("address.line1", "\"\"", "address.line1"),
                Arguments.of("address.line1", "null", "address.line1"),
                Arguments.of("address.line2", "\"\"", "address.line2"),
                Arguments.of("address.line2", "null", "address.line2"),
                Arguments.of("address.line2", "\"   \"", "address.line2"),
                Arguments.of("address.city", "\"" + "C".repeat(101) + "\"", "address.city"),
                Arguments.of("address.state", "\"ka\"", "address.state"),
                Arguments.of("address.state", "\"OR\"", "address.state"),
                Arguments.of("address.pinCode", "\"056000\"", "address.pinCode"),
                Arguments.of("address.mapUrl", "\"http://maps.example.test\"", "address.mapUrl"));
    }

    @ParameterizedTest
    @MethodSource("invalidCreateFields")
    void invalidCreateFieldIsRejectedWithItsName(String field, String json, String errorField) throws Exception {
        String name = uniqueName();
        ObjectNode body = validCreate(name);
        JsonNode value = JSON.readTree(json);
        if (field.startsWith("address.")) {
            body.with("address").set(field.substring("address.".length()), value);
        } else {
            body.set(field, value);
        }
        if (field.equals("name")) {
            name = null;
        }
        assertFieldErrors(create(admin, body.toString()), "VALIDATION_FAILED", errorField);
        if (name != null) {
            assertEquals(0, schoolsNamed(name));
        }
        assertEquals(0, db.count("SELECT COUNT(*) FROM audit_events WHERE actor_user_id = ?", admin.id()));
    }

    @ParameterizedTest
    @ValueSource(strings = {"{\"name\":", "[1]", "\"text\"", "null", ""})
    void malformedCreateBodyIsInvalidRequest(String body) {
        assertProblem(create(admin, body), 400, "INVALID_REQUEST");
    }

    @ParameterizedTest
    @ValueSource(strings = {"text/plain", "application/merge-patch+json", "application/xml"})
    void createNeedsApplicationJson(String contentType) throws SQLException {
        String name = uniqueName();
        assertProblem(asAdmin(admin).contentType(contentType).body(validCreate(name).toString()).when().post(PATH)
                .then().extract(), 415, "UNSUPPORTED_MEDIA_TYPE");
        assertEquals(0, schoolsNamed(name));
    }

    // --- AC2: rollback -------------------------------------------------------------------------------

    @Test
    void aFailureAfterTheSchoolInsertCreatesNothing() throws SQLException {
        CampusRepository real = ClientProxy.unwrap(campusRepository);
        QuarkusMock.installMockForType(new FailingCampusInsert(real), CampusRepository.class);
        String name = uniqueName();
        long schoolsBefore = db.count("SELECT COUNT(*) FROM schools");
        ExtractableResponse<Response> response = create(admin, validCreate(name).toString());
        assertEquals(500, response.statusCode(), response.asString());
        assertEquals(0, schoolsNamed(name));
        assertEquals(schoolsBefore, db.count("SELECT COUNT(*) FROM schools"));
        assertEquals(0, db.count("SELECT COUNT(*) FROM audit_events WHERE actor_user_id = ?", admin.id()));
    }

    @Test
    void aFailureAfterTheSchoolCreatedAuditRowCreatesNothing() throws SQLException {
        FailingCampusCreatedAudit failing = new FailingCampusCreatedAudit(ClientProxy.unwrap(auditEventWriter));
        QuarkusMock.installMockForType(failing, AuditEventWriter.class);
        String name = uniqueName();
        long schoolsBefore = db.count("SELECT COUNT(*) FROM schools");
        long campusesBefore = db.count("SELECT COUNT(*) FROM campuses");
        long auditBefore = db.count("SELECT COUNT(*) FROM audit_events");
        ExtractableResponse<Response> response = create(admin, validCreate(name).toString());
        assertEquals(500, response.statusCode(), response.asString());
        assertEquals(List.of("SCHOOL_CREATED", "CAMPUS_CREATED"), failing.seen,
                "the SCHOOL_CREATED row was written before the failure");
        assertEquals(0, schoolsNamed(name));
        assertEquals(schoolsBefore, db.count("SELECT COUNT(*) FROM schools"));
        assertEquals(campusesBefore, db.count("SELECT COUNT(*) FROM campuses"));
        assertEquals(auditBefore, db.count("SELECT COUNT(*) FROM audit_events"));
        assertEquals(0, db.count("SELECT COUNT(*) FROM audit_events WHERE actor_user_id = ?", admin.id()));
    }

    /** Writes every audit row through the real writer, but fails CAMPUS_CREATED (after SCHOOL_CREATED). */
    static class FailingCampusCreatedAudit extends PanacheAuditEventWriter {

        private final AuditEventWriter real;
        final List<String> seen = new ArrayList<>();

        FailingCampusCreatedAudit(AuditEventWriter real) {
            super(null);
            this.real = real;
        }

        @Override
        public void append(AuditEvent event) {
            seen.add(event.actionCode());
            if ("CAMPUS_CREATED".equals(event.actionCode())) {
                throw new IllegalStateException("simulated audit write failure");
            }
            real.append(event);
        }
    }

    /** Delegates to the real repository but fails every insert, after the school row was written. */
    static class FailingCampusInsert extends PanacheCampusRepository {

        private final CampusRepository real;

        FailingCampusInsert(CampusRepository real) {
            this.real = real;
        }

        @Override
        public Campus insert(Campus campus) {
            throw new IllegalStateException("simulated campus insert failure");
        }

        @Override
        public PageResult<Campus> list(Long schoolId, CampusStatus status, int page, int size) {
            return real.list(schoolId, status, page, size);
        }

        @Override
        public Optional<Campus> find(Long schoolId, Long campusId) {
            return real.find(schoolId, campusId);
        }

        @Override
        public boolean codeExists(Long schoolId, String code) {
            return real.codeExists(schoolId, code);
        }

        @Override
        public long count(Long schoolId) {
            return real.count(schoolId);
        }

        @Override
        public long countActive(Long schoolId) {
            return real.countActive(schoolId);
        }

        @Override
        public Optional<Campus> findDefault(Long schoolId) {
            return real.findDefault(schoolId);
        }

        @Override
        public Map<Long, Campus> findDefaults(Collection<Long> schoolIds) {
            return real.findDefaults(schoolIds);
        }

        @Override
        public void lockSchool(Long schoolId) {
            real.lockSchool(schoolId);
        }

        @Override
        public Campus update(Campus changed) {
            return real.update(changed);
        }
    }

    // --- temporary code: retry and duplicate mapping ---------------------------------------------------

    /** Hands out fixed codes in order. */
    static class FixedCodes extends TemporarySchoolCodes {

        private final Deque<String> codes;
        private int drawn;

        FixedCodes(String... codes) {
            this.codes = new ArrayDeque<>(List.of(codes));
        }

        @Override
        public String next() {
            drawn++;
            return codes.size() > 1 ? codes.poll() : codes.peek();
        }
    }

    @Test
    void aTakenTemporaryCodeIsRedrawn() throws SQLException {
        String existing = db.school("ACTIVE");
        String taken = "TMP-TAKEN" + (SEQ.incrementAndGet() % 10);
        db.update("UPDATE schools SET code = ? WHERE id = ?", taken, existing);
        String fresh = "TMP-" + Long.toString(System.nanoTime(), 36).toUpperCase().substring(0, 4) + "WXYZ";
        FixedCodes codes = new FixedCodes(taken.toLowerCase(), fresh);
        QuarkusMock.installMockForType(codes, TemporarySchoolCodes.class);
        ExtractableResponse<Response> response = create(admin, validCreate(uniqueName()).toString());
        assertEquals(201, response.statusCode(), response.asString());
        assertEquals(fresh, response.jsonPath().getString("profile.code"));
        assertEquals(2, codes.drawn);
    }

    @Test
    void temporaryCodesThatStayTakenAre409DuplicateCode() throws SQLException {
        String existing = db.school("ACTIVE");
        String taken = db.value("SELECT code FROM schools WHERE id = ?", existing);
        FixedCodes codes = new FixedCodes(taken);
        QuarkusMock.installMockForType(codes, TemporarySchoolCodes.class);
        String name = uniqueName();
        ExtractableResponse<Response> response = create(admin, validCreate(name).toString());
        assertProblem(response, 409, "DUPLICATE_CODE");
        assertEquals(List.of("code"), response.jsonPath().getList("fieldErrors.field"));
        // The first draw and five retries.
        assertEquals(6, codes.drawn);
        assertEquals(0, schoolsNamed(name));
        assertEquals(0, db.count("SELECT COUNT(*) FROM audit_events WHERE actor_user_id = ?", admin.id()));
    }

    @Test
    void generatedCodesAreDistinctAcrossCreates() {
        Set<String> codes = new TreeSet<>();
        for (int i = 0; i < 3; i++) {
            String id = createSchool();
            String code = get(admin, id).jsonPath().getString("profile.code");
            assertTrue(TEMPORARY_CODE.matcher(code).matches(), code);
            codes.add(code);
        }
        assertEquals(3, codes.size());
    }

    // --- AC3: list -------------------------------------------------------------------------------------

    private List<JsonNode> allSchools(String filter) throws Exception {
        List<JsonNode> all = new ArrayList<>();
        for (int page = 0; ; page++) {
            ExtractableResponse<Response> response = list(admin, (filter == null ? "" : filter + "&") + "size=100&page="
                    + page);
            assertEquals(200, response.statusCode(), response.asString());
            JsonNode body = JSON.readTree(response.asString());
            body.get("items").forEach(all::add);
            if (page + 1 >= body.at("/page/totalPages").asInt()) {
                assertEquals(all.size(), body.at("/page/totalElements").asLong());
                return all;
            }
        }
    }

    @Test
    void listIsSortedByNameThenIdAcrossStatuses() throws Exception {
        String prefix = "Sorted " + System.nanoTime() + " ";
        String b1 = db.school("ACTIVE", prefix + "Banyan");
        String a = db.school("SUSPENDED", prefix + "acacia");
        String b2 = db.school("CLOSED", prefix + "Banyan");
        db.campus(a, "MAIN", true, "ACTIVE");

        List<JsonNode> all = allSchools(null);
        assertEquals(db.count("SELECT COUNT(*) FROM schools"), all.size());
        List<String> ours = all.stream().map(s -> s.at("/profile/id").asText())
                .filter(id -> List.of(a, b1, b2).contains(id)).toList();
        assertEquals(List.of(a, b1, b2), ours);
        JsonNode first = all.stream().filter(s -> s.at("/profile/id").asText().equals(a)).findFirst().orElseThrow();
        assertEquals("SUSPENDED", first.at("/profile/status").asText());
        assertEquals("MAIN", first.at("/defaultCampus/code").asText());
        assertEquals(new TreeSet<>(Set.of("profile", "defaultCampus", "createdAt")), keys(first));
        JsonNode noCampus = all.stream().filter(s -> s.at("/profile/id").asText().equals(b1)).findFirst()
                .orElseThrow();
        assertTrue(noCampus.get("defaultCampus") == null || noCampus.get("defaultCampus").isNull());
    }

    @Test
    void listFiltersByStatus() throws Exception {
        String suspended = db.school("SUSPENDED");
        String active = db.school("ACTIVE");
        List<JsonNode> onlySuspended = allSchools("status=SUSPENDED");
        assertTrue(onlySuspended.stream().allMatch(s -> s.at("/profile/status").asText().equals("SUSPENDED")));
        assertTrue(onlySuspended.stream().anyMatch(s -> s.at("/profile/id").asText().equals(suspended)));
        assertFalse(onlySuspended.stream().anyMatch(s -> s.at("/profile/id").asText().equals(active)));
        assertEquals(db.count("SELECT COUNT(*) FROM schools WHERE status = 'SUSPENDED'"), onlySuspended.size());
    }

    @Test
    void listPagesWithMeta() throws Exception {
        db.school("ACTIVE");
        db.school("ACTIVE");
        ExtractableResponse<Response> response = list(admin, "size=1&page=1");
        assertEquals(200, response.statusCode(), response.asString());
        long total = db.count("SELECT COUNT(*) FROM schools");
        assertEquals(1, response.jsonPath().getList("items").size());
        assertEquals(1, response.jsonPath().getInt("page.page"));
        assertEquals(1, response.jsonPath().getInt("page.size"));
        assertEquals(total, response.jsonPath().getLong("page.totalElements"));
        assertEquals(total, response.jsonPath().getLong("page.totalPages"));
        assertEquals(20, list(admin, null).jsonPath().getInt("page.size"));
    }

    @ParameterizedTest
    @ValueSource(strings = {"status=active", "status=DELETED", "size=101", "size=0", "page=-1", "page=x"})
    void invalidListParametersAre400(String query) {
        assertProblem(list(admin, query), 400, "VALIDATION_FAILED");
    }

    // --- AC4: get ------------------------------------------------------------------------------------

    @Test
    void getReturnsASchoolInAnyStatus() throws SQLException {
        String closed = db.school("CLOSED", "Closed Platform School " + System.nanoTime());
        ExtractableResponse<Response> response = get(admin, closed);
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals("CLOSED", response.jsonPath().getString("profile.status"));
        assertNull(response.jsonPath().get("defaultCampus"));
    }

    @ParameterizedTest
    @ValueSource(strings = {"999999999999", "abc", "0", "01", "-1", "9007199254740992"})
    void unknownOrMalformedIdIs404(String id) {
        assertProblem(get(admin, id), 404, "NOT_FOUND");
        assertProblem(patch(admin, id, "{\"version\":0,\"name\":\"Nobody School\"}"), 404, "NOT_FOUND");
        assertProblem(patchCampus(admin, id, "{\"version\":0,\"name\":\"Nowhere\"}"), 404, "NOT_FOUND");
    }

    // --- AC5: patch the profile ------------------------------------------------------------------------

    @Test
    void patchUpdatesTheProfileWithOneAuditRow() throws Exception {
        String id = createSchool();
        ExtractableResponse<Response> response = patch(admin, id, "{\"version\":0,\"name\":\"Renamed Platform School"
                + "\",\"board\":\"STATE_BOARD\",\"contactPhone\":\"+919800000003\",\"shortName\":\"\"}");
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals("Renamed Platform School", response.jsonPath().getString("profile.name"));
        assertEquals("STATE_BOARD", response.jsonPath().getString("profile.board"));
        assertNull(response.jsonPath().get("profile.shortName"));
        assertEquals(1, response.jsonPath().getLong("profile.version"));
        assertEquals("MAIN", response.jsonPath().getString("defaultCampus.code"));
        assertEquals(1, schoolVersion(id));
        assertEquals("SCHOOL_PROFILE_UPDATED", auditActions(id).get(2));
        assertEquals(admin.id(), db.value("SELECT actor_user_id FROM audit_events WHERE school_id = ? ORDER BY id"
                + " DESC LIMIT 1", id));
        JsonNode after = lastAudit(id, "after_json");
        assertEquals("Renamed Platform School", after.get("name").asText());
        assertEquals(List.of("contactPhone"), JSON.convertValue(after.get("changedNameOnlyFields"), List.class));
        assertFalse(after.toString().contains("+919800000003"));
        assertFalse(lastAudit(id, "before_json").toString().contains(PHONE));
        assertEquals(JSON.readTree(response.asString()), JSON.readTree(get(admin, id).asString()));
    }

    @Test
    void patchThatChangesNothingKeepsTheVersion() throws SQLException {
        String id = createSchool();
        String name = db.value("SELECT name FROM schools WHERE id = ?", id);
        ExtractableResponse<Response> response = patch(admin, id, "{\"version\":0,\"name\":\"" + name
                + "\",\"status\":\"ACTIVE\",\"statusReason\":\"No change\"}");
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals(0, response.jsonPath().getLong("profile.version"));
        assertEquals(2, auditRows(id));
    }

    @ParameterizedTest
    @ValueSource(strings = {"id", "code", "defaultLanguage", "schoolId"})
    void readOnlyFieldsAreRejectedOnPatch(String field) throws SQLException {
        String id = createSchool();
        assertFieldErrors(patch(admin, id, "{\"version\":0,\"" + field + "\":\"x\"}"), "VALIDATION_FAILED", field);
        assertFieldErrors(patch(admin, id, "{\"version\":0,\"" + field + "\":null}"), "VALIDATION_FAILED", field);
        assertEquals(0, schoolVersion(id));
    }

    static Stream<Arguments> invalidPatchFields() {
        int nextYear = Year.now(ZoneId.of("Asia/Kolkata")).getValue() + 1;
        return Stream.of(
                Arguments.of("\"name\":\"\"", "name"),
                Arguments.of("\"name\":null", "name"),
                Arguments.of("\"name\":\"Trailing \"", "name"),
                Arguments.of("\"board\":\"\"", "board"),
                Arguments.of("\"managementType\":\"\"", "managementType"),
                Arguments.of("\"timezone\":\"\"", "timezone"),
                Arguments.of("\"timezone\":\"GMT+5\"", "timezone"),
                Arguments.of("\"udiseCode\":\"1\"", "udiseCode"),
                Arguments.of("\"contactPhone\":\"+91 98\"", "contactPhone"),
                Arguments.of("\"website\":\"javascript:alert(1)\"", "website"),
                Arguments.of("\"establishedYear\":" + nextYear, "establishedYear"),
                Arguments.of("\"establishedYear\":\"\"", "establishedYear"),
                Arguments.of("\"status\":\"suspended\"", "status"),
                Arguments.of("\"status\":\"\"", "status"),
                Arguments.of("\"status\":null", "status"),
                Arguments.of("\"status\":\"SUSPENDED\",\"statusReason\":\"   \"", "statusReason"),
                Arguments.of("\"status\":\"SUSPENDED\",\"statusReason\":\"\"", "statusReason"),
                Arguments.of("\"status\":\"SUSPENDED\",\"statusReason\":null", "statusReason"),
                Arguments.of("\"status\":\"SUSPENDED\",\"statusReason\":\"" + "r".repeat(501) + "\"", "statusReason"),
                Arguments.of("\"statusReason\":\"Bell\\u0007\"", "statusReason"),
                Arguments.of("\"version\":null", "version"),
                Arguments.of("\"version\":\"0\"", "version"));
    }

    @ParameterizedTest
    @MethodSource("invalidPatchFields")
    void invalidPatchFieldIsRejectedWithItsName(String fragment, String field) throws SQLException {
        String id = createSchool();
        String body = fragment.startsWith("\"version\"") ? "{" + fragment + "}" : "{\"version\":0," + fragment + "}";
        assertFieldErrors(patch(admin, id, body), "VALIDATION_FAILED", field);
        assertEquals(0, schoolVersion(id));
        assertEquals("ACTIVE", db.value("SELECT status FROM schools WHERE id = ?", id));
        assertEquals(2, auditRows(id));
    }

    @Test
    void patchNeedsMergePatchJson() throws SQLException {
        String id = createSchool();
        assertProblem(asAdmin(admin).contentType(JSON_UTF8).body("{\"version\":0,\"name\":\"Plain Json\"}").when()
                .patch(PATH + "/" + id).then().extract(), 415, "UNSUPPORTED_MEDIA_TYPE");
        assertProblem(asAdmin(admin).contentType(JSON_UTF8).body("{\"version\":0,\"name\":\"Plain Json\"}").when()
                .patch(PATH + "/" + id + "/default-campus").then().extract(), 415, "UNSUPPORTED_MEDIA_TYPE");
        assertProblem(patch(admin, id, "{\"version\":0,"), 400, "INVALID_REQUEST");
        assertEquals(0, schoolVersion(id));
    }

    // --- AC6: status ----------------------------------------------------------------------------------

    @Test
    void suspendAndReactivateWithAuditReasonAndMemberAccess() throws Exception {
        String id = createSchool();
        TestUser member = db.user("ACTIVE");
        db.membership(id, member.id(), "ACTIVE", "SCHOOL_ADMIN");
        assertEquals(200, as(member, id).when().get("/api/v1/school/profile").then().extract().statusCode());

        ExtractableResponse<Response> suspended = patch(admin, id,
                "{\"version\":0,\"status\":\"SUSPENDED\",\"statusReason\":\"Unpaid subscription\"}");
        assertEquals(200, suspended.statusCode(), suspended.asString());
        assertEquals("SUSPENDED", suspended.jsonPath().getString("profile.status"));
        assertEquals(1, suspended.jsonPath().getLong("profile.version"));
        assertFalse(suspended.asString().contains("Unpaid"), "statusReason is never returned");
        assertEquals("SUSPENDED", db.value("SELECT status FROM schools WHERE id = ?", id));
        assertEquals("SCHOOL_STATUS_CHANGED|SCHOOL|" + id + "|" + admin.id() + "|Unpaid subscription",
                db.value("SELECT CONCAT_WS('|', action_code, entity_type, entity_id, actor_user_id, reason)"
                        + " FROM audit_events WHERE school_id = ? ORDER BY id DESC LIMIT 1", id));
        assertEquals("ACTIVE", lastAudit(id, "before_json").get("status").asText());
        assertEquals("SUSPENDED", lastAudit(id, "after_json").get("status").asText());

        // ADR-019: the member loses access on the next request; the platform still reads the school.
        assertProblem(as(member, id).when().get("/api/v1/school/profile").then().extract(), 403,
                "SCHOOL_ACCESS_DENIED");
        assertEquals("SUSPENDED", get(admin, id).jsonPath().getString("profile.status"));

        ExtractableResponse<Response> reactivated = patch(admin, id, "{\"version\":1,\"status\":\"ACTIVE\"}");
        assertEquals(200, reactivated.statusCode(), reactivated.asString());
        assertEquals("ACTIVE", reactivated.jsonPath().getString("profile.status"));
        assertNull(db.value("SELECT reason FROM audit_events WHERE school_id = ? ORDER BY id DESC LIMIT 1", id));
        assertEquals(List.of("SCHOOL_CREATED", "CAMPUS_CREATED", "SCHOOL_STATUS_CHANGED", "SCHOOL_STATUS_CHANGED"),
                auditActions(id));
        assertEquals(200, as(member, id).when().get("/api/v1/school/profile").then().extract().statusCode());
    }

    @Test
    void profileAndStatusChangeTogetherIncrementTheVersionOnceWithTwoAuditRows() throws SQLException {
        String id = createSchool();
        ExtractableResponse<Response> response = patch(admin, id,
                "{\"version\":0,\"status\":\"SUSPENDED\",\"name\":\"Suspended And Renamed\"}");
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals(1, schoolVersion(id));
        assertEquals(List.of("SCHOOL_CREATED", "CAMPUS_CREATED", "SCHOOL_PROFILE_UPDATED", "SCHOOL_STATUS_CHANGED"),
                auditActions(id));
    }

    // --- SCHOOL_STATUS_CHANGE is separate from SCHOOL_UPDATE ---------------------------------------------

    /** Installs a resolver that grants the real platform admins every permission except the given ones. */
    private void withoutPermissions(PlatformPermission... removed) {
        PlatformAccessResolver real = ClientProxy.unwrap(platformAccessResolver);
        QuarkusMock.installMockForType(new ResolvePlatformAccess(null) {
            @Override
            public Optional<PlatformAccess> resolve(String userId) {
                return real.resolve(userId).map(access -> {
                    EnumSet<PlatformPermission> kept = EnumSet.copyOf(access.permissions());
                    kept.removeAll(List.of(removed));
                    return new PlatformAccess(access.userId(), kept);
                });
            }
        }, PlatformAccessResolver.class);
    }

    @ParameterizedTest
    @ValueSource(strings = {"\"SUSPENDED\"", "\"ACTIVE\"", "null"})
    void statusInThePatchNeedsStatusChangeEvenWithSchoolUpdate(String status) throws SQLException {
        String id = createSchool();
        withoutPermissions(PlatformPermission.SCHOOL_STATUS_CHANGE);
        assertProblem(patch(admin, id, "{\"version\":0,\"status\":" + status + ",\"name\":\"Not Applied\"}"),
                403, "PERMISSION_DENIED");
        assertEquals("ACTIVE", db.value("SELECT status FROM schools WHERE id = ?", id));
        assertNotEquals("Not Applied", db.value("SELECT name FROM schools WHERE id = ?", id));
        assertEquals(0, schoolVersion(id));
        assertEquals(List.of("SCHOOL_CREATED", "CAMPUS_CREATED"), auditActions(id));
    }

    @Test
    void aProfileOnlyPatchWorksWithSchoolUpdateAlone() throws SQLException {
        String id = createSchool();
        withoutPermissions(PlatformPermission.SCHOOL_STATUS_CHANGE);
        ExtractableResponse<Response> response = patch(admin, id, "{\"version\":0,\"name\":\"Renamed Without Status\"}");
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals("Renamed Without Status", response.jsonPath().getString("profile.name"));
        assertEquals("ACTIVE", response.jsonPath().getString("profile.status"));
        assertEquals("Renamed Without Status", db.value("SELECT name FROM schools WHERE id = ?", id));
        assertEquals(1, schoolVersion(id));
        assertEquals(List.of("SCHOOL_CREATED", "CAMPUS_CREATED", "SCHOOL_PROFILE_UPDATED"), auditActions(id));
    }

    @Test
    void closingIsAStateConflict() throws SQLException {
        String id = createSchool();
        assertProblem(patch(admin, id, "{\"version\":0,\"status\":\"CLOSED\"}"), 409, "SCHOOL_STATE_CONFLICT");
        assertEquals("ACTIVE", db.value("SELECT status FROM schools WHERE id = ?", id));
        assertEquals(0, schoolVersion(id));
        assertEquals(2, auditRows(id));
    }

    @ParameterizedTest
    @ValueSource(strings = {"ACTIVE", "SUSPENDED", "CLOSED"})
    void aClosedSchoolsStatusCannotChange(String target) throws SQLException {
        String id = db.school("CLOSED");
        assertProblem(patch(admin, id, "{\"version\":0,\"status\":\"" + target + "\"}"), 409,
                "SCHOOL_STATE_CONFLICT");
        assertEquals("CLOSED", db.value("SELECT status FROM schools WHERE id = ?", id));
        assertEquals(0, auditRows(id));
    }

    @Test
    void statusReasonIsIgnoredWhenTheStatusDoesNotChange() throws SQLException {
        String id = createSchool();
        ExtractableResponse<Response> response = patch(admin, id,
                "{\"version\":0,\"name\":\"Reason Ignored School\",\"statusReason\":\"Not a status change\"}");
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals(List.of("SCHOOL_CREATED", "CAMPUS_CREATED", "SCHOOL_PROFILE_UPDATED"), auditActions(id));
        assertEquals(0, db.count("SELECT COUNT(*) FROM audit_events WHERE school_id = ? AND reason IS NOT NULL", id));
    }

    // --- AC12: version conflicts ------------------------------------------------------------------------

    @Test
    void schoolVersionIsSharedWithTheSchoolAdminProfilePatch() throws SQLException {
        String id = createSchool();
        TestUser schoolAdmin = db.user("ACTIVE");
        db.membership(id, schoolAdmin.id(), "ACTIVE", "SCHOOL_ADMIN");
        assertEquals(200, as(schoolAdmin, id).contentType(MERGE_PATCH).body("{\"version\":0,\"name\":\"By Admin\"}")
                .when().patch("/api/v1/school/profile").then().extract().statusCode());
        assertProblem(patch(admin, id, "{\"version\":0,\"name\":\"By Platform\"}"), 409, "VERSION_CONFLICT");
        assertProblem(patch(admin, id, "{\"version\":0,\"status\":\"SUSPENDED\"}"), 409, "VERSION_CONFLICT");
        assertEquals(200, patch(admin, id, "{\"version\":1,\"name\":\"By Platform\"}").statusCode());
        assertProblem(as(schoolAdmin, id).contentType(MERGE_PATCH).body("{\"version\":1,\"name\":\"Stale Admin\"}")
                .when().patch("/api/v1/school/profile").then().extract(), 409, "VERSION_CONFLICT");
        assertEquals("By Platform", db.value("SELECT name FROM schools WHERE id = ?", id));
        assertEquals("ACTIVE", db.value("SELECT status FROM schools WHERE id = ?", id));
    }

    // --- AC7: default campus ---------------------------------------------------------------------------

    @Test
    void defaultCampusNameAndAddressCanBeEdited() throws Exception {
        String id = createSchool();
        ExtractableResponse<Response> response = patchCampus(admin, id, "{\"version\":0,\"name\":\"City campus\","
                + "\"address\":{\"line2\":\"Second floor\",\"pinCode\":\"560002\",\"city\":\"Mysuru\"}}");
        assertEquals(200, response.statusCode(), response.asString());
        JsonNode body = JSON.readTree(response.asString());
        assertEquals(new TreeSet<>(Set.of("profile", "defaultCampus", "createdAt")), keys(body));
        assertEquals("City campus", body.at("/defaultCampus/name").asText());
        assertEquals("Second floor", body.at("/defaultCampus/address/line2").asText());
        assertEquals("560002", body.at("/defaultCampus/address/pinCode").asText());
        assertEquals("12 MG Road", body.at("/defaultCampus/address/line1").asText());
        assertEquals(1, body.at("/defaultCampus/version").asLong());
        assertEquals("MAIN", body.at("/defaultCampus/code").asText());
        assertTrue(body.at("/defaultCampus/isDefault").asBoolean());
        assertEquals(0, body.at("/profile/version").asLong());
        assertEquals(1, campusVersion(id));
        assertEquals("CAMPUS_UPDATED", auditActions(id).get(2));
        assertEquals(admin.id(), db.value("SELECT actor_user_id FROM audit_events WHERE school_id = ? ORDER BY id"
                + " DESC LIMIT 1", id));
        assertEquals("City campus", lastAudit(id, "after_json").get("name").asText());
        assertEquals("Main campus", lastAudit(id, "before_json").get("name").asText());

        // "" clears an optional address field; a no-op writes nothing.
        response = patchCampus(admin, id, "{\"version\":1,\"address\":{\"line2\":\"\"}}");
        assertEquals(200, response.statusCode(), response.asString());
        assertNull(response.jsonPath().get("defaultCampus.address.line2"));
        response = patchCampus(admin, id, "{\"version\":2,\"name\":\"City campus\"}");
        assertEquals(2, response.jsonPath().getLong("defaultCampus.version"));
        assertEquals(4, auditRows(id));
    }

    @Test
    void staleCampusVersionIsAConflict() throws SQLException {
        String id = createSchool();
        assertEquals(200, patchCampus(admin, id, "{\"version\":0,\"name\":\"First\"}").statusCode());
        assertProblem(patchCampus(admin, id, "{\"version\":0,\"name\":\"Second\"}"), 409, "VERSION_CONFLICT");
        assertEquals("First", db.value("SELECT name FROM campuses WHERE school_id = ?", id));
    }

    static Stream<Arguments> invalidCampusPatches() {
        return Stream.of(
                Arguments.of("\"isDefault\":false", "isDefault"),
                Arguments.of("\"status\":\"INACTIVE\"", "status"),
                Arguments.of("\"id\":1", "id"),
                Arguments.of("\"code\":\"NORTH\"", "code"),
                Arguments.of("\"schoolId\":1", "schoolId"),
                Arguments.of("\"name\":\"\"", "name"),
                Arguments.of("\"name\":null", "name"),
                Arguments.of("\"address\":null", "address"),
                Arguments.of("\"address\":{\"pinCode\":\"12345\"}", "address.pinCode"),
                Arguments.of("\"address\":{\"state\":\"XX\"}", "address.state"),
                Arguments.of("\"address\":{\"line1\":null}", "address.line1"),
                Arguments.of("\"version\":null", "version"));
    }

    @ParameterizedTest
    @MethodSource("invalidCampusPatches")
    void invalidDefaultCampusPatchIsRejected(String fragment, String field) throws SQLException {
        String id = createSchool();
        String body = fragment.startsWith("\"version\"") ? "{" + fragment + "}" : "{\"version\":0," + fragment + "}";
        assertFieldErrors(patchCampus(admin, id, body), "VALIDATION_FAILED", field);
        assertEquals(0, campusVersion(id));
        assertEquals(2, auditRows(id));
    }

    @Test
    void schoolWithoutADefaultCampusIs404() throws SQLException {
        String id = db.school("ACTIVE");
        db.campus(id, "NORTH", false, "ACTIVE");
        assertProblem(patchCampus(admin, id, "{\"version\":0,\"name\":\"Anything\"}"), 404, "NOT_FOUND");
        assertEquals(0, auditRows(id));
    }

    // --- AC8, AC9: authorization -----------------------------------------------------------------------

    private void assertEveryEndpointDenied(TestUser user, String headerSchool, String target, String code)
            throws SQLException {
        String before = db.value("SELECT CONCAT_WS('|', name, status, version) FROM schools WHERE id = ?", target);
        List<ExtractableResponse<Response>> responses = List.of(
                spec(user, headerSchool).when().get(PATH).then().extract(),
                spec(user, headerSchool).contentType(JSON_UTF8).body(validCreate(uniqueName()).toString()).when()
                        .post(PATH).then().extract(),
                // Permission comes before body parsing: an invalid body is still 403.
                spec(user, headerSchool).contentType(JSON_UTF8).body("{\"code\":").when().post(PATH).then().extract(),
                spec(user, headerSchool).when().get(PATH + "/" + target).then().extract(),
                spec(user, headerSchool).when().get(PATH + "/999999999999").then().extract(),
                spec(user, headerSchool).contentType(MERGE_PATCH).body("{\"version\":0,\"name\":\"Hijacked\"}")
                        .when().patch(PATH + "/" + target).then().extract(),
                spec(user, headerSchool).contentType(MERGE_PATCH).body("{\"version\":0,\"status\":\"SUSPENDED\"}")
                        .when().patch(PATH + "/" + target).then().extract(),
                spec(user, headerSchool).contentType(MERGE_PATCH).body("{\"version\":0,\"name\":\"Hijacked\"}")
                        .when().patch(PATH + "/" + target + "/default-campus").then().extract());
        for (ExtractableResponse<Response> response : responses) {
            assertProblem(response, 403, code);
            assertFalse(response.asString().contains("Hijacked"));
        }
        assertEquals(before, db.value("SELECT CONCAT_WS('|', name, status, version) FROM schools WHERE id = ?",
                target));
        assertEquals(0, db.count("SELECT COUNT(*) FROM audit_events WHERE actor_user_id = ?", user.id()));
    }

    private static RequestSpecification spec(TestUser user, String headerSchool) {
        RequestSpecification spec = given().header("Authorization", "Bearer " + user.token());
        return headerSchool == null ? spec : spec.header("X-School-Id", headerSchool);
    }

    @ParameterizedTest
    @ValueSource(strings = {"SCHOOL_ADMIN", "PRINCIPAL", "TEACHER", "NON_TEACHING_STAFF", "STUDENT", "PARENT"})
    void schoolRolesAreDeniedEveryPlatformOperation(String role) throws SQLException {
        String target = createSchool();
        TestUser member = db.user("ACTIVE");
        db.membership(target, member.id(), "ACTIVE", role);
        long schools = db.count("SELECT COUNT(*) FROM schools");
        // With their own school in X-School-Id, and without it.
        assertEveryEndpointDenied(member, target, target, "PERMISSION_DENIED");
        assertEveryEndpointDenied(member, null, target, "PERMISSION_DENIED");
        assertEquals(schools, db.count("SELECT COUNT(*) FROM schools"));
    }

    @Test
    void aUserWithoutAnyRoleIsDenied() throws SQLException {
        String target = createSchool();
        TestUser nobody = db.user("ACTIVE");
        assertEveryEndpointDenied(nobody, null, target, "PERMISSION_DENIED");
    }

    @Test
    void aFormerPlatformAdminIsDeniedOnTheNextRequest() throws SQLException {
        String target = createSchool();
        db.update("DELETE FROM platform_admins WHERE user_id = ?", admin.id());
        assertProblem(get(admin, target), 403, "PERMISSION_DENIED");
    }

    @Test
    void anInactivePlatformAdminIsAccountInactive() throws SQLException {
        String target = createSchool();
        db.update("UPDATE users SET status = 'DISABLED' WHERE id = ?", admin.id());
        assertProblem(get(admin, target), 403, "ACCOUNT_INACTIVE");
        assertProblem(list(admin, null), 403, "ACCOUNT_INACTIVE");
    }

    @Test
    void unauthenticatedCallsAre401() {
        assertEquals(401, given().when().get(PATH).then().extract().statusCode());
        assertEquals(401, given().contentType(JSON_UTF8).body("{}").when().post(PATH).then().extract().statusCode());
        assertEquals(401, given().contentType(MERGE_PATCH).body("{}").when().patch(PATH + "/1").then().extract()
                .statusCode());
    }

    @Test
    void schoolEndpointsStillRefuseThePlatformAdmin() throws SQLException {
        String id = createSchool();
        assertProblem(as(admin, id).when().get("/api/v1/school/profile").then().extract(), 403,
                "SCHOOL_ACCESS_DENIED");
        assertProblem(as(admin, id).when().get("/api/v1/campuses").then().extract(), 403, "SCHOOL_ACCESS_DENIED");
    }

    @Test
    void xSchoolIdIsIgnored() throws SQLException {
        String target = createSchool();
        String other = createSchool();
        for (String header : new String[] {"abc", "", other, "0" + target}) {
            assertEquals(200, spec(admin, header).when().get(PATH).then().extract().statusCode(), header);
            ExtractableResponse<Response> response = spec(admin, header).when().get(PATH + "/" + target).then()
                    .extract();
            assertEquals(200, response.statusCode(), header);
            assertEquals(target, response.jsonPath().getString("profile.id"));
        }
        // Repeated header.
        assertEquals(200, asAdmin(admin).header("X-School-Id", "1").header("X-School-Id", "2").when()
                .get(PATH + "/" + target).then().extract().statusCode());
        // The path decides the target, never the header.
        ExtractableResponse<Response> patched = spec(admin, other).contentType(MERGE_PATCH)
                .body("{\"version\":0,\"name\":\"Path Target School\"}").when().patch(PATH + "/" + target).then()
                .extract();
        assertEquals(200, patched.statusCode(), patched.asString());
        assertEquals("Path Target School", db.value("SELECT name FROM schools WHERE id = ?", target));
        assertNotEquals("Path Target School", db.value("SELECT name FROM schools WHERE id = ?", other));
        assertEquals(0, schoolVersion(other));
        ExtractableResponse<Response> created = spec(admin, other).contentType(JSON_UTF8)
                .body(validCreate(uniqueName()).toString()).when().post(PATH).then().extract();
        assertEquals(201, created.statusCode(), created.asString());
        db.track(created.jsonPath().getString("profile.id"));
        assertEquals(0, auditRows(other) - 2);
    }

    // --- AC11: no user, membership, student or guardian data -------------------------------------------

    @Test
    void responsesHoldSchoolAndCampusDataOnly() throws Exception {
        String id = createSchool();
        TestUser member = db.user("ACTIVE");
        db.membership(id, member.id(), "ACTIVE", "PRINCIPAL");
        TestUser parent = db.user("ACTIVE");
        db.membership(id, parent.id(), "ACTIVE", "PARENT");

        List<String> bodies = List.of(get(admin, id).asString(), list(admin, "size=100").asString(),
                patch(admin, id, "{\"version\":0,\"name\":\"Leak Check School\"}").asString(),
                patchCampus(admin, id, "{\"version\":0,\"name\":\"Leak Check Campus\"}").asString());
        for (String raw : bodies) {
            for (String secret : List.of(member.subject(), parent.subject(), "\"roles\"", "membership", "userId",
                    "student", "guardian", "PRINCIPAL", "PARENT")) {
                assertFalse(raw.contains(secret), secret + " in " + raw);
            }
        }
        JsonNode school = JSON.readTree(bodies.get(0));
        assertEquals(new TreeSet<>(Set.of("profile", "defaultCampus", "createdAt")), keys(school));
        assertEquals(new TreeSet<>(PROFILE_KEYS), keys(school.get("profile")));
        assertEquals(new TreeSet<>(CAMPUS_KEYS), keys(school.get("defaultCampus")));
        JsonNode page = JSON.readTree(bodies.get(1));
        assertEquals(new TreeSet<>(Set.of("items", "page")), keys(page));
        for (JsonNode item : page.get("items")) {
            assertEquals(new TreeSet<>(Set.of("profile", "defaultCampus", "createdAt")), keys(item));
            assertEquals(new TreeSet<>(PROFILE_KEYS), keys(item.get("profile")));
        }
        assertNotNull(school.get("createdAt"));
    }
}
