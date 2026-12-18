package com.acme.schoolplatform.security;

import static com.acme.schoolplatform.testsupport.UnauthenticatedResponses.assertUnauthenticated;
import static io.restassured.RestAssured.given;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;

import com.acme.schoolplatform.testsupport.RawHttp;
import com.acme.schoolplatform.testsupport.TestTokens;
import io.quarkus.test.junit.QuarkusTest;
import io.restassured.RestAssured;
import io.restassured.response.ExtractableResponse;
import io.restassured.response.Response;
import java.util.List;
import org.junit.jupiter.api.Test;

/**
 * Regression for M0-R-010: everything under /api/ requires authentication in every profile.
 * BD-001: every such 401 is the contract's problem+json with code UNAUTHENTICATED.
 */
@QuarkusTest
class ApiDenyByDefaultTest {

    @Test
    void unauthenticatedApiRequestIsRejected() throws Exception {
        // OIDC bearer authentication is active in every profile (ADR-014), so the challenge is 401.
        assertUnauthenticated(given().when().get("/api/v1/me").then().extract(), null);
    }

    @Test
    void everyApiDepthAndMethodIsRejectedWithoutAToken() throws Exception {
        // M0-R-019: the root itself, a deep path and a non-GET method.
        assertUnauthenticated(given().when().get("/api").then().extract(), null);
        assertUnauthenticated(given().when().get("/api/v1/schools/1/students/2/guardians/3").then().extract(),
                null);
        assertUnauthenticated(given().contentType("application/json").body("{}").when().post("/api/v1/students")
                .then().extract(), null);
    }

    @Test
    void m2SchoolConfigEndpointsRejectMissingAndExpiredTokens() throws Exception {
        // M2-01: getSchoolProfile, updateSchoolProfile, listCampuses, createCampus, updateCampus.
        String expired = TestTokens.expired("deny-by-default-m2");
        for (String token : new String[] {null, expired}) {
            assertUnauthenticated(request(token).when().get("/api/v1/school/profile").then().extract(), token);
            assertUnauthenticated(request(token).contentType("application/merge-patch+json")
                    .body("{\"version\":0,\"name\":\"X School\"}").when().patch("/api/v1/school/profile")
                    .then().extract(), token);
            assertUnauthenticated(request(token).when().get("/api/v1/campuses").then().extract(), token);
            assertUnauthenticated(request(token).contentType("application/json")
                    .body("{\"code\":\"MAIN\",\"name\":\"Main\",\"address\":{}}").when().post("/api/v1/campuses")
                    .then().extract(), token);
            assertUnauthenticated(request(token).contentType("application/merge-patch+json")
                    .body("{\"version\":0}").when().patch("/api/v1/campuses/1").then().extract(), token);
            // M2-02: academic structure.
            for (String path : new String[] {"/api/v1/academic-years", "/api/v1/academic-years/1",
                    "/api/v1/grade-levels", "/api/v1/sections", "/api/v1/sections/1", "/api/v1/subjects"}) {
                assertUnauthenticated(request(token).when().get(path).then().extract(), token);
            }
            for (String path : new String[] {"/api/v1/academic-years", "/api/v1/academic-years/1/current",
                    "/api/v1/academic-years/1/archive", "/api/v1/grade-levels", "/api/v1/sections",
                    "/api/v1/sections/1/archive", "/api/v1/subjects"}) {
                assertUnauthenticated(request(token).contentType("application/json").body("{\"version\":0}").when()
                        .post(path).then().extract(), token);
            }
            for (String path : new String[] {"/api/v1/academic-years/1", "/api/v1/grade-levels/1",
                    "/api/v1/sections/1", "/api/v1/subjects/1"}) {
                assertUnauthenticated(request(token).contentType("application/merge-patch+json")
                        .body("{\"version\":0}").when().patch(path).then().extract(), token);
            }
        }
    }

    private static io.restassured.specification.RequestSpecification request(String token) {
        io.restassured.specification.RequestSpecification spec = given().header("X-School-Id", "1");
        return token == null ? spec : spec.header("Authorization", "Bearer " + token);
    }

    @Test
    void invalidAndExpiredTokensGetTheSameProblemAsNoToken() throws Exception {
        String reference = given().when().get("/api/v1/me").then().extract().asString();
        String expired = TestTokens.expired("deny-by-default-expired");
        for (String token : new String[] {expired, "not-a-jwt", expired.substring(0, expired.lastIndexOf('.'))}) {
            ExtractableResponse<Response> response = given().header("Authorization", "Bearer " + token)
                    .when().get("/api/v1/me").then().extract();
            assertUnauthenticated(response, token);
            assertEquals(reference, response.asString(), "one generic body for every cause");
        }
    }

    @Test
    void pathVariantsReachingApiGetTheSameProblem() throws Exception {
        // S-01: sent byte for byte, so no client normalises them first. The deny-by-default policy,
        // the no-store filter and the 401 body all use the same /api match on Vert.x's normalised
        // path: a matrix parameter on the first segment, a doubled leading slash and a
        // percent-encoded unreserved character all still count as /api.
        String expired = TestTokens.expired("deny-by-default-variant");
        for (String path : List.of("/api;x=1/v1/me", "//api/v1/me", "/%61pi/v1/me")) {
            assertUnauthenticated(RawHttp.send(RestAssured.port, "GET", path), null);
            assertUnauthenticated(RawHttp.send(RestAssured.port, "GET", path, "Authorization: Bearer " + expired),
                    expired);
        }
    }

    @Test
    void operationalEndpointsStayReachableInTestProfile() {
        given().when().get("/q/health").then().statusCode(200);
        given().when().get("/q/openapi").then().statusCode(200);
    }

    @Test
    void operationalEndpointsDoNotGetTheApiProblemBody() {
        // /q/* is outside the contract: an invalid token there keeps its current behaviour.
        ExtractableResponse<Response> response = given().header("Authorization", "Bearer not-a-jwt")
                .when().get("/q/health").then().extract();
        assertFalse(response.asString().contains("UNAUTHENTICATED"));
    }
}
