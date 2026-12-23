package com.acme.schoolplatform.schoolconfig.api.rest;

import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.MERGE_PATCH;
import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.as;
import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.assertFieldErrors;
import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.assertProblem;
import static io.restassured.RestAssured.given;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.acme.schoolplatform.auditprivacy.domain.AuditEvent;
import com.acme.schoolplatform.auditprivacy.domain.AuditEventWriter;
import com.acme.schoolplatform.auditprivacy.infrastructure.persistence.PanacheAuditEventWriter;
import com.acme.schoolplatform.schoolconfig.domain.RegisteredSchool;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfile;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfileRepository;
import com.acme.schoolplatform.schoolconfig.infrastructure.persistence.PanacheSchoolProfileRepository;
import com.acme.schoolplatform.shared.persistence.PageResult;
import com.acme.schoolplatform.testsupport.MutableClock;
import com.acme.schoolplatform.testsupport.TenantRows;
import com.acme.schoolplatform.testsupport.TenantRows.TestUser;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import io.quarkus.arc.ClientProxy;
import io.quarkus.test.junit.QuarkusMock;
import io.quarkus.test.junit.QuarkusTest;
import io.restassured.response.ExtractableResponse;
import io.restassured.response.Response;
import jakarta.inject.Inject;
import java.sql.SQLException;
import java.time.Clock;
import java.time.Duration;
import java.time.Instant;
import java.util.List;
import java.util.Locale;
import java.util.Optional;
import java.util.Set;
import java.util.TreeSet;
import java.util.concurrent.atomic.AtomicLong;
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
 * M2-01b / ADR-029: POST /api/v1/school/code-finalization end to end, with committed fixtures and
 * database-generated ids. Synthetic data only.
 */
@QuarkusTest
class SchoolCodeResourceTest {

    static final String PATH = "/api/v1/school/code-finalization";
    private static final String PROFILE = "/api/v1/school/profile";
    private static final String PLATFORM = "/api/v1/platform/schools";
    private static final String JSON_UTF8 = "application/json; charset=UTF-8";
    private static final ObjectMapper JSON = new ObjectMapper();
    private static final AtomicLong SEQ = new AtomicLong();
    private static final String SCHOOL_STATE = "CONCAT_WS('|', code, COALESCE(code_finalized_at, '-'), version)";

    @Inject
    DataSource dataSource;

    @Inject
    SchoolProfileRepository schoolProfileRepository;

    @Inject
    AuditEventWriter auditEventWriter;

    private TenantRows db;

    @BeforeEach
    void setUp() {
        db = new TenantRows(dataSource);
    }

    @AfterEach
    void tearDown() throws SQLException {
        db.cleanUp();
    }

    // --- helpers ------------------------------------------------------------------------------------

    private record Member(TestUser user, String schoolId) {
    }

    private Member member(String... roles) throws SQLException {
        String school = db.school("ACTIVE");
        return memberOf(school, roles);
    }

    private Member memberOf(String school, String... roles) throws SQLException {
        TestUser user = db.user("ACTIVE");
        db.membership(school, user.id(), "ACTIVE", roles);
        return new Member(user, school);
    }

    /** A valid permanent code nobody has: 4 to 20 upper-case characters with letters. */
    private static String uniqueCode() {
        String suffix = Long.toString(System.nanoTime() % 1_000_000_000_000L + SEQ.incrementAndGet() * 7,
                Character.MAX_RADIX).toUpperCase(Locale.ROOT);
        return "FIN-" + suffix;
    }

    private static String body(String code, long version) {
        return "{\"code\":\"" + code + "\",\"version\":" + version + "}";
    }

    private static ExtractableResponse<Response> post(Member m, String body) {
        return as(m.user(), m.schoolId()).contentType(JSON_UTF8).body(body).when().post(PATH).then().extract();
    }

    private String state(String school) throws SQLException {
        return db.value("SELECT " + SCHOOL_STATE + " FROM schools WHERE id = ?", school);
    }

    private String code(String school) throws SQLException {
        return db.value("SELECT code FROM schools WHERE id = ?", school);
    }

    private long auditRows(String school) throws SQLException {
        return db.count("SELECT COUNT(*) FROM audit_events WHERE school_id = ?", school);
    }

    private void assertUnchanged(String school, String before) throws SQLException {
        assertEquals(before, state(school));
        assertEquals(0, auditRows(school));
    }

    // --- AC1: the Principal sets the code once ------------------------------------------------------

    @Test
    void principalSetsAValidUnusedCode() throws Exception {
        Instant now = Instant.parse("2026-12-18T05:30:00.123456789Z");
        QuarkusMock.installMockForType(new MutableClock(now), Clock.class);
        Member m = member("PRINCIPAL");
        String code = uniqueCode();

        ExtractableResponse<Response> response = post(m, body(code, 0));
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals("application/json", response.contentType().split(";")[0]);
        JsonNode profile = JSON.readTree(response.asString());
        assertEquals(Long.parseLong(m.schoolId()), profile.get("id").asLong());
        assertEquals(code, profile.get("code").asText());
        // Stored as DATETIME(6): microseconds, UTC.
        assertEquals(Instant.parse("2026-12-18T05:30:00.123456Z"),
                Instant.parse(profile.get("codeFinalizedAt").asText()));
        assertEquals(1, profile.get("version").asLong());
        assertEquals(code + "|2026-12-18 05:30:00.123456|1", state(m.schoolId()));

        // GET returns what the finalization returned.
        assertEquals(response.asString(), as(m.user(), m.schoolId()).when().get(PROFILE).asString());
    }

    @Test
    void schoolAdminWhoIsAlsoPrincipalMaySetTheCode() throws SQLException {
        // The dev seed's dev.school.admin holds both roles in school A.
        Member m = member("SCHOOL_ADMIN", "PRINCIPAL");
        String code = uniqueCode();
        ExtractableResponse<Response> response = post(m, body(code, 0));
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals(code, code(m.schoolId()));
    }

    @Test
    void temporaryCodeIsReplaced() throws SQLException {
        Member m = member("PRINCIPAL");
        db.update("UPDATE schools SET code = 'TMP-ABCD2345' WHERE id = ?", m.schoolId());
        String code = uniqueCode();
        assertEquals(200, post(m, body(code, 0)).statusCode());
        assertEquals(code, code(m.schoolId()));
        assertEquals(0, db.count("SELECT COUNT(*) FROM schools WHERE code = 'TMP-ABCD2345'"));
    }

    @Test
    void schoolMayKeepItsOwnLegacyCode() throws SQLException {
        Member m = member("PRINCIPAL");
        String legacy = uniqueCode();
        db.update("UPDATE schools SET code = ? WHERE id = ?", legacy, m.schoolId());
        ExtractableResponse<Response> response = post(m, body(legacy, 0));
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals(legacy, response.jsonPath().getString("code"));
        assertNotNull(response.jsonPath().getString("codeFinalizedAt"));
        assertEquals(1, response.jsonPath().getLong("version"));
        assertEquals(1, auditRows(m.schoolId()));
    }

    // --- AC2: only the Principal --------------------------------------------------------------------

    @ParameterizedTest
    @ValueSource(strings = {"SCHOOL_ADMIN", "PRINCIPAL", "TEACHER", "NON_TEACHING_STAFF", "STUDENT", "PARENT"})
    void onlyThePrincipalMaySetTheCode(String role) throws SQLException {
        Member m = member(role);
        String before = state(m.schoolId());
        ExtractableResponse<Response> response = post(m, body(uniqueCode(), 0));
        if ("PRINCIPAL".equals(role)) {
            assertEquals(200, response.statusCode(), response.asString());
            assertEquals(1, auditRows(m.schoolId()));
            return;
        }
        assertProblem(response, 403, "PERMISSION_DENIED");
        assertUnchanged(m.schoolId(), before);
        // The permission is checked before the body rules.
        assertProblem(post(m, "{\"code\":\"bad\",\"version\":null}"), 403, "PERMISSION_DENIED");
        assertProblem(post(m, "{}"), 403, "PERMISSION_DENIED");
        assertUnchanged(m.schoolId(), before);
    }

    @Test
    void platformAdminCannotSetTheCode() throws SQLException {
        // Without a membership, and with a PRINCIPAL membership: platform admins never get school context.
        Member principalAdmin = member("PRINCIPAL");
        db.platformAdmin(principalAdmin.user().id());
        TestUser platformOnly = db.user("ACTIVE");
        db.platformAdmin(platformOnly.id());
        String before = state(principalAdmin.schoolId());

        assertProblem(post(principalAdmin, body(uniqueCode(), 0)), 403, "SCHOOL_ACCESS_DENIED");
        assertProblem(post(new Member(platformOnly, principalAdmin.schoolId()), body(uniqueCode(), 0)), 403,
                "SCHOOL_ACCESS_DENIED");
        assertUnchanged(principalAdmin.schoolId(), before);
    }

    @Test
    void principalOfAnotherSchoolIsDenied() throws SQLException {
        Member a = member("PRINCIPAL");
        Member b = member("PRINCIPAL");
        String before = state(a.schoolId());
        assertProblem(post(new Member(b.user(), a.schoolId()), body(uniqueCode(), 0)), 403, "SCHOOL_ACCESS_DENIED");
        assertUnchanged(a.schoolId(), before);
        assertEquals(0, auditRows(b.schoolId()));
    }

    @Test
    void bodySchoolIdIsNeverTheTenant() throws SQLException {
        Member a = member("PRINCIPAL");
        String other = db.school("ACTIVE");
        String otherBefore = state(other);
        String code = uniqueCode();
        ExtractableResponse<Response> response = post(a, "{\"code\":\"" + code + "\",\"version\":0,\"schoolId\":"
                + other + "}");
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals(Long.parseLong(a.schoolId()), response.jsonPath().getLong("id"));
        assertEquals(code, code(a.schoolId()));
        assertUnchanged(other, otherBefore);
    }

    @Test
    void missingSchoolContextOrTokenIsRejected() throws SQLException {
        Member m = member("PRINCIPAL");
        String before = state(m.schoolId());
        assertProblem(as(m.user(), null).contentType(JSON_UTF8).body(body(uniqueCode(), 0)).when().post(PATH)
                .then().extract(), 400, "SCHOOL_CONTEXT_REQUIRED");
        ExtractableResponse<Response> anonymous = given().header("X-School-Id", m.schoolId()).contentType(JSON_UTF8)
                .body(body(uniqueCode(), 0)).when().post(PATH).then().extract();
        assertEquals(401, anonymous.statusCode());
        assertUnchanged(m.schoolId(), before);
    }

    // --- AC3: code rules ------------------------------------------------------------------------------

    static Stream<Arguments> invalidBodies() {
        return Stream.of(
                Arguments.of("\"code\":\"abcd\"", "code"),
                Arguments.of("\"code\":\"Abcd1\"", "code"),
                Arguments.of("\"code\":\"ABC\"", "code"),
                Arguments.of("\"code\":\"" + "A".repeat(21) + "\"", "code"),
                Arguments.of("\"code\":\"-ABCD\"", "code"),
                Arguments.of("\"code\":\"ABCD-\"", "code"),
                Arguments.of("\"code\":\"AB--CD\"", "code"),
                Arguments.of("\"code\":\"AB_CD\"", "code"),
                Arguments.of("\"code\":\" ABCD\"", "code"),
                Arguments.of("\"code\":\"ABCD \"", "code"),
                Arguments.of("\"code\":\"AB CD\"", "code"),
                Arguments.of("\"code\":\"ABÇD\"", "code"),
                Arguments.of("\"code\":\"1234\"", "code"),
                Arguments.of("\"code\":\"123-456\"", "code"),
                Arguments.of("\"code\":\"TMP-ABCD2345\"", "code"),
                Arguments.of("\"code\":\"TMP-SCHOOL\"", "code"),
                Arguments.of("\"code\":\"ADMIN\"", "code"),
                Arguments.of("\"code\":\"TEST\"", "code"),
                Arguments.of("\"code\":\"NULL\"", "code"),
                Arguments.of("\"code\":\"\"", "code"),
                Arguments.of("\"code\":1234", "code"),
                Arguments.of("\"code\":null", "code"),
                Arguments.of("\"code\":\"ABCD\",\"version\":null", "version"),
                Arguments.of("\"code\":\"ABCD\",\"version\":\"0\"", "version"),
                Arguments.of("\"code\":\"ABCD\",\"version\":0.5", "version"));
    }

    @ParameterizedTest
    @MethodSource("invalidBodies")
    void invalidInputIsAFieldError(String fragment, String field) throws SQLException {
        Member m = member("PRINCIPAL");
        String before = state(m.schoolId());
        String body = fragment.contains("\"version\"") ? "{" + fragment + "}" : "{" + fragment + ",\"version\":0}";
        ExtractableResponse<Response> response = post(m, body);
        assertFieldErrors(response, "VALIDATION_FAILED", field);
        assertUnchanged(m.schoolId(), before);
    }

    @Test
    void missingFieldsAreReportedTogether() throws SQLException {
        Member m = member("PRINCIPAL");
        assertFieldErrors(post(m, "{}"), "VALIDATION_FAILED", "code", "version");
        assertFieldErrors(post(m, "{\"code\":\"ab\"}"), "VALIDATION_FAILED", "code", "version");
    }

    @Test
    void theCodeIsNeverTrimmedOrUpperCasedAndNeverEchoed() throws SQLException {
        Member m = member("PRINCIPAL");
        String before = state(m.schoolId());
        String lower = uniqueCode().toLowerCase(Locale.ROOT);
        ExtractableResponse<Response> response = post(m, body(lower, 0));
        assertFieldErrors(response, "VALIDATION_FAILED", "code");
        assertFalse(response.asString().contains(lower), response.asString());
        assertFieldErrors(post(m, body(" " + uniqueCode(), 0)), "VALIDATION_FAILED", "code");
        assertUnchanged(m.schoolId(), before);
    }

    @Test
    void boundaryLengthsAreAccepted() throws SQLException {
        Member a = member("PRINCIPAL");
        String four;
        do {
            // "Q" plus three base-36 characters: always a letter, never a reserved word.
            String digits = Long.toString(46_656 + Math.floorMod(System.nanoTime(), 1_632_960L), Character.MAX_RADIX);
            four = "Q" + digits.substring(digits.length() - 3).toUpperCase(Locale.ROOT);
        } while (db.count("SELECT COUNT(*) FROM schools WHERE code = ?", four) > 0);
        ExtractableResponse<Response> shortest = post(a, body(four, 0));
        assertEquals(200, shortest.statusCode(), shortest.asString());
        assertEquals(four, shortest.jsonPath().getString("code"));
        Member b = member("PRINCIPAL");
        String twenty = (uniqueCode() + "ZZZZZZZZZZZZZZZZZZZZ").substring(0, 20);
        ExtractableResponse<Response> response = post(b, body(twenty, 0));
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals(20, response.jsonPath().getString("code").length());
    }

    @ParameterizedTest
    @ValueSource(strings = {"{\"code\":\"ABCD\",", "[1,2]", "\"text\"", "null", ""})
    void malformedOrNonObjectBodyIsInvalidRequest(String body) throws SQLException {
        Member m = member("PRINCIPAL");
        String before = state(m.schoolId());
        ExtractableResponse<Response> response = post(m, body);
        assertProblem(response, 400, "INVALID_REQUEST");
        assertNull(response.jsonPath().get("fieldErrors"));
        assertUnchanged(m.schoolId(), before);
    }

    @ParameterizedTest
    @ValueSource(strings = {"text/plain", "application/merge-patch+json", "application/xml"})
    void otherContentTypesAreUnsupportedMediaType(String contentType) throws SQLException {
        Member m = member("PRINCIPAL");
        String before = state(m.schoolId());
        assertProblem(as(m.user(), m.schoolId()).contentType(contentType).body(body(uniqueCode(), 0)).when()
                .post(PATH).then().extract(), 415, "UNSUPPORTED_MEDIA_TYPE");
        assertUnchanged(m.schoolId(), before);
    }

    // --- AC4: uniqueness --------------------------------------------------------------------------------

    @Test
    void codeOfAnotherSchoolIsADuplicateInAnyCase() throws SQLException {
        Member m = member("PRINCIPAL");
        String before = state(m.schoolId());
        String taken = uniqueCode();
        String other = db.school("ACTIVE");
        // A legacy lower-case code in another school collides with the upper-case request.
        db.update("UPDATE schools SET code = ? WHERE id = ?", taken.toLowerCase(Locale.ROOT), other);
        ExtractableResponse<Response> response = post(m, body(taken, 0));
        assertProblem(response, 409, "DUPLICATE_CODE");
        assertEquals(List.of("code"), response.jsonPath().getList("fieldErrors.field"));
        assertUnchanged(m.schoolId(), before);

        // Also against another school's finalized code.
        Member first = member("PRINCIPAL");
        String code = uniqueCode();
        assertEquals(200, post(first, body(code, 0)).statusCode());
        assertProblem(post(m, body(code, 0)), 409, "DUPLICATE_CODE");
        assertUnchanged(m.schoolId(), before);
    }

    @Test
    void aConcurrentlyTakenCodeFailsOnTheUniqueKeyAsDuplicateCode() throws SQLException {
        // The pre-check is bypassed, as if another school took the code between check and update.
        PanacheSchoolProfileRepository real = (PanacheSchoolProfileRepository) ClientProxy
                .unwrap(schoolProfileRepository);
        QuarkusMock.installMockForType(new RacingRepository(real, false, false), SchoolProfileRepository.class);
        Member m = member("PRINCIPAL");
        String before = state(m.schoolId());
        String taken = uniqueCode();
        String other = db.school("ACTIVE");
        db.update("UPDATE schools SET code = ? WHERE id = ?", taken.toLowerCase(Locale.ROOT), other);

        ExtractableResponse<Response> response = post(m, body(taken, 0));
        assertProblem(response, 409, "DUPLICATE_CODE");
        assertEquals(List.of("code"), response.jsonPath().getList("fieldErrors.field"));
        assertFalse(response.asString().contains(taken.toLowerCase(Locale.ROOT)), response.asString());
        assertUnchanged(m.schoolId(), before);
    }

    @ParameterizedTest
    @ValueSource(booleans = {true, false})
    void aConcurrentChangeOfTheSchoolIsAConflict(boolean concurrentFinalization) throws SQLException {
        // The conditional UPDATE matched no row: another transaction finalized or changed the school.
        PanacheSchoolProfileRepository real = (PanacheSchoolProfileRepository) ClientProxy
                .unwrap(schoolProfileRepository);
        QuarkusMock.installMockForType(new RacingRepository(real, true, concurrentFinalization),
                SchoolProfileRepository.class);
        Member m = member("PRINCIPAL");
        String before = state(m.schoolId());
        assertProblem(post(m, body(uniqueCode(), 0)), 409,
                concurrentFinalization ? "SCHOOL_CODE_STATE_CONFLICT" : "VERSION_CONFLICT");
        assertUnchanged(m.schoolId(), before);
    }

    /**
     * The real repository, except that the uniqueness pre-check always passes and, when
     * {@code updateMatchesNothing}, the conditional update matches no row.
     */
    static class RacingRepository extends PanacheSchoolProfileRepository {

        private final PanacheSchoolProfileRepository real;
        private final boolean updateMatchesNothing;
        private final boolean finalizedMeanwhile;

        RacingRepository(PanacheSchoolProfileRepository real, boolean updateMatchesNothing,
                boolean finalizedMeanwhile) {
            this.real = real;
            this.updateMatchesNothing = updateMatchesNothing;
            this.finalizedMeanwhile = finalizedMeanwhile;
        }

        @Override
        public Optional<SchoolProfile> find(Long schoolId) {
            return real.find(schoolId);
        }

        @Override
        public Optional<RegisteredSchool> findRegistered(Long schoolId) {
            return real.findRegistered(schoolId);
        }

        @Override
        public PageResult<RegisteredSchool> page(String status, int page, int size) {
            return real.page(status, page, size);
        }

        @Override
        public boolean existsByCode(String code) {
            return real.existsByCode(code);
        }

        @Override
        public boolean existsByCodeOtherThan(String code, Long schoolId) {
            return false;
        }

        @Override
        public RegisteredSchool insert(SchoolProfile school) {
            return real.insert(school);
        }

        @Override
        public SchoolProfile update(SchoolProfile changed) {
            return real.update(changed);
        }

        @Override
        public Optional<SchoolProfile> finalizeCode(Long schoolId, long expectedVersion, String code,
                Instant finalizedAt) {
            return updateMatchesNothing ? Optional.empty()
                    : real.finalizeCode(schoolId, expectedVersion, code, finalizedAt);
        }

        @Override
        public boolean isCodeFinalizedForUpdate(Long schoolId) {
            return updateMatchesNothing ? finalizedMeanwhile : real.isCodeFinalizedForUpdate(schoolId);
        }
    }

    // --- AC5: once only -------------------------------------------------------------------------------

    @Test
    void secondAttemptIsAStateConflictEvenWithTheSameCode() throws SQLException {
        Member m = member("PRINCIPAL");
        String code = uniqueCode();
        assertEquals(200, post(m, body(code, 0)).statusCode());
        String after = state(m.schoolId());

        assertProblem(post(m, body(code, 1)), 409, "SCHOOL_CODE_STATE_CONFLICT");
        assertProblem(post(m, body(code, 0)), 409, "SCHOOL_CODE_STATE_CONFLICT");
        assertProblem(post(m, body(uniqueCode(), 1)), 409, "SCHOOL_CODE_STATE_CONFLICT");
        assertEquals(after, state(m.schoolId()));
        assertEquals(1, auditRows(m.schoolId()));
    }

    @Test
    void stateConflictIsCheckedBeforeUniqueness() throws SQLException {
        Member m = member("PRINCIPAL");
        assertEquals(200, post(m, body(uniqueCode(), 0)).statusCode());
        String taken = uniqueCode();
        String other = db.school("ACTIVE");
        db.update("UPDATE schools SET code = ? WHERE id = ?", taken, other);
        assertProblem(post(m, body(taken, 1)), 409, "SCHOOL_CODE_STATE_CONFLICT");
        assertEquals(1, auditRows(m.schoolId()));
    }

    @Test
    void anotherPrincipalOfTheSameSchoolCannotSetItAgain() throws SQLException {
        Member first = member("PRINCIPAL");
        Member second = memberOf(first.schoolId(), "PRINCIPAL");
        String code = uniqueCode();
        assertEquals(200, post(first, body(code, 0)).statusCode());
        assertProblem(post(second, body(uniqueCode(), 1)), 409, "SCHOOL_CODE_STATE_CONFLICT");
        assertEquals(code, code(first.schoolId()));
    }

    // --- AC6: optimistic locking ----------------------------------------------------------------------

    @Test
    void staleVersionIsAConflictAndChangesNothing() throws SQLException {
        Member m = member("PRINCIPAL");
        String before = state(m.schoolId());
        assertProblem(post(m, body(uniqueCode(), 7)), 409, "VERSION_CONFLICT");
        assertUnchanged(m.schoolId(), before);
    }

    @Test
    void theVersionIsSharedWithTheProfilePatch() throws SQLException {
        Member m = member("PRINCIPAL");
        assertEquals(200, as(m.user(), m.schoolId()).contentType(MERGE_PATCH)
                .body("{\"version\":0,\"name\":\"Renamed Before Code\"}").when().patch(PROFILE).statusCode());
        String before = state(m.schoolId());
        assertProblem(post(m, body(uniqueCode(), 0)), 409, "VERSION_CONFLICT");
        assertEquals(before, state(m.schoolId()));
        ExtractableResponse<Response> response = post(m, body(uniqueCode(), 1));
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals(2, response.jsonPath().getLong("version"));
        assertEquals("Renamed Before Code", response.jsonPath().getString("name"));
    }

    // --- AC7: audit and rollback ----------------------------------------------------------------------

    @Test
    void oneAuditRowWithTheOldAndNewCode() throws Exception {
        Member m = member("PRINCIPAL");
        String oldCode = code(m.schoolId());
        String code = uniqueCode();
        ExtractableResponse<Response> response = post(m, body(code, 0));
        assertEquals(200, response.statusCode(), response.asString());

        assertEquals(1, auditRows(m.schoolId()));
        assertEquals("SCHOOL_CODE_FINALIZED|SUCCESS|SCHOOL|" + m.schoolId() + "|" + m.user().id(),
                db.value("SELECT CONCAT_WS('|', action_code, outcome, entity_type, entity_id, actor_user_id)"
                        + " FROM audit_events WHERE school_id = ?", m.schoolId()));
        JsonNode before = JSON.readTree(db.value("SELECT before_json FROM audit_events WHERE school_id = ?",
                m.schoolId()));
        JsonNode after = JSON.readTree(db.value("SELECT after_json FROM audit_events WHERE school_id = ?",
                m.schoolId()));
        assertEquals(new TreeSet<>(Set.of("code")), keys(before));
        assertEquals(oldCode, before.get("code").asText());
        assertEquals(new TreeSet<>(Set.of("code", "codeFinalizedAt")), keys(after));
        assertEquals(code, after.get("code").asText());
        assertEquals(Instant.parse(response.jsonPath().getString("codeFinalizedAt")),
                Instant.parse(after.get("codeFinalizedAt").asText()));
    }

    @Test
    void deniedAndFailedAttemptsAreNotAudited() throws SQLException {
        Member admin = member("SCHOOL_ADMIN");
        Member principal = memberOf(admin.schoolId(), "PRINCIPAL");
        post(admin, body(uniqueCode(), 0));
        post(principal, body("abcd", 0));
        post(principal, body(uniqueCode(), 3));
        assertEquals(0, auditRows(admin.schoolId()));
    }

    @Test
    void anAuditFailureRollsTheCodeBack() throws SQLException {
        QuarkusMock.installMockForType(new FailingAudit(ClientProxy.unwrap(auditEventWriter)),
                AuditEventWriter.class);
        Member m = member("PRINCIPAL");
        String before = state(m.schoolId());
        String code = uniqueCode();
        ExtractableResponse<Response> response = post(m, body(code, 0));
        assertEquals(500, response.statusCode(), response.asString());
        assertUnchanged(m.schoolId(), before);
        assertEquals(0, db.count("SELECT COUNT(*) FROM schools WHERE code = ?", code));
    }

    /** Fails SCHOOL_CODE_FINALIZED after the code UPDATE ran. */
    static class FailingAudit extends PanacheAuditEventWriter {

        private final AuditEventWriter real;

        FailingAudit(AuditEventWriter real) {
            super(null);
            this.real = real;
        }

        @Override
        public void append(AuditEvent event) {
            if ("SCHOOL_CODE_FINALIZED".equals(event.actionCode())) {
                throw new IllegalStateException("simulated audit write failure");
            }
            real.append(event);
        }
    }

    // --- AC8 / AC11: the PATCH paths and the platform view -------------------------------------------

    @Test
    void profilePatchStillRefusesTheCodeAndKeepsTheFinalization() throws SQLException {
        Member m = member("SCHOOL_ADMIN", "PRINCIPAL");
        String code = uniqueCode();
        ExtractableResponse<Response> finalized = post(m, body(code, 0));
        assertEquals(200, finalized.statusCode());
        String finalizedAt = finalized.jsonPath().getString("codeFinalizedAt");

        assertFieldErrors(as(m.user(), m.schoolId()).contentType(MERGE_PATCH)
                .body("{\"version\":1,\"code\":\"" + uniqueCode() + "\"}").when().patch(PROFILE).then().extract(),
                "VALIDATION_FAILED", "code");
        // codeFinalizedAt is not a PATCH field: it is ignored like any unknown field.
        ExtractableResponse<Response> patched = as(m.user(), m.schoolId()).contentType(MERGE_PATCH)
                .body("{\"version\":1,\"name\":\"After Code School\",\"codeFinalizedAt\":null}").when().patch(PROFILE)
                .then().extract();
        assertEquals(200, patched.statusCode(), patched.asString());
        assertEquals(code, patched.jsonPath().getString("code"));
        assertEquals(finalizedAt, patched.jsonPath().getString("codeFinalizedAt"));
        assertEquals(code, code(m.schoolId()));
    }

    @Test
    void platformViewShowsTheFinalizationAndItsPatchCannotChangeTheCode() throws SQLException {
        TestUser platformAdmin = db.user("ACTIVE");
        db.platformAdmin(platformAdmin.id());
        Member m = member("PRINCIPAL");
        ExtractableResponse<Response> unset = given().header("Authorization", "Bearer " + platformAdmin.token())
                .when().get(PLATFORM + "/" + m.schoolId()).then().extract();
        assertEquals(200, unset.statusCode(), unset.asString());
        assertNull(unset.jsonPath().get("profile.codeFinalizedAt"));
        assertTrue(unset.jsonPath().getMap("profile").containsKey("codeFinalizedAt"));

        String code = uniqueCode();
        ExtractableResponse<Response> finalized = post(m, body(code, 0));
        assertEquals(200, finalized.statusCode());
        String finalizedAt = finalized.jsonPath().getString("codeFinalizedAt");

        ExtractableResponse<Response> view = given().header("Authorization", "Bearer " + platformAdmin.token())
                .when().get(PLATFORM + "/" + m.schoolId()).then().extract();
        assertEquals(200, view.statusCode(), view.asString());
        assertEquals(code, view.jsonPath().getString("profile.code"));
        assertEquals(finalizedAt, view.jsonPath().getString("profile.codeFinalizedAt"));
        assertTrue(Duration.between(Instant.parse(finalizedAt), Instant.now()).abs().toMinutes() < 5);

        assertFieldErrors(given().header("Authorization", "Bearer " + platformAdmin.token()).contentType(MERGE_PATCH)
                .body("{\"version\":1,\"code\":\"" + uniqueCode() + "\"}").when().patch(PLATFORM + "/" + m.schoolId())
                .then().extract(), "VALIDATION_FAILED", "code");
        ExtractableResponse<Response> patched = given().header("Authorization", "Bearer " + platformAdmin.token())
                .contentType(MERGE_PATCH).body("{\"version\":1,\"name\":\"Platform Renamed\"}").when()
                .patch(PLATFORM + "/" + m.schoolId()).then().extract();
        assertEquals(200, patched.statusCode(), patched.asString());
        assertEquals(code, patched.jsonPath().getString("profile.code"));
        assertEquals(finalizedAt, patched.jsonPath().getString("profile.codeFinalizedAt"));
    }

    private static Set<String> keys(JsonNode node) {
        Set<String> keys = new TreeSet<>();
        node.fieldNames().forEachRemaining(keys::add);
        return keys;
    }
}
