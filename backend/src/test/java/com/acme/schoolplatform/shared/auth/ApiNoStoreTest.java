package com.acme.schoolplatform.shared.auth;

import static org.junit.jupiter.api.Assertions.assertEquals;

import com.acme.schoolplatform.testsupport.OptOutCallsCurrentSchoolTestResource;
import com.acme.schoolplatform.testsupport.OutsideApiTestResource;
import com.acme.schoolplatform.testsupport.RawHttp;
import com.acme.schoolplatform.testsupport.SchoolScopedTestResource;
import com.acme.schoolplatform.testsupport.TenantRows;
import com.acme.schoolplatform.testsupport.TenantRows.TestUser;
import io.quarkus.test.junit.QuarkusTest;
import io.restassured.RestAssured;
import jakarta.inject.Inject;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.sql.DataSource;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/**
 * ADR-019: every /api response carries exactly one {@code Cache-Control: no-store}, whichever layer
 * produced it (HTTP authentication, JAX-RS routing, filters, exception mappers, unhandled errors).
 */
@QuarkusTest
class ApiNoStoreTest {

    private static final String SCOPED = SchoolScopedTestResource.PATH;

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

    private static RawHttp.Response send(String method, String path, String... headers) throws IOException {
        return RawHttp.send(RestAssured.port, method, path, headers);
    }

    private static void assertNoStoreOnce(RawHttp.Response response, int status) {
        assertEquals(status, response.status(), response.body());
        List<String> values = response.headers().stream().filter(h -> h[0].equalsIgnoreCase("Cache-Control"))
                .map(h -> h[1]).toList();
        assertEquals(List.of("no-store"), values, "status " + status);
    }

    @Test
    void everyApiOutcomeCarriesNoStoreExactlyOnce() throws Exception {
        String school = db.school("ACTIVE");
        TestUser user = db.user("ACTIVE");
        db.membership(school, user.id(), "ACTIVE", "TEACHER");
        String auth = "Authorization: Bearer " + user.token();

        assertNoStoreOnce(send("GET", SCOPED, auth, "X-School-Id: " + school), 200);
        assertNoStoreOnce(send("GET", SCOPED, auth), 400);
        assertNoStoreOnce(send("GET", SCOPED), 401);
        assertNoStoreOnce(send("GET", SCOPED, "Authorization: Bearer not-a-jwt"), 401);
        assertNoStoreOnce(send("GET", SCOPED, auth, "X-School-Id: 9007199254740991"), 403);
        assertNoStoreOnce(send("GET", "/api/v1/does/not/exist", auth), 404);
        assertNoStoreOnce(send("OPTIONS", SCOPED, auth), 405);
        assertNoStoreOnce(send("GET", OptOutCallsCurrentSchoolTestResource.PATH, auth), 500);
        assertNoStoreOnce(send("GET", "/api", auth), 404);
    }

    @Test
    void matrixParameterOnTheFirstSegmentDoesNotEscape() throws Exception {
        String school = db.school("ACTIVE");
        TestUser user = db.user("ACTIVE");
        db.membership(school, user.id(), "ACTIVE", "TEACHER");
        String auth = "Authorization: Bearer " + user.token();
        String path = "/api;x=1" + SCOPED.substring("/api".length());

        assertNoStoreOnce(send("GET", path), 401);
        assertNoStoreOnce(send("GET", path, auth), 400);
        assertNoStoreOnce(send("GET", path, auth, "X-School-Id: 9007199254740991"), 403);
        RawHttp.Response granted = send("GET", path, auth, "X-School-Id: " + school);
        assertNoStoreOnce(granted, 200);
        assertEquals(school, granted.body());
    }

    @Test
    void pathsOutsideApiAreUnaffected() throws Exception {
        RawHttp.Response response = send("GET", OutsideApiTestResource.PATH);
        assertEquals(200, response.status());
        assertEquals(null, response.header("Cache-Control"));
        assertEquals(null, send("GET", "/apix").header("Cache-Control"));
    }
}
