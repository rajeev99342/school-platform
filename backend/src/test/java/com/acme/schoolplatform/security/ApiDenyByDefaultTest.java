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
    void operationalEndpointsStayReachableInTestProfile() {
        given().when().get("/q/health").then().statusCode(200);
        given().when().get("/q/openapi").then().statusCode(200);
    }
}
