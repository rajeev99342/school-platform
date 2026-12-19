package com.acme.schoolplatform.shared.auth;

import static io.restassured.RestAssured.given;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNull;

import com.acme.schoolplatform.testsupport.OptOutTestResource;
import com.acme.schoolplatform.testsupport.PlatformOptOutTestResource;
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
import javax.sql.DataSource;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/**
 * ADR-028 runtime guard: a platform opt-out ({@link WithoutSchoolContext} without
 * {@code userLevel}) that answers 2xx without a successful {@link CurrentPlatformAdmin#require} is
 * turned into a 500 problem, for platform admins and everyone else; rejections are never changed.
 */
@QuarkusTest
class PlatformAccessGuardResponseFilterTest {

    private static final String PATH = PlatformOptOutTestResource.PATH;
    private static final ObjectMapper JSON = new ObjectMapper();

    @Inject
    DataSource dataSource;

    private TenantRows db;
    private TestUser admin;
    private TestUser member;

    @BeforeEach
    void setUp() throws SQLException {
        db = new TenantRows(dataSource);
        admin = db.user("ACTIVE");
        db.platformAdmin(admin.id());
        member = db.user("ACTIVE");
        String school = db.school("ACTIVE");
        db.membership(school, member.id(), "ACTIVE", "SCHOOL_ADMIN");
    }

    @AfterEach
    void tearDown() throws SQLException {
        db.cleanUp();
    }

    private static RequestSpecification as(TestUser user) {
        return given().header("Authorization", "Bearer " + user.token());
    }

    private static void assertServerErrorProblem(ExtractableResponse<Response> response) throws Exception {
        assertEquals(500, response.statusCode(), response.asString());
        assertEquals("application/problem+json", response.contentType().split(";")[0]);
        JsonNode body = JSON.readTree(response.asString());
        assertEquals(500, body.get("status").asInt());
        assertEquals("Internal Server Error", body.get("title").asText());
        assertFalse(response.asString().contains("unchecked"), response.asString());
        assertNull(response.header("Location"));
        assertEquals("no-store", response.header("Cache-Control"));
    }

    @Test
    void anUncheckedPlatformOptOutNeverAnswersSuccess() throws Exception {
        for (TestUser user : new TestUser[] {admin, member}) {
            assertServerErrorProblem(as(user).when().get(PATH + "/unchecked").then().extract());
            assertServerErrorProblem(as(user).header("X-School-Id", "1").when().get(PATH + "/unchecked").then()
                    .extract());
        }
    }

    @Test
    void anUncheckedCreatedAnswerLosesItsBodyAndLocation() throws Exception {
        assertServerErrorProblem(as(admin).when().post(PATH + "/unchecked").then().extract());
    }

    @Test
    void readingTheUserIdIsNotAGrant() throws Exception {
        assertServerErrorProblem(as(admin).when().get(PATH + "/user-id-only").then().extract());
    }

    @Test
    void rejectionsAreNeverChanged() throws Exception {
        ExtractableResponse<Response> notFound = as(admin).when().get(PATH + "/unchecked-not-found").then().extract();
        assertEquals(404, notFound.statusCode(), notFound.asString());
        assertEquals("NOT_FOUND", JSON.readTree(notFound.asString()).get("code").asText());

        ExtractableResponse<Response> denied = as(member).when().get(PATH + "/checked").then().extract();
        assertEquals(403, denied.statusCode(), denied.asString());
        assertEquals("PERMISSION_DENIED", JSON.readTree(denied.asString()).get("code").asText());

        assertEquals(401, given().when().get(PATH + "/unchecked").then().extract().statusCode());
    }

    @Test
    void aCheckedPlatformOptOutAnswersNormally() {
        ExtractableResponse<Response> response = as(admin).when().get(PATH + "/checked").then().extract();
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals(admin.id(), response.asString());
    }

    @Test
    void userLevelOptOutsAreExempt() {
        ExtractableResponse<Response> response = as(member).when().get(OptOutTestResource.PATH).then().extract();
        assertEquals(200, response.statusCode(), response.asString());
        assertEquals(member.id(), response.asString());
        assertEquals(200, as(member).when().get("/api/v1/me").then().extract().statusCode());
    }
}
