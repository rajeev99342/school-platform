package com.acme.schoolplatform.integration.persistence;

import static com.acme.schoolplatform.integration.persistence.SqlFixtures.ISSUER;
import static org.junit.jupiter.api.Assertions.assertEquals;

import io.quarkus.test.junit.QuarkusTest;
import jakarta.inject.Inject;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import javax.sql.DataSource;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/**
 * M1-07: the V1 schema supports the GET /me query (ADR-011): the caller's ACTIVE memberships of
 * ACTIVE schools with aggregated roles, resolved from (iss, sub) only. M1-05 implements the endpoint.
 */
@QuarkusTest
class MeMembershipQueryTest {

    /** Candidate /me query; M1-05 may reshape it but must keep these semantics. */
    private static final String ME_QUERY = """
            SELECT s.id, s.name, GROUP_CONCAT(r.role_code ORDER BY r.role_code SEPARATOR ',') AS roles
            FROM users u
            JOIN school_memberships m ON m.user_id = u.id AND m.status = 'ACTIVE'
            JOIN schools s ON s.id = m.school_id AND s.status = 'ACTIVE'
            JOIN membership_roles r ON r.school_id = m.school_id AND r.membership_id = m.id
            WHERE u.oidc_issuer = ? AND u.oidc_subject = ? AND u.status = 'ACTIVE'
            GROUP BY s.id, s.name
            ORDER BY s.name
            """;

    private static final String SCHOOL_A = "2000001000001";
    private static final String SCHOOL_B = "2000001000002";
    private static final String SCHOOL_SUSPENDED = "2000001000003";
    private static final String MULTI_ROLE_USER = "2000002000001";
    private static final String SUSPENDED_MEMBER = "2000002000002";

    @Inject
    DataSource dataSource;

    private Connection connection;

    @BeforeEach
    void fixtures() throws SQLException {
        connection = dataSource.getConnection();
        connection.setAutoCommit(false);
        SqlFixtures db = new SqlFixtures(connection);
        db.school(SCHOOL_A, "T-ME-A", "ACTIVE");
        db.school(SCHOOL_B, "T-ME-B", "ACTIVE");
        db.school(SCHOOL_SUSPENDED, "T-ME-S", "SUSPENDED");
        db.user(MULTI_ROLE_USER, "me-multi-role");
        db.user(SUSPENDED_MEMBER, "me-suspended-member");

        // Multi-role user: TEACHER + PARENT in A, TEACHER in B, SCHOOL_ADMIN in a suspended school.
        db.membership("2000003000001", SCHOOL_A, MULTI_ROLE_USER, "ACTIVE");
        db.role(SCHOOL_A, "2000003000001", "TEACHER");
        db.role(SCHOOL_A, "2000003000001", "PARENT");
        db.membership("2000003000002", SCHOOL_B, MULTI_ROLE_USER, "ACTIVE");
        db.role(SCHOOL_B, "2000003000002", "TEACHER");
        db.membership("2000003000003", SCHOOL_SUSPENDED, MULTI_ROLE_USER, "ACTIVE");
        db.role(SCHOOL_SUSPENDED, "2000003000003", "SCHOOL_ADMIN");

        // Suspended membership in an active school.
        db.membership("2000003000004", SCHOOL_A, SUSPENDED_MEMBER, "SUSPENDED");
        db.role(SCHOOL_A, "2000003000004", "TEACHER");
    }

    @AfterEach
    void rollback() throws SQLException {
        connection.rollback();
        connection.close();
    }

    @Test
    void returnsActiveMembershipsWithAggregatedRolesAndHidesSuspendedSchools() throws SQLException {
        assertEquals(List.of(
                        SCHOOL_A + "|Test T-ME-A|PARENT,TEACHER",
                        SCHOOL_B + "|Test T-ME-B|TEACHER"),
                me(ISSUER, "me-multi-role"));
    }

    @Test
    void hidesSuspendedMembership() throws SQLException {
        assertEquals(List.of(), me(ISSUER, "me-suspended-member"));
    }

    @Test
    void identityIsIssuerAndSubjectOnly() throws SQLException {
        assertEquals(List.of(), me("https://other-issuer.example.test/realms/x", "me-multi-role"));
        assertEquals(List.of(), me(ISSUER, "ME-MULTI-ROLE"));
    }

    private List<String> me(String issuer, String subject) throws SQLException {
        List<String> rows = new ArrayList<>();
        try (PreparedStatement statement = connection.prepareStatement(ME_QUERY)) {
            statement.setString(1, issuer);
            statement.setString(2, subject);
            try (ResultSet rs = statement.executeQuery()) {
                while (rs.next()) {
                    rows.add(rs.getString(1) + "|" + rs.getString(2) + "|" + rs.getString(3));
                }
            }
        }
        return rows;
    }
}
