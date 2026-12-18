package com.acme.schoolplatform.testsupport;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicLong;
import javax.sql.DataSource;

/**
 * Committed (autocommit) JDBC fixtures for HTTP-level tenant tests: schools, users, memberships and
 * roles with database-generated ids (ADR-018). Every row created is removed by {@link #cleanUp()}.
 * Synthetic data only.
 */
public final class TenantRows {

    private static final AtomicLong SEQ = new AtomicLong();

    private final DataSource dataSource;
    private final UserRows users;
    private final List<String> schoolIds = new ArrayList<>();
    private final List<String> userIds = new ArrayList<>();

    public TenantRows(DataSource dataSource) {
        this.dataSource = dataSource;
        this.users = new UserRows(dataSource);
    }

    /** A user with a fresh random subject; use {@link TestTokens#withSubject} with the returned subject. */
    public record TestUser(String id, String subject) {

        public String token() {
            return TestTokens.withSubject(subject);
        }
    }

    public String school(String status) throws SQLException {
        return school(status, null);
    }

    /** A school with the given name ({@code null}: a unique generated one). */
    public String school(String status, String name) throws SQLException {
        String code = "T-CTX-" + SEQ.incrementAndGet() + "-" + System.nanoTime();
        String id = insert("INSERT INTO schools (code, name, status) VALUES (?, ?, ?)", code,
                name == null ? "Test " + code : name, status);
        schoolIds.add(id);
        return id;
    }

    /** Registers a school created through the API, so {@link #cleanUp()} removes it with its rows. */
    public void track(String schoolId) {
        schoolIds.add(schoolId);
    }

    public TestUser user(String status) throws SQLException {
        String subject = UserRows.uniqueSubject("tenant");
        String id = users.insert(subject, status, null);
        userIds.add(id);
        return new TestUser(id, subject);
    }

    public String membership(String schoolId, String userId, String status, String... roles) throws SQLException {
        String id = insert("INSERT INTO school_memberships (school_id, user_id, status) VALUES (?, ?, ?)",
                schoolId, userId, status);
        for (String role : roles) {
            update("INSERT INTO membership_roles (school_id, membership_id, role_code) VALUES (?, ?, ?)",
                    schoolId, id, role);
        }
        return id;
    }

    /** A campus inserted directly (bypassing the application rules), for state-rule and IDOR tests. */
    public String campus(String schoolId, String code, boolean isDefault, String status) throws SQLException {
        return insert("INSERT INTO campuses (school_id, code, name, is_default, status) VALUES (?, ?, ?, ?, ?)",
                schoolId, code, "Campus " + code, isDefault, status);
    }

    /** An academic year inserted directly (bypassing the application rules). */
    public String year(String schoolId, String name, String startsOn, String endsOn, boolean current, String status)
            throws SQLException {
        return insert("INSERT INTO academic_years (school_id, name, starts_on, ends_on, is_current, status)"
                + " VALUES (?, ?, ?, ?, ?, ?)", schoolId, name, startsOn, endsOn, current, status);
    }

    public String grade(String schoolId, String code, int displayOrder, String status) throws SQLException {
        return insert("INSERT INTO grade_levels (school_id, code, name, display_order, status) VALUES (?, ?, ?, ?, ?)",
                schoolId, code, "Grade " + code, displayOrder, status);
    }

    public String section(String schoolId, String yearId, String gradeId, String campusId, String name,
            String status) throws SQLException {
        return insert("INSERT INTO sections (school_id, academic_year_id, grade_level_id, campus_id, name, status)"
                + " VALUES (?, ?, ?, ?, ?, ?)", schoolId, yearId, gradeId, campusId, name, status);
    }

    public String subject(String schoolId, String code, String status) throws SQLException {
        return insert("INSERT INTO subjects (school_id, code, name, status) VALUES (?, ?, ?, ?)", schoolId, code,
                "Subject " + code, status);
    }

    public void platformAdmin(String userId) throws SQLException {
        update("INSERT INTO platform_admins (user_id) VALUES (?)", userId);
    }

    public int update(String sql, Object... params) throws SQLException {
        return users.update(sql, params);
    }

    public void cleanUp() throws SQLException {
        for (String school : schoolIds) {
            // Test-only: audit_events is append-only in production.
            update("DELETE FROM audit_events WHERE school_id = ?", school);
            update("DELETE FROM sections WHERE school_id = ?", school);
            update("DELETE FROM academic_years WHERE school_id = ?", school);
            update("DELETE FROM grade_levels WHERE school_id = ?", school);
            update("DELETE FROM subjects WHERE school_id = ?", school);
            update("DELETE FROM campuses WHERE school_id = ?", school);
            update("DELETE FROM membership_roles WHERE school_id = ?", school);
            update("DELETE FROM school_memberships WHERE school_id = ?", school);
        }
        for (String user : userIds) {
            update("DELETE FROM audit_events WHERE actor_user_id = ?", user);
            update("DELETE FROM platform_admins WHERE user_id = ?", user);
            update("DELETE FROM users WHERE id = ?", user);
        }
        for (String school : schoolIds) {
            update("DELETE FROM schools WHERE id = ?", school);
        }
        schoolIds.clear();
        userIds.clear();
    }

    public long count(String sql, Object... params) throws SQLException {
        try (Connection c = dataSource.getConnection(); PreparedStatement s = c.prepareStatement(sql)) {
            for (int i = 0; i < params.length; i++) {
                s.setObject(i + 1, params[i]);
            }
            try (ResultSet rs = s.executeQuery()) {
                rs.next();
                return rs.getLong(1);
            }
        }
    }

    /** The first column of the single row of {@code sql}, as a string (null for SQL NULL or no row). */
    public String value(String sql, Object... params) throws SQLException {
        try (Connection c = dataSource.getConnection(); PreparedStatement s = c.prepareStatement(sql)) {
            for (int i = 0; i < params.length; i++) {
                s.setObject(i + 1, params[i]);
            }
            try (ResultSet rs = s.executeQuery()) {
                return rs.next() ? rs.getString(1) : null;
            }
        }
    }

    private String insert(String sql, Object... params) throws SQLException {
        try (Connection c = dataSource.getConnection();
                PreparedStatement s = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            c.setAutoCommit(true);
            for (int i = 0; i < params.length; i++) {
                s.setObject(i + 1, params[i]);
            }
            s.executeUpdate();
            try (ResultSet keys = s.getGeneratedKeys()) {
                if (!keys.next()) {
                    throw new IllegalStateException("no generated id");
                }
                return Long.toString(keys.getLong(1));
            }
        }
    }
}
