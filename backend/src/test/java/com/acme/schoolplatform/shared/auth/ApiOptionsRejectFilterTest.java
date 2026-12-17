package com.acme.schoolplatform.shared.auth;

import static io.restassured.RestAssured.given;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertNull;

import com.acme.schoolplatform.testsupport.OutsideApiTestResource;
import com.acme.schoolplatform.testsupport.SchoolScopedTestResource;
import com.acme.schoolplatform.testsupport.TenantRows;
import com.acme.schoolplatform.testsupport.TenantRows.TestUser;
import io.quarkus.test.junit.QuarkusTest;
import io.restassured.response.ExtractableResponse;
import io.restassured.response.Response;
import jakarta.inject.Inject;
import java.sql.SQLException;
import javax.sql.DataSource;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/** ADR-019 / M1-02 V-D1: automatic OPTIONS on /api never answers with an Allow list. */
@QuarkusTest
class ApiOptionsRejectFilterTest {

    @Inject
    DataSource dataSource;

    private TenantRows db;

    @BeforeEach
    void setUp() {
        db = new TenantRows(dataSource);
    }

    @AfterEach
    void tearDown() throws SQLException {
        db.cleanUp();
    }

    private static ExtractableResponse<Response> options(TestUser user, String path) {
        return given().header("Authorization", "Bearer " + user.token()).when().options(path).then().extract();
    }

    private static void assertRejected(ExtractableResponse<Response> response) {
        assertEquals(405, response.statusCode(), response.asString());
        assertEquals("application/problem+json", response.contentType());
        assertEquals(MethodNotAllowedException.CODE, response.jsonPath().getString("code"));
        assertNull(response.header("Allow"));
        assertEquals("no-store", response.header("Cache-Control"));
    }

    @Test
    void optionsIsRejectedForAnActiveUser() throws SQLException {
        TestUser user = db.user("ACTIVE");
        assertRejected(options(user, SchoolScopedTestResource.PATH));
        assertRejected(options(user, "/api/v1/does/not/exist"));
    }

    @Test
    void optionsIsRejectedForALockedUser() throws SQLException {
        TestUser user = db.user("LOCKED");
        assertRejected(options(user, SchoolScopedTestResource.PATH));
    }

    @Test
    void anonymousOptionsIsStoppedByTheAuthenticationPolicy() {
        // Actual behaviour: the HTTP permission policy for /api/* answers 401 before JAX-RS runs.
        given().when().options(SchoolScopedTestResource.PATH).then().statusCode(401);
    }

    @Test
    void optionsOutsideApiIsUnaffected() {
        ExtractableResponse<Response> response = given().when().options(OutsideApiTestResource.PATH).then().extract();
        assertNotEquals(405, response.statusCode());
        assertNull(response.header("Cache-Control"));
    }
}
