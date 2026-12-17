package com.acme.schoolplatform.integration.persistence;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

/**
 * Plain-JDBC fixtures for schema tests. Each test runs in one transaction that is rolled back
 * afterwards, so fixtures never leak between tests (MySQL rolls back only the failing statement on
 * a constraint error, so the transaction stays usable). Synthetic data only.
 */
final class SqlFixtures {

    static final String ISSUER = "https://issuer.example.test/realms/school-platform";

    static final int DUPLICATE_KEY = 1062;
    static final int FOREIGN_KEY_VIOLATION = 1452;
    static final int CHECK_VIOLATION = 3819;

    private final Connection connection;

    SqlFixtures(Connection connection) {
        this.connection = connection;
    }

    int update(String sql, Object... params) throws SQLException {
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            for (int i = 0; i < params.length; i++) {
                statement.setObject(i + 1, params[i]);
            }
            return statement.executeUpdate();
        }
    }

    /** Runs an INSERT and returns the AUTO_INCREMENT id MySQL assigned, as a decimal string. */
    String insertReturningId(String sql, Object... params) throws SQLException {
        try (PreparedStatement statement = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            for (int i = 0; i < params.length; i++) {
                statement.setObject(i + 1, params[i]);
            }
            statement.executeUpdate();
            try (ResultSet keys = statement.getGeneratedKeys()) {
                if (!keys.next()) {
                    throw new IllegalStateException("no generated id");
                }
                return Long.toString(keys.getLong(1));
            }
        }
    }

    void assertSqlError(int expectedErrorCode, String sql, Object... params) {
        SQLException error = assertThrows(SQLException.class, () -> update(sql, params));
        assertEquals(expectedErrorCode, error.getErrorCode(), error.getMessage());
    }

    void school(String id, String code, String status) throws SQLException {
        update("INSERT INTO schools (id, code, name, status) VALUES (?, ?, ?, ?)", id, code, "Test " + code, status);
    }

    void user(String id, String subject) throws SQLException {
        update("INSERT INTO users (id, oidc_issuer, oidc_subject) VALUES (?, ?, ?)", id, ISSUER, subject);
    }

    void membership(String id, String schoolId, String userId, String status) throws SQLException {
        update("INSERT INTO school_memberships (id, school_id, user_id, status) VALUES (?, ?, ?, ?)",
                id, schoolId, userId, status);
    }

    String newSchool(String code, String status) throws SQLException {
        return insertReturningId("INSERT INTO schools (code, name, status) VALUES (?, ?, ?)", code, "Test " + code,
                status);
    }

    String newUser(String subject) throws SQLException {
        return insertReturningId("INSERT INTO users (oidc_issuer, oidc_subject) VALUES (?, ?)", ISSUER, subject);
    }

    String newMembership(String schoolId, String userId, String status) throws SQLException {
        return insertReturningId("INSERT INTO school_memberships (school_id, user_id, status) VALUES (?, ?, ?)",
                schoolId, userId, status);
    }

    void role(String schoolId, String membershipId, String roleCode) throws SQLException {
        update("INSERT INTO membership_roles (school_id, membership_id, role_code) VALUES (?, ?, ?)",
                schoolId, membershipId, roleCode);
    }
}
