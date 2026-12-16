package com.acme.schoolplatform.security;

import static io.restassured.RestAssured.given;

import static org.junit.jupiter.api.Assertions.assertTrue;

import io.quarkus.test.junit.QuarkusTest;
import org.junit.jupiter.api.Test;

/** Regression for M0-R-010: everything under /api/ requires authentication in every profile. */
@QuarkusTest
class ApiDenyByDefaultTest {

    @Test
    void unauthenticatedApiRequestIsRejected() {
        // %test has OIDC disabled, so there is no authentication mechanism to issue a challenge
        // and Quarkus returns 403 rather than 401. The strict-401 assertion is tracked for M1-01,
        // when OIDC/Keycloak Dev Services are enabled in tests. Never 404 (unprotected) or 2xx.
        int status = given().when().get("/api/v1/me").then().extract().statusCode();
        assertTrue(status == 401 || status == 403, "Expected 401 or 403 but was " + status);
    }

    @Test
    void operationalEndpointsStayReachableInTestProfile() {
        given().when().get("/q/health").then().statusCode(200);
        given().when().get("/q/openapi").then().statusCode(200);
    }
}
