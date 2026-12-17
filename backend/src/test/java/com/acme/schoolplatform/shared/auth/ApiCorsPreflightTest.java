package com.acme.schoolplatform.shared.auth;

import static io.restassured.RestAssured.given;
import static org.hamcrest.Matchers.containsStringIgnoringCase;
import static org.hamcrest.Matchers.equalTo;

import com.acme.schoolplatform.testsupport.SchoolScopedTestResource;
import io.quarkus.test.junit.QuarkusTest;
import io.quarkus.test.junit.QuarkusTestProfile;
import io.quarkus.test.junit.TestProfile;
import java.util.Map;
import org.junit.jupiter.api.Test;

/**
 * ADR-019: rejecting OPTIONS in JAX-RS must not break CORS. With CORS enabled (as in dev and prod),
 * a browser preflight is answered by the Vert.x CORS handler before authentication and JAX-RS.
 */
@QuarkusTest
@TestProfile(ApiCorsPreflightTest.CorsEnabled.class)
class ApiCorsPreflightTest {

    static final String ORIGIN = "http://localhost:3000";

    public static class CorsEnabled implements QuarkusTestProfile {

        @Override
        public Map<String, String> getConfigOverrides() {
            return Map.of(
                    "quarkus.http.cors.enabled", "true",
                    "quarkus.http.cors.origins", ORIGIN,
                    "quarkus.http.cors.methods", "GET,POST,PUT,PATCH,DELETE,OPTIONS",
                    "quarkus.http.cors.headers", "accept,authorization,content-type,x-school-id");
        }
    }

    @Test
    void preflightIsAnsweredByTheCorsHandler() {
        given().header("Origin", ORIGIN)
                .header("Access-Control-Request-Method", "POST")
                .header("Access-Control-Request-Headers", "authorization,content-type,x-school-id")
                .when().options(SchoolScopedTestResource.PATH)
                .then()
                .statusCode(200)
                .header("Access-Control-Allow-Origin", equalTo(ORIGIN))
                .header("Access-Control-Allow-Headers", containsStringIgnoringCase("x-school-id"));
    }
}
