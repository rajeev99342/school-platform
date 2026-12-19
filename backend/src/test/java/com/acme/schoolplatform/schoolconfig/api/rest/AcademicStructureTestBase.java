package com.acme.schoolplatform.schoolconfig.api.rest;

import static com.acme.schoolplatform.schoolconfig.api.rest.SchoolProfileResourceTest.as;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.acme.schoolplatform.testsupport.TenantRows;
import com.acme.schoolplatform.testsupport.TenantRows.TestUser;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import io.restassured.response.ExtractableResponse;
import io.restassured.response.Response;
import jakarta.inject.Inject;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import javax.sql.DataSource;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;

/** Shared fixtures and request helpers of the M2-02 resource tests (ADR-030). Synthetic data only. */
abstract class AcademicStructureTestBase {

    static final String JSON_UTF8 = "application/json; charset=UTF-8";
    static final ObjectMapper JSON = new ObjectMapper();
    static final String[] NO_READ = {"NON_TEACHING_STAFF", "STUDENT", "PARENT"};

    @Inject
    DataSource dataSource;

    TenantRows db;

    @BeforeEach
    void setUpRows() {
        db = new TenantRows(dataSource);
    }

    @AfterEach
    void tearDownRows() throws SQLException {
        db.cleanUp();
    }

    record Member(TestUser user, String schoolId) {
    }

    Member member(String role) throws SQLException {
        return memberOf(db.school("ACTIVE"), role);
    }

    Member memberOf(String school, String role) throws SQLException {
        TestUser user = db.user("ACTIVE");
        db.membership(school, user.id(), "ACTIVE", role);
        return new Member(user, school);
    }

    static ExtractableResponse<Response> get(Member m, String path) {
        return as(m.user(), m.schoolId()).when().get(path).then().extract();
    }

    static ExtractableResponse<Response> post(Member m, String path, String body) {
        return as(m.user(), m.schoolId()).contentType(JSON_UTF8).body(body).when().post(path).then().extract();
    }

    static ExtractableResponse<Response> patch(Member m, String path, String body) {
        return as(m.user(), m.schoolId()).contentType(SchoolProfileResourceTest.MERGE_PATCH).body(body).when()
                .patch(path).then().extract();
    }

    static String id(ExtractableResponse<Response> response) {
        assertTrue(response.statusCode() == 200 || response.statusCode() == 201, response.asString());
        return response.jsonPath().getString("id");
    }

    long auditRows(String school) throws SQLException {
        return db.count("SELECT COUNT(*) FROM audit_events WHERE school_id = ?", school);
    }

    List<String> auditActions(String school) throws SQLException {
        List<String> actions = new ArrayList<>();
        long n = auditRows(school);
        for (long i = 0; i < n; i++) {
            actions.add(db.value("SELECT action_code FROM audit_events WHERE school_id = ? ORDER BY id LIMIT 1 OFFSET "
                    + i, school));
        }
        return actions;
    }

    JsonNode lastAudit(String school, String column) throws Exception {
        String raw = db.value("SELECT " + column + " FROM audit_events WHERE school_id = ? ORDER BY id DESC LIMIT 1",
                school);
        return raw == null ? null : JSON.readTree(raw);
    }

    String lastAuditHeader(String school) throws SQLException {
        return db.value("SELECT CONCAT_WS('|', action_code, outcome, entity_type, entity_id, actor_user_id)"
                + " FROM audit_events WHERE school_id = ? ORDER BY id DESC LIMIT 1", school);
    }

    /** Same status and body for a foreign id as for a missing one (no existence oracle). */
    static void assertIndistinguishableNotFound(ExtractableResponse<Response> foreign,
            ExtractableResponse<Response> missing) {
        SchoolProfileResourceTest.assertProblem(foreign, 404, "NOT_FOUND");
        SchoolProfileResourceTest.assertProblem(missing, 404, "NOT_FOUND");
        assertEquals(missing.asString(), foreign.asString());
    }
}
