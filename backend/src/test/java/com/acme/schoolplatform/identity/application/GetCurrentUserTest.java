package com.acme.schoolplatform.identity.application;

import static io.restassured.RestAssured.given;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.acme.schoolplatform.shared.auth.SchoolAccessResolver;
import com.acme.schoolplatform.testsupport.TenantRows;
import com.acme.schoolplatform.testsupport.TenantRows.TestUser;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import io.quarkus.test.junit.QuarkusTest;
import io.restassured.response.ExtractableResponse;
import io.restassured.response.Response;
import jakarta.inject.Inject;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.TreeSet;
import javax.sql.DataSource;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/**
 * ADR-020 parity: over a matrix of membership, school, role and platform-admin states, GET /me
 * (served by {@link GetCurrentUser}) lists a school if and only if {@link SchoolAccessResolver}
 * (the X-School-Id check) grants access to it. Committed fixtures, removed after the test.
 */
@QuarkusTest
class GetCurrentUserTest {

    private static final ObjectMapper JSON = new ObjectMapper();

    @Inject
    SchoolAccessResolver resolver;

    @Inject
    DataSource dataSource;

    private TenantRows db;

    @BeforeEach
    void setUp() {
        db = new TenantRows(dataSource);
    }

    @AfterEach
    void tearDown() throws Exception {
        db.cleanUp();
    }

    @Test
    void listedMembershipsMatchSchoolAccessResolver() throws Exception {
        List<String> schools = new ArrayList<>();
        List<TestUser> users = new ArrayList<>();
        TestUser member = db.user("ACTIVE");
        TestUser other = db.user("ACTIVE");
        TestUser admin = db.user("ACTIVE");
        users.add(member);
        users.add(other);
        users.add(admin);

        String[] schoolStatuses = {"ACTIVE", "SUSPENDED", "CLOSED"};
        String[] membershipStatuses = {"ACTIVE", "SUSPENDED", "REMOVED"};
        String[][] roleSets = {{"TEACHER"}, {"PARENT", "STUDENT"}, {}, {"NON_TEACHING_STAFF"}};
        for (String schoolStatus : schoolStatuses) {
            for (String membershipStatus : membershipStatuses) {
                for (String[] roles : roleSets) {
                    String school = db.school(schoolStatus);
                    schools.add(school);
                    db.membership(school, member.id(), membershipStatus, roles);
                    db.membership(school, admin.id(), membershipStatus, roles);
                }
            }
        }
        String othersSchool = db.school("ACTIVE");
        schools.add(othersSchool);
        db.membership(othersSchool, other.id(), "ACTIVE", "PRINCIPAL");
        String unknownOnly = db.school("ACTIVE");
        schools.add(unknownOnly);
        String unknownMembership = db.membership(unknownOnly, member.id(), "ACTIVE");
        db.platformAdmin(admin.id());

        db.update("ALTER TABLE membership_roles ALTER CHECK ck_membership_roles_role_code NOT ENFORCED");
        try {
            db.update("INSERT INTO membership_roles (school_id, membership_id, role_code) VALUES (?, ?, ?)",
                    unknownOnly, unknownMembership, "RETIRED_ROLE");
            int accessible = 0;
            for (TestUser user : users) {
                Set<String> listed = listedSchools(user);
                Set<String> resolvable = new TreeSet<>();
                for (String school : schools) {
                    if (resolver.resolve(user.id(), school).isPresent()) {
                        resolvable.add(school);
                    }
                }
                assertEquals(resolvable, listed, "user " + users.indexOf(user));
                accessible += resolvable.size();
            }
            // Matrix sanity: 3 role sets grant access in the one ACTIVE/ACTIVE cell, plus the other user's school.
            assertEquals(4, accessible);
            assertTrue(listedSchools(admin).isEmpty());
            assertFalse(listedSchools(member).contains(unknownOnly));
        } finally {
            db.update("DELETE FROM membership_roles WHERE role_code = 'RETIRED_ROLE'");
            db.update("ALTER TABLE membership_roles ALTER CHECK ck_membership_roles_role_code ENFORCED");
        }
    }

    private static Set<String> listedSchools(TestUser user) throws Exception {
        ExtractableResponse<Response> response = given().header("Authorization", "Bearer " + user.token())
                .when().get("/api/v1/me").then().extract();
        assertEquals(200, response.statusCode(), response.asString());
        JsonNode body = JSON.readTree(response.asString());
        Set<String> ids = new TreeSet<>();
        body.get("memberships").forEach(m -> ids.add(m.get("schoolId").asText()));
        return ids;
    }
}
