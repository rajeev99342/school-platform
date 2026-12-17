package com.acme.schoolplatform.testsupport;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.time.Instant;
import java.time.LocalDateTime;
import java.time.ZoneOffset;
import java.util.Optional;
import java.util.UUID;
import javax.sql.DataSource;

/**
 * Committed (autocommit) JDBC access to the users table for HTTP-level tests, which need rows the
 * application's own connections can see. Every test uses fresh random subjects, so rows from
 * different tests never collide. Synthetic data only.
 */
public final class UserRows {

    public record Row(String id, String issuer, String subject, String displayName, String status,
            Instant lastLoginAt, long version, Instant updatedAt) {
    }

    private final DataSource dataSource;

    public UserRows(DataSource dataSource) {
        this.dataSource = dataSource;
    }

    public static String uniqueSubject(String prefix) {
        return prefix + "-" + UUID.randomUUID();
    }

    public String insert(String subject, String status, Instant lastLoginAt) throws SQLException {
        return insert(TestTokens.ISSUER, subject, status, lastLoginAt);
    }

    public String insert(String issuer, String subject, String status, Instant lastLoginAt) throws SQLException {
        // The id comes from AUTO_INCREMENT (ADR-018).
        String sql = "INSERT INTO users (oidc_issuer, oidc_subject, status, last_login_at) VALUES (?, ?, ?, ?)";
        try (Connection c = dataSource.getConnection();
                PreparedStatement s = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            c.setAutoCommit(true);
            s.setObject(1, issuer);
            s.setObject(2, subject);
            s.setObject(3, status);
            s.setObject(4, lastLoginAt == null ? null : utc(lastLoginAt));
            s.executeUpdate();
            try (ResultSet keys = s.getGeneratedKeys()) {
                keys.next();
                return Long.toString(keys.getLong(1));
            }
        }
    }

    public int update(String sql, Object... params) throws SQLException {
        try (Connection c = dataSource.getConnection(); PreparedStatement s = c.prepareStatement(sql)) {
            c.setAutoCommit(true);
            for (int i = 0; i < params.length; i++) {
                s.setObject(i + 1, params[i]);
            }
            return s.executeUpdate();
        }
    }

    public void setStatus(String id, String status) throws SQLException {
        update("UPDATE users SET status = ? WHERE id = ?", status, id);
    }

    /** Rows whose subject matches exactly (BINARY comparison: no PAD SPACE equality). */
    public long countBySubject(String subject) throws SQLException {
        return count("SELECT COUNT(*) FROM users WHERE oidc_issuer = ? AND BINARY oidc_subject = BINARY ?",
                TestTokens.ISSUER, subject);
    }

    public long countAll() throws SQLException {
        return count("SELECT COUNT(*) FROM users");
    }

    public Optional<Row> bySubject(String subject) throws SQLException {
        return byQuery("SELECT * FROM users WHERE oidc_issuer = ? AND BINARY oidc_subject = BINARY ?",
                TestTokens.ISSUER, subject);
    }

    public Optional<Row> byId(String id) throws SQLException {
        return byQuery("SELECT * FROM users WHERE id = ?", id);
    }

    private Optional<Row> byQuery(String sql, Object... params) throws SQLException {
        try (Connection c = dataSource.getConnection(); PreparedStatement s = c.prepareStatement(sql)) {
            for (int i = 0; i < params.length; i++) {
                s.setObject(i + 1, params[i]);
            }
            try (ResultSet rs = s.executeQuery()) {
                if (!rs.next()) {
                    return Optional.empty();
                }
                Row row = new Row(rs.getString("id"), rs.getString("oidc_issuer"), rs.getString("oidc_subject"),
                        rs.getString("display_name"), rs.getString("status"),
                        instant(rs.getObject("last_login_at", LocalDateTime.class)), rs.getLong("version"),
                        instant(rs.getObject("updated_at", LocalDateTime.class)));
                if (rs.next()) {
                    throw new IllegalStateException("more than one row");
                }
                return Optional.of(row);
            }
        }
    }

    private long count(String sql, Object... params) throws SQLException {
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

    /** DATETIME(6) columns hold UTC wall-clock time (ADR-013). */
    public static LocalDateTime utc(Instant instant) {
        return LocalDateTime.ofInstant(instant, ZoneOffset.UTC);
    }

    private static Instant instant(LocalDateTime value) {
        return value == null ? null : value.toInstant(ZoneOffset.UTC);
    }
}
