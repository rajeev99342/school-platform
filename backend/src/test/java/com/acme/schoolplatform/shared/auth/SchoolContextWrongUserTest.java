package com.acme.schoolplatform.shared.auth;

import static io.restassured.RestAssured.given;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;

import com.acme.schoolplatform.testsupport.SchoolScopedTestResource;
import com.acme.schoolplatform.testsupport.TenantRows;
import com.acme.schoolplatform.testsupport.TenantRows.TestUser;
import io.quarkus.test.junit.QuarkusTest;
import io.quarkus.test.junit.QuarkusTestProfile;
import io.quarkus.test.junit.TestProfile;
import io.restassured.response.ExtractableResponse;
import io.restassured.response.Response;
import jakarta.inject.Inject;
import java.sql.SQLException;
import java.util.Set;
import javax.sql.DataSource;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/** ADR-019: access resolved for another user is a server error (500), never an installed context. */
@QuarkusTest
@TestProfile(SchoolContextWrongUserTest.WrongUserResolver.class)
class SchoolContextWrongUserTest {

    public static class WrongUserResolver implements QuarkusTestProfile {

        @Override
        public Set<Class<?>> getEnabledAlternatives() {
            return Set.of(WrongUserSchoolAccessResolver.class);
        }
    }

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

    @Test
    void accessBelongingToAnotherUserIsRejected() throws SQLException {
        TestUser user = db.user("ACTIVE");
        ExtractableResponse<Response> response = given().header("Authorization", "Bearer " + user.token())
                .header("X-School-Id", "424242").when().get(SchoolScopedTestResource.PATH).then().extract();
        // Status only: the test profile renders stack traces in 500 bodies.
        assertEquals(500, response.statusCode());
        assertFalse(response.asString().startsWith("424242"), "the resource method must not have run");
    }
}
