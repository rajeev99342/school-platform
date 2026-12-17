package com.acme.schoolplatform.identity.api;

import static com.acme.schoolplatform.testsupport.UnauthenticatedResponses.assertUnauthenticated;
import static io.restassured.RestAssured.given;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.acme.schoolplatform.shared.auth.SchoolContextRequestFilter;
import com.acme.schoolplatform.testsupport.RawHttp;
import com.acme.schoolplatform.testsupport.TenantRows;
import com.acme.schoolplatform.testsupport.TenantRows.TestUser;
import com.acme.schoolplatform.testsupport.TestTokens;
import com.acme.schoolplatform.testsupport.UserRows;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import io.micrometer.core.instrument.MeterRegistry;
import io.quarkus.test.junit.QuarkusTest;
import io.restassured.RestAssured;
import io.restassured.response.ExtractableResponse;
import io.restassured.response.Response;
import jakarta.inject.Inject;
import java.util.ArrayList;
import java.util.List;
import javax.sql.DataSource;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/**
 * M1-05 / ADR-020: GET /api/v1/me lists exactly the schools the X-School-Id check would accept,
 * takes no input, and reveals nothing about other users or schools. Fixtures are committed with
 * database-generated ids and removed after each test. Synthetic data only.
 */
@QuarkusTest
class CurrentUserResourceTest {

    static final String PATH = "/api/v1/me";
    private static final String HEADER = "X-School-Id";
    private static final ObjectMapper JSON = new ObjectMapper();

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
    void tearDown() throws Exception {
        db.cleanUp();
    }

    static ExtractableResponse<Response> me(TestUser user) {
        return given().header("Authorization", "Bearer " + user.token()).when().get(PATH).then().extract();
    }

    static JsonNode ok(ExtractableResponse<Response> response) throws Exception {
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals("application/json", response.contentType().split(";")[0]);
        return JSON.readTree(response.asString());
    }

    /** "schoolId|schoolName|ROLE,ROLE|status" per listed membership, in response order. */
    static List<String> memberships(JsonNode body) {
        List<String> result = new ArrayList<>();
        for (JsonNode m : body.get("memberships")) {
            List<String> roles = new ArrayList<>();
            m.get("roles").forEach(r -> roles.add(r.asText()));
            result.add(m.get("schoolId").asLong() + "|" + m.get("schoolName").asText() + "|"
                    + String.join(",", roles) + "|" + m.get("status").asText());
        }
        return result;
    }

    private double deniedCount() {
        return meterRegistry.counter(SchoolContextRequestFilter.DENIED_METRIC).count();
    }

    // --- listing -------------------------------------------------------------------------------

    @Test
    void noMembershipsReturnsEmptyList() throws Exception {
        TestUser user = db.user("ACTIVE");
        JsonNode body = ok(me(user));
        assertEquals(Long.parseLong(user.id()), body.get("userId").asLong());
        assertTrue(body.get("userId").isIntegralNumber(), "Id is a JSON integer");
        assertFalse(body.get("platformAdmin").asBoolean());
        assertTrue(body.get("memberships").isArray());
        assertEquals(0, body.get("memberships").size());
        assertFalse(body.has("email") || body.has("phone"), "removed in contract v1.1.0");
    }

    @Test
    void schoolsSortedByNameThenId() throws Exception {
        TestUser user = db.user("ACTIVE");
        String zeta = db.school("ACTIVE", "Zeta Sort School");
        String alphaFirst = db.school("ACTIVE", "Alpha Sort School");
        String alphaSecond = db.school("ACTIVE", "Alpha Sort School");
        String mid = db.school("ACTIVE", "Mid Sort School");
        // Inserted out of order on purpose.
        db.membership(alphaSecond, user.id(), "ACTIVE", "TEACHER");
        db.membership(zeta, user.id(), "ACTIVE", "STUDENT");
        db.membership(mid, user.id(), "ACTIVE", "PARENT");
        db.membership(alphaFirst, user.id(), "ACTIVE", "PRINCIPAL");

        assertEquals(List.of(
                alphaFirst + "|Alpha Sort School|PRINCIPAL|ACTIVE",
                alphaSecond + "|Alpha Sort School|TEACHER|ACTIVE",
                mid + "|Mid Sort School|PARENT|ACTIVE",
                zeta + "|Zeta Sort School|STUDENT|ACTIVE"), memberships(ok(me(user))));
    }

    @Test
    void multipleRolesInOneSchoolAggregatedInCatalogueOrder() throws Exception {
        TestUser user = db.user("ACTIVE");
        String school = db.school("ACTIVE");
        // Alphabetical order would be PARENT, SCHOOL_ADMIN, TEACHER; catalogue order differs.
        db.membership(school, user.id(), "ACTIVE", "TEACHER", "PARENT", "SCHOOL_ADMIN", "NON_TEACHING_STAFF");

        JsonNode body = ok(me(user));
        assertEquals(1, body.get("memberships").size());
        assertEquals("[\"SCHOOL_ADMIN\",\"TEACHER\",\"NON_TEACHING_STAFF\",\"PARENT\"]",
                body.get("memberships").get(0).get("roles").toString());
    }

    @Test
    void suspendedMembershipHidden() throws Exception {
        assertHiddenMembership("SUSPENDED");
    }

    @Test
    void removedMembershipHidden() throws Exception {
        assertHiddenMembership("REMOVED");
    }

    private void assertHiddenMembership(String status) throws Exception {
        TestUser user = db.user("ACTIVE");
        String visible = db.school("ACTIVE");
        db.membership(visible, user.id(), "ACTIVE", "TEACHER");
        db.membership(db.school("ACTIVE"), user.id(), status, "SCHOOL_ADMIN");
        assertEquals(List.of(visible), schoolIds(ok(me(user))));
    }

    @Test
    void suspendedSchoolHidden() throws Exception {
        assertHiddenSchool("SUSPENDED");
    }

    @Test
    void closedSchoolHidden() throws Exception {
        assertHiddenSchool("CLOSED");
    }

    private void assertHiddenSchool(String status) throws Exception {
        TestUser user = db.user("ACTIVE");
        String visible = db.school("ACTIVE");
        db.membership(visible, user.id(), "ACTIVE", "TEACHER");
        db.membership(db.school(status), user.id(), "ACTIVE", "PRINCIPAL");
        assertEquals(List.of(visible), schoolIds(ok(me(user))));
    }

    @Test
    void membershipWithNoOrOnlyUnknownRolesHidden() throws Exception {
        TestUser user = db.user("ACTIVE");
        String visible = db.school("ACTIVE");
        String noRoles = db.school("ACTIVE");
        String unknownOnly = db.school("ACTIVE");
        String mixed = db.school("ACTIVE", "ZZZ Mixed School");
        db.membership(visible, user.id(), "ACTIVE", "TEACHER");
        db.membership(noRoles, user.id(), "ACTIVE");
        String unknownMembership = db.membership(unknownOnly, user.id(), "ACTIVE");
        String mixedMembership = db.membership(mixed, user.id(), "ACTIVE", "PARENT");
        // The CHECK constraint forbids unknown codes; relax it briefly to simulate a catalogue change.
        db.update("ALTER TABLE membership_roles ALTER CHECK ck_membership_roles_role_code NOT ENFORCED");
        try {
            db.update("INSERT INTO membership_roles (school_id, membership_id, role_code) VALUES (?, ?, ?)",
                    unknownOnly, unknownMembership, "RETIRED_ROLE");
            db.update("INSERT INTO membership_roles (school_id, membership_id, role_code) VALUES (?, ?, ?)",
                    mixed, mixedMembership, "AAA_RETIRED_ROLE");
            List<String> listed = memberships(ok(me(user)));
            assertEquals(2, listed.size(), listed.toString());
            assertTrue(listed.get(0).startsWith(visible + "|"));
            assertEquals(mixed + "|ZZZ Mixed School|PARENT|ACTIVE", listed.get(1), "unknown codes never returned");
        } finally {
            db.update("DELETE FROM membership_roles WHERE role_code IN ('RETIRED_ROLE', 'AAA_RETIRED_ROLE')");
            db.update("ALTER TABLE membership_roles ALTER CHECK ck_membership_roles_role_code ENFORCED");
        }
    }

    @Test
    void platformAdminFlagTrueAndNoMembershipsEvenWithStrayMembership() throws Exception {
        TestUser admin = db.user("ACTIVE");
        db.platformAdmin(admin.id());
        JsonNode body = ok(me(admin));
        assertTrue(body.get("platformAdmin").asBoolean());
        assertEquals(0, body.get("memberships").size());

        // Q-ROLE-2: the database does not prevent this row; /me must still list nothing.
        db.membership(db.school("ACTIVE"), admin.id(), "ACTIVE", "PRINCIPAL");
        JsonNode stray = ok(me(admin));
        assertTrue(stray.get("platformAdmin").asBoolean());
        assertEquals(0, stray.get("memberships").size());
    }

    @Test
    void otherUsersMembershipsNeverShown() throws Exception {
        TestUser user = db.user("ACTIVE");
        TestUser other = db.user("ACTIVE");
        String shared = db.school("ACTIVE");
        String othersOnly = db.school("ACTIVE", "Others Only Hidden School");
        db.membership(shared, user.id(), "ACTIVE", "TEACHER");
        db.membership(shared, other.id(), "ACTIVE", "SCHOOL_ADMIN");
        db.membership(othersOnly, other.id(), "ACTIVE", "PRINCIPAL");

        JsonNode body = ok(me(user));
        assertEquals(List.of(shared + "|" + schoolName(body, 0) + "|TEACHER|ACTIVE"), memberships(body));
        assertEquals(Long.parseLong(user.id()), body.get("userId").asLong());
        assertFalse(schoolIds(body).contains(othersOnly));
        assertFalse(body.toString().contains("Others Only Hidden School"), "nothing about another user's school");
    }

    private static String schoolName(JsonNode body, int index) {
        return body.get("memberships").get(index).get("schoolName").asText();
    }

    private static List<String> schoolIds(JsonNode body) {
        List<String> ids = new ArrayList<>();
        body.get("memberships").forEach(m -> ids.add(m.get("schoolId").asText()));
        return ids;
    }

    // --- no input ------------------------------------------------------------------------------

    @Test
    void schoolIdHeaderIgnored() throws Exception {
        TestUser user = db.user("ACTIVE");
        String own = db.school("ACTIVE");
        String foreign = db.school("ACTIVE");
        db.membership(own, user.id(), "ACTIVE", "TEACHER");
        db.membership(foreign, db.user("ACTIVE").id(), "ACTIVE", "TEACHER");
        String auth = "Authorization: Bearer " + user.token();
        double deniedBefore = deniedCount();

        RawHttp.Response reference = RawHttp.send(RestAssured.port, "GET", PATH, auth);
        assertEquals(200, reference.status(), reference.body());
        List<RawHttp.Response> variants = List.of(
                RawHttp.send(RestAssured.port, "GET", PATH, auth, HEADER + ": not-a-number"),
                RawHttp.send(RestAssured.port, "GET", PATH, auth, HEADER + ": "),
                RawHttp.send(RestAssured.port, "GET", PATH, auth, HEADER + ": " + own, HEADER + ": " + foreign),
                RawHttp.send(RestAssured.port, "GET", PATH, auth, HEADER + ": " + foreign),
                RawHttp.send(RestAssured.port, "GET", PATH, auth, HEADER + ": 9007199254740991"),
                RawHttp.send(RestAssured.port, "GET", PATH, auth, HEADER + ": " + own));
        for (RawHttp.Response response : variants) {
            assertEquals(200, response.status(), response.body());
            assertEquals(reference.body(), response.body());
            assertFalse(response.body().contains("SCHOOL_ACCESS_DENIED"));
            assertFalse(response.body().contains("SCHOOL_CONTEXT_REQUIRED"));
        }
        assertEquals(deniedBefore, deniedCount(), "/me never counts as a school-context denial");
    }

    @Test
    void queryAndBodyIgnored() throws Exception {
        TestUser user = db.user("ACTIVE");
        TestUser other = db.user("ACTIVE");
        String own = db.school("ACTIVE");
        String foreign = db.school("ACTIVE");
        db.membership(own, user.id(), "ACTIVE", "TEACHER");
        db.membership(foreign, other.id(), "ACTIVE", "PRINCIPAL");
        String reference = me(user).asString();

        ExtractableResponse<Response> withQuery = given().header("Authorization", "Bearer " + user.token())
                .queryParam("userId", other.id()).queryParam("schoolId", foreign).queryParam("X-School-Id", foreign)
                .when().get(PATH).then().extract();
        assertEquals(200, withQuery.statusCode());
        assertEquals(reference, withQuery.asString());

        ExtractableResponse<Response> withBody = given().header("Authorization", "Bearer " + user.token())
                .contentType("application/json")
                .body("{\"userId\":" + other.id() + ",\"schoolId\":" + foreign + "}")
                .when().get(PATH).then().extract();
        assertEquals(200, withBody.statusCode(), withBody.asString());
        assertEquals(reference, withBody.asString());
    }

    // --- account status, authentication, caching -----------------------------------------------

    @Test
    void lockedUser403AccountInactive() throws Exception {
        assertAccountInactive(inactiveBody("LOCKED"));
    }

    @Test
    void disabledUser403AccountInactive() throws Exception {
        String disabled = inactiveBody("DISABLED");
        assertAccountInactive(disabled);
        assertEquals(inactiveBody("LOCKED"), disabled, "LOCKED and DISABLED are indistinguishable");
    }

    private String inactiveBody(String status) throws Exception {
        TestUser user = db.user(status);
        db.membership(db.school("ACTIVE"), user.id(), "ACTIVE", "TEACHER");
        ExtractableResponse<Response> response = given().header("Authorization", "Bearer " + user.token())
                .header(HEADER, "not-a-number").when().get(PATH).then().extract();
        assertEquals(403, response.statusCode());
        assertEquals("application/problem+json", response.contentType());
        assertEquals("no-store", response.header("Cache-Control"));
        return response.asString();
    }

    private static void assertAccountInactive(String body) throws Exception {
        JsonNode problem = JSON.readTree(body);
        assertEquals("ACCOUNT_INACTIVE", problem.get("code").asText());
        assertEquals(403, problem.get("status").asInt());
    }

    @Test
    void anonymous401() throws Exception {
        assertUnauthenticated(given().when().get(PATH).then().extract(), null);
    }

    @Test
    void expiredOrMalformedToken401WithTheSameProblem() throws Exception {
        String reference = given().when().get(PATH).then().extract().asString();
        String expired = TestTokens.expired(UserRows.uniqueSubject("me-expired"));
        for (String token : List.of(expired, "not-a-jwt")) {
            ExtractableResponse<Response> response = given().header("Authorization", "Bearer " + token)
                    .when().get(PATH).then().extract();
            assertUnauthenticated(response, token);
            assertEquals(reference, response.asString());
        }
    }

    @Test
    void responseIsNoStore() throws Exception {
        TestUser user = db.user("ACTIVE");
        RawHttp.Response response = RawHttp.send(RestAssured.port, "GET", PATH,
                "Authorization: Bearer " + user.token());
        assertEquals(200, response.status());
        List<String> values = response.headers().stream().filter(h -> h[0].equalsIgnoreCase("Cache-Control"))
                .map(h -> h[1]).toList();
        assertEquals(List.of("no-store"), values);
    }

    // --- fullName ------------------------------------------------------------------------------

    @Test
    void fullNameNullWhenDisplayNameNull() throws Exception {
        JsonNode body = ok(me(db.user("ACTIVE")));
        assertTrue(!body.has("fullName") || body.get("fullName").isNull(), body.toString());
        assertFalse(body.toString().contains("Synthetic Test Person"), "never from the token's name claim");
    }

    @Test
    void fullNameFromDisplayName() throws Exception {
        TestUser user = db.user("ACTIVE");
        db.update("UPDATE users SET display_name = ? WHERE id = ?", "Synthetic Display Name", user.id());
        assertEquals("Synthetic Display Name", ok(me(user)).get("fullName").asText());
    }

    // --- freshness -----------------------------------------------------------------------------

    @Test
    void membershipSuspensionVisibleOnNextRequest() throws Exception {
        TestUser user = db.user("ACTIVE");
        String school = db.school("ACTIVE");
        String membership = db.membership(school, user.id(), "ACTIVE", "TEACHER");
        assertEquals(List.of(school), schoolIds(ok(me(user))));

        db.update("UPDATE school_memberships SET status = 'SUSPENDED' WHERE id = ?", membership);
        assertEquals(List.of(), schoolIds(ok(me(user))));

        db.update("UPDATE school_memberships SET status = 'ACTIVE' WHERE id = ?", membership);
        assertEquals(List.of(school), schoolIds(ok(me(user))));

        db.update("UPDATE schools SET status = 'SUSPENDED' WHERE id = ?", school);
        assertEquals(List.of(), schoolIds(ok(me(user))));
    }
}
