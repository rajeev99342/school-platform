package com.acme.schoolplatform.security;

import static io.restassured.RestAssured.given;

import static org.hamcrest.Matchers.startsWith;

import io.quarkus.test.junit.QuarkusTest;
import org.junit.jupiter.api.Test;

/** Regression for M0-R-010: everything under /api/ requires authentication in every profile. */
@QuarkusTest
class ApiDenyByDefaultTest {

    @Test
    void unauthenticatedApiRequestIsRejected() {
        // OIDC bearer authentication is active in every profile (ADR-014), so the challenge is 401.
        given().when().get("/api/v1/me")
                .then()
                .statusCode(401)
                .header("WWW-Authenticate", startsWith("Bearer"));
    }

    @Test
    void everyApiDepthAndMethodIsRejectedWithoutAToken() {
        // M0-R-019: the root itself, a deep path and a non-GET method.
        given().when().get("/api").then().statusCode(401).header("WWW-Authenticate", startsWith("Bearer"));
        given().when().get("/api/v1/schools/1/students/2/guardians/3").then().statusCode(401)
                .header("WWW-Authenticate", startsWith("Bearer"));
        given().contentType("application/json").body("{}").when().post("/api/v1/students").then().statusCode(401)
                .header("WWW-Authenticate", startsWith("Bearer"));
    }

    @Test
    void operationalEndpointsStayReachableInTestProfile() {
        given().when().get("/q/health").then().statusCode(200);
        given().when().get("/q/openapi").then().statusCode(200);
    }
}
