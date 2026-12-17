package com.acme.schoolplatform.shared.auth;

import static io.restassured.RestAssured.given;
import static org.hamcrest.Matchers.equalTo;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.acme.schoolplatform.testsupport.NoPrincipalTestResource;
import com.acme.schoolplatform.testsupport.OptOutCallsCurrentSchoolTestResource;
import com.acme.schoolplatform.testsupport.OptOutTestResource;
import com.acme.schoolplatform.testsupport.RawHttp;
import com.acme.schoolplatform.testsupport.SchoolScopedTestResource;
import com.acme.schoolplatform.testsupport.TenantRows;
import com.acme.schoolplatform.testsupport.TenantRows.TestUser;
import io.micrometer.core.instrument.MeterRegistry;
import io.quarkus.test.junit.QuarkusTest;
import io.restassured.RestAssured;
import io.restassured.http.Header;
import io.restassured.response.ExtractableResponse;
import io.restassured.response.Response;
import io.restassured.specification.RequestSpecification;
import jakarta.inject.Inject;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.SortedSet;
import java.util.TreeSet;
import javax.sql.DataSource;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/**
 * M1-04 / ADR-019 end to end: X-School-Id is checked against the caller's ACTIVE membership in an
 * ACTIVE school on every /api request, with one indistinguishable 403 for every failure. Fixtures
 * are committed with database-generated ids and removed after each test. Synthetic data only.
 */
@QuarkusTest
class SchoolContextRequestFilterTest {

    private static final String SCOPED = SchoolScopedTestResource.PATH;
    private static final String HEADER = "X-School-Id";
    private static final String MAX_ID = "9007199254740991";

    @Inject
    DataSource dataSource;

    @Inject
    MeterRegistry meterRegistry;

    private TenantRows db;

    @BeforeEach
    void setUp() {
        db = new TenantRows(dataSource);
    }

    @AfterEach
    void tearDown() throws SQLException {
        db.cleanUp();
    }

    /** An ACTIVE user with an ACTIVE membership in a fresh ACTIVE school. */
    private record Member(TestUser user, String schoolId, String membershipId) {
    }

    private Member member(String... roles) throws SQLException {
        String school = db.school("ACTIVE");
        TestUser user = db.user("ACTIVE");
        String membership = db.membership(school, user.id(), "ACTIVE", roles);
        return new Member(user, school, membership);
    }

    private static RequestSpecification as(TestUser user) {
        return given().header("Authorization", "Bearer " + user.token());
    }

    private static ExtractableResponse<Response> get(TestUser user, String schoolId) {
        return as(user).header(HEADER, schoolId).when().get(SCOPED).then().extract();
    }

    private static void assertProblem(ExtractableResponse<Response> response, int status, String code) {
        assertEquals(status, response.statusCode(), response.asString());
        assertEquals("application/problem+json", response.contentType());
        assertEquals(code, response.jsonPath().getString("code"));
        assertEquals(status, response.jsonPath().getInt("status"));
    }

    private double deniedCount() {
        return meterRegistry.counter(SchoolContextRequestFilter.DENIED_METRIC).count();
    }

    // --- the happy path ------------------------------------------------------------------------

    @Test
    void memberGetsItsSchoolContext() throws SQLException {
        Member m = member("TEACHER");
        ExtractableResponse<Response> response = get(m.user(), m.schoolId());
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals(m.schoolId(), response.asString());
        assertEquals("no-store", response.header("Cache-Control"));
    }

    @Test
    void headerNameIsCaseInsensitive() throws SQLException {
        Member m = member("TEACHER");
        as(m.user()).header("x-school-id", m.schoolId()).when().get(SCOPED)
                .then().statusCode(200).body(equalTo(m.schoolId()));
    }

    // --- 400: absent, empty, repeated --------------------------------------------------------------

    @Test
    void missingHeaderIsBadRequest() throws SQLException {
        Member m = member("TEACHER");
        ExtractableResponse<Response> response = as(m.user()).when().get(SCOPED).then().extract();
        assertProblem(response, 400, SchoolContextRequiredException.CODE);
        assertEquals("Send exactly one X-School-Id header.", response.jsonPath().getString("detail"));
        assertEquals("no-store", response.header("Cache-Control"));
    }

    @Test
    void emptyHeaderIsBadRequest() throws Exception {
        Member m = member("TEACHER");
        assertProblem(get(m.user(), ""), 400, SchoolContextRequiredException.CODE);
        // Whitespace-only: the HTTP layer strips optional whitespace, leaving an empty value.
        RawHttp.Response blank = RawHttp.send(RestAssured.port, "GET", SCOPED,
                "Authorization: Bearer " + m.user().token(), HEADER + ":    ");
        assertEquals(400, blank.status(), blank.body());
        assertTrue(blank.body().contains(SchoolContextRequiredException.CODE));
    }

    @Test
    void repeatedHeaderIsBadRequestEvenWhenBothValuesAreValid() throws Exception {
        Member m = member("TEACHER");
        assertProblem(as(m.user()).header(HEADER, m.schoolId()).header(HEADER, m.schoolId())
                .when().get(SCOPED).then().extract(), 400, SchoolContextRequiredException.CODE);
        RawHttp.Response raw = RawHttp.send(RestAssured.port, "GET", SCOPED,
                "Authorization: Bearer " + m.user().token(), HEADER + ": " + m.schoolId(),
                "x-school-id: " + m.schoolId());
        assertEquals(400, raw.status(), raw.body());
    }

    @Test
    void commaSeparatedValueIsOneMalformedValue() throws SQLException {
        Member m = member("TEACHER");
        ExtractableResponse<Response> response = get(m.user(), m.schoolId() + "," + m.schoolId());
        // Actual behaviour: the value is not split on commas; the single raw value is not a canonical id.
        assertProblem(response, 403, SchoolAccessDeniedException.CODE);
    }

    // --- 403: one indistinguishable denial -----------------------------------------------------

    @Test
    void nonCanonicalIdsAreDenied() throws Exception {
        Member m = member("SCHOOL_ADMIN");
        String id = m.schoolId();
        List<String> values = List.of("0", "-" + id, "+" + id, "0" + id, "00" + id, id + ".0", "1e3", id + "e0",
                "abc", id + " " + id, "0x" + Long.toHexString(Long.parseLong(id)), "9007199254740992",
                "12345678901234567890", "-1", "' OR '1'='1");
        for (String value : values) {
            assertProblem(get(m.user(), value), 403, SchoolAccessDeniedException.CODE);
        }
        // Full-width digits (U+FF10..U+FF19) of the member's own id, sent as raw UTF-8 bytes.
        StringBuilder fullWidth = new StringBuilder();
        for (char c : id.toCharArray()) {
            fullWidth.append((char) ('０' + (c - '0')));
        }
        RawHttp.Response raw = RawHttp.send(RestAssured.port, "GET", SCOPED,
                "Authorization: Bearer " + m.user().token(), HEADER + ": " + fullWidth);
        assertEquals(403, raw.status(), raw.body());
        assertTrue(raw.body().contains(SchoolAccessDeniedException.CODE));
        assertEquals(200, get(m.user(), id).statusCode(), "fixture sanity");
    }

    @Test
    void surroundingWhitespaceIsStrippedByTheHttpLayer() throws Exception {
        // Actual Quarkus 3.40 / Vert.x behaviour: optional whitespace around a header value is removed
        // by the HTTP parser (RFC 9110 OWS), so the application sees the canonical value.
        Member m = member("TEACHER");
        for (String line : new String[] {HEADER + ":  " + m.schoolId() + "  ", HEADER + ":\t" + m.schoolId() + "\t"}) {
            RawHttp.Response raw = RawHttp.send(RestAssured.port, "GET", SCOPED,
                    "Authorization: Bearer " + m.user().token(), line);
            assertEquals(200, raw.status(), raw.body());
            assertEquals(m.schoolId(), raw.body());
        }
    }

    @Test
    void everyDenialCauseLooksExactlyTheSame() throws SQLException {
        Map<String, ExtractableResponse<Response>> denials = new LinkedHashMap<>();

        Member m = member("TEACHER");
        denials.put("malformed", get(m.user(), "abc"));
        denials.put("unknown school", get(m.user(), MAX_ID));
        denials.put("other school", get(m.user(), member("TEACHER").schoolId()));

        for (String status : new String[] {"SUSPENDED", "CLOSED"}) {
            String school = db.school(status);
            TestUser user = db.user("ACTIVE");
            db.membership(school, user.id(), "ACTIVE", "PRINCIPAL");
            denials.put(status + " school", get(user, school));
        }
        for (String status : new String[] {"SUSPENDED", "REMOVED"}) {
            String school = db.school("ACTIVE");
            TestUser user = db.user("ACTIVE");
            db.membership(school, user.id(), status, "SCHOOL_ADMIN");
            denials.put(status + " membership", get(user, school));
        }

        Member noRoles = member();
        denials.put("no roles", get(noRoles.user(), noRoles.schoolId()));

        Member admin = member("PRINCIPAL");
        db.platformAdmin(admin.user().id());
        denials.put("platform admin with a membership", get(admin.user(), admin.schoolId()));

        ExtractableResponse<Response> reference = denials.get("unknown school");
        assertProblem(reference, 403, SchoolAccessDeniedException.CODE);
        assertEquals("You do not have access to this school.", reference.jsonPath().getString("detail"));
        assertFalse(reference.asString().contains(MAX_ID), "no id in the body");
        assertNull(reference.jsonPath().get("instance"));
        for (Map.Entry<String, ExtractableResponse<Response>> denial : denials.entrySet()) {
            ExtractableResponse<Response> response = denial.getValue();
            assertEquals(403, response.statusCode(), denial.getKey());
            assertEquals(reference.asString(), response.asString(), denial.getKey() + ": body differs");
            assertEquals(reference.contentType(), response.contentType(), denial.getKey());
            assertEquals(headerNames(reference), headerNames(response), denial.getKey() + ": headers differ");
            assertEquals("no-store", response.header("Cache-Control"), denial.getKey());
        }
    }

    @Test
    void membershipWithOnlyUnknownRoleCodesIsDenied() throws SQLException {
        Member m = member();
        // The CHECK constraint forbids unknown codes; relax it briefly to simulate a catalogue change.
        db.update("ALTER TABLE membership_roles ALTER CHECK ck_membership_roles_role_code NOT ENFORCED");
        try {
            db.update("INSERT INTO membership_roles (school_id, membership_id, role_code) VALUES (?, ?, ?)",
                    m.schoolId(), m.membershipId(), "RETIRED_ROLE");
            ExtractableResponse<Response> response = get(m.user(), m.schoolId());
            assertProblem(response, 403, SchoolAccessDeniedException.CODE);
            assertEquals(get(m.user(), MAX_ID).asString(), response.asString());
        } finally {
            db.update("DELETE FROM membership_roles WHERE membership_id = ?", m.membershipId());
            db.update("ALTER TABLE membership_roles ALTER CHECK ck_membership_roles_role_code ENFORCED");
        }
    }

    @Test
    void suspensionTakesEffectOnTheNextRequestWithTheSameToken() throws SQLException {
        Member m = member("TEACHER");
        assertEquals(200, get(m.user(), m.schoolId()).statusCode());
        db.update("UPDATE school_memberships SET status = 'SUSPENDED' WHERE id = ?", m.membershipId());
        assertProblem(get(m.user(), m.schoolId()), 403, SchoolAccessDeniedException.CODE);
    }

    private static SortedSet<String> headerNames(ExtractableResponse<Response> response) {
        SortedSet<String> names = new TreeSet<>();
        for (Header header : response.headers()) {
            names.add(header.getName().toLowerCase(Locale.ROOT));
        }
        return names;
    }

    // --- permissions and request bodies --------------------------------------------------------

    @Test
    void postWithoutPermissionIsPermissionDenied() throws SQLException {
        Member m = member("TEACHER");
        ExtractableResponse<Response> response = as(m.user()).header(HEADER, m.schoolId())
                .contentType("application/json").body("{}").when().post(SCOPED).then().extract();
        assertProblem(response, 403, PermissionDeniedException.CODE);
    }

    @Test
    void postWithPermissionSucceeds() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        as(m.user()).header(HEADER, m.schoolId()).contentType("application/json").body("{\"name\":\"x\"}")
                .when().post(SCOPED).then().statusCode(201).body(equalTo(m.schoolId()));
    }

    @Test
    void deniedPostIsRejectedBeforeTheBodyIsRead() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        ExtractableResponse<Response> response = as(m.user()).header(HEADER, MAX_ID)
                .contentType("application/json").body("{not json").when().post(SCOPED).then().extract();
        assertProblem(response, 403, SchoolAccessDeniedException.CODE);
        ExtractableResponse<Response> missing = as(m.user())
                .contentType("application/json").body("{not json").when().post(SCOPED).then().extract();
        assertProblem(missing, 400, SchoolContextRequiredException.CODE);
    }

    @Test
    void headRequestOnAScopedGetRunsTheTenantCheck() throws SQLException {
        Member m = member("TEACHER");
        ExtractableResponse<Response> denied = as(m.user()).header(HEADER, MAX_ID).when().head(SCOPED)
                .then().extract();
        assertEquals(403, denied.statusCode());
        assertEquals(400, as(m.user()).when().head(SCOPED).then().extract().statusCode());
        assertEquals(200, as(m.user()).header(HEADER, m.schoolId()).when().head(SCOPED).then().extract()
                .statusCode());
    }

    // --- ordering with authentication and the active-user check --------------------------------

    @Test
    void lockedUserGetsAccountInactiveBeforeTheTenantCheck() throws SQLException {
        Member m = member("SCHOOL_ADMIN");
        db.update("UPDATE users SET status = 'LOCKED' WHERE id = ?", m.user().id());
        assertProblem(as(m.user()).when().get(SCOPED).then().extract(), 403, "ACCOUNT_INACTIVE");
        assertProblem(get(m.user(), m.schoolId()), 403, "ACCOUNT_INACTIVE");
        assertProblem(get(m.user(), "abc"), 403, "ACCOUNT_INACTIVE");
    }

    @Test
    void anonymousCallerIsUnauthenticated() throws SQLException {
        Member m = member("TEACHER");
        given().header(HEADER, m.schoolId()).when().get(SCOPED).then().statusCode(401);
        given().when().get(SCOPED).then().statusCode(401);
        given().when().get(OptOutTestResource.PATH).then().statusCode(401);
    }

    // --- V-D4: a resource that never touches CurrentPrincipal or CurrentSchool ------------------

    @Test
    void resourceWithoutPrincipalStillGetsBothChecks() throws SQLException {
        Member m = member("TEACHER");
        assertProblem(as(m.user()).when().get(NoPrincipalTestResource.PATH).then().extract(), 400,
                SchoolContextRequiredException.CODE);
        assertProblem(as(m.user()).header(HEADER, MAX_ID).when().get(NoPrincipalTestResource.PATH).then().extract(),
                403, SchoolAccessDeniedException.CODE);
        as(m.user()).header(HEADER, m.schoolId()).when().get(NoPrincipalTestResource.PATH)
                .then().statusCode(200).body(equalTo("ok"));

        db.update("UPDATE users SET status = 'LOCKED' WHERE id = ?", m.user().id());
        assertProblem(as(m.user()).header(HEADER, m.schoolId()).when().get(NoPrincipalTestResource.PATH).then()
                .extract(), 403, "ACCOUNT_INACTIVE");
    }

    // --- opt-out -------------------------------------------------------------------------------

    @Test
    void optOutMethodIgnoresTheHeader() throws SQLException {
        Member m = member("TEACHER");
        String other = member("TEACHER").schoolId();
        double before = deniedCount();
        List<ExtractableResponse<Response>> responses = new ArrayList<>();
        responses.add(as(m.user()).when().get(OptOutTestResource.PATH).then().extract());
        responses.add(as(m.user()).header(HEADER, "garbage").when().get(OptOutTestResource.PATH).then().extract());
        responses.add(as(m.user()).header(HEADER, other).when().get(OptOutTestResource.PATH).then().extract());
        responses.add(as(m.user()).header(HEADER, other).header(HEADER, "x").when().get(OptOutTestResource.PATH)
                .then().extract());
        for (ExtractableResponse<Response> response : responses) {
            assertEquals(200, response.statusCode(), response.asString());
            assertEquals(m.user().id(), response.asString());
        }
        assertEquals(before, deniedCount(), "opt-out requests are never counted as denials");
    }

    @Test
    void currentSchoolOnAnOptOutMethodIsAServerError() throws SQLException {
        Member m = member("TEACHER");
        assertEquals(500, as(m.user()).header(HEADER, m.schoolId()).when().get(OptOutCallsCurrentSchoolTestResource.PATH)
                .then().extract().statusCode());
    }

    // --- observability -------------------------------------------------------------------------

    @Test
    void denialsAreCountedWithoutTags() throws SQLException {
        Member m = member("TEACHER");
        double before = deniedCount();
        get(m.user(), MAX_ID);
        assertEquals(before + 1, deniedCount());
        as(m.user()).when().get(SCOPED);
        assertEquals(before + 2, deniedCount());
        get(m.user(), m.schoolId());
        assertEquals(before + 2, deniedCount(), "a granted request is not counted");
        assertTrue(meterRegistry.find(SchoolContextRequestFilter.DENIED_METRIC).counters().stream()
                .allMatch(c -> c.getId().getTags().isEmpty()));
    }
}
