package com.acme.schoolplatform.identity.application;

import static io.restassured.RestAssured.given;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.acme.schoolplatform.identity.domain.OidcIdentity;
import com.acme.schoolplatform.identity.domain.User;
import com.acme.schoolplatform.identity.domain.UserStatus;
import com.acme.schoolplatform.testsupport.PrincipalTestResource;
import com.acme.schoolplatform.testsupport.TestTokens;
import com.acme.schoolplatform.testsupport.UserRows;
import io.micrometer.core.instrument.MeterRegistry;
import io.quarkus.test.junit.QuarkusTest;
import jakarta.inject.Inject;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.sql.SQLException;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.logging.Handler;
import java.util.logging.Level;
import java.util.logging.LogRecord;
import java.util.logging.Logger;
import javax.sql.DataSource;
import org.jboss.logmanager.formatters.PatternFormatter;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/** M1-02 provisioning rules at the use-case level, against the Dev Services MySQL database. */
@QuarkusTest
class ResolveCurrentUserTest {

    @Inject
    ResolveCurrentUser resolveCurrentUser;

    @Inject
    DataSource dataSource;

    @Inject
    MeterRegistry meterRegistry;

    private UserRows rows;

    @BeforeEach
    void setUp() {
        rows = new UserRows(dataSource);
    }

    private static Instant now() {
        return Instant.now().truncatedTo(ChronoUnit.MICROS);
    }

    @Test
    void provisioningAnExistingIdentityReturnsTheExistingUserWithoutError() throws Exception {
        String subject = UserRows.uniqueSubject("pre-existing");
        String existingId = rows.insert(subject, "ACTIVE", null);
        double provisionedBefore = provisionedCount();

        User user = resolveCurrentUser.provision(OidcIdentity.of(TestTokens.ISSUER, subject), now());

        assertEquals(existingId, user.id().toString(), "the concurrent winner's row is used");
        assertEquals(1, rows.countBySubject(subject));
        assertEquals(provisionedBefore, provisionedCount(), "not counted as a new user");
    }

    @Test
    void newIdentityIsProvisionedActiveWithNullDisplayNameAndCounted() throws Exception {
        String subject = UserRows.uniqueSubject("new");
        Instant now = now();
        double provisionedBefore = provisionedCount();

        User user = resolveCurrentUser.provision(OidcIdentity.of(TestTokens.ISSUER, subject), now);

        assertEquals(UserStatus.ACTIVE, user.status());
        UserRows.Row row = rows.bySubject(subject).orElseThrow();
        assertEquals(row.id(), user.id().toString(), "the id is the one MySQL assigned");
        assertEquals(null, row.displayName());
        assertEquals(now, row.lastLoginAt());
        assertEquals(provisionedBefore + 1, provisionedCount());
    }

    @Test
    void sameSubjectUnderTwoIssuersIsTwoUsers() throws Exception {
        String subject = UserRows.uniqueSubject("two-issuers");
        User a = resolveCurrentUser.resolve(OidcIdentity.of(TestTokens.ISSUER, subject));
        User b = resolveCurrentUser.resolve(OidcIdentity.of("https://other-issuer.example.test/realms/x", subject));
        User c = resolveCurrentUser.resolve(OidcIdentity.of(TestTokens.ISSUER, subject.toUpperCase()));

        assertEquals(3, List.of(a.id(), b.id(), c.id()).stream().distinct().count());
        assertEquals(a.id(), resolveCurrentUser.resolve(OidcIdentity.of(TestTokens.ISSUER, subject)).id());
    }

    @Test
    void idsAreAssignedByTheDatabaseInIncreasingOrder() throws Exception {
        // ADR-018: BIGINT AUTO_INCREMENT; the application never chooses a user id.
        User first = resolveCurrentUser.provision(OidcIdentity.of(TestTokens.ISSUER, UserRows.uniqueSubject("seq")),
                now());
        User second = resolveCurrentUser.provision(OidcIdentity.of(TestTokens.ISSUER, UserRows.uniqueSubject("seq")),
                now());

        assertTrue(first.id() > 0);
        assertTrue(second.id() > first.id());
    }

    @Test
    void provisioningStatementStillRaisesCheckViolations() {
        // Unlike INSERT IGNORE, the upsert form does not downgrade CHECK violations to warnings.
        String sql = "INSERT INTO users (oidc_issuer, oidc_subject, status, last_login_at)"
                + " SELECT ?, ?, 'INVITED', NULL FROM DUAL"
                + " WHERE NOT EXISTS (SELECT 1 FROM users u WHERE u.oidc_issuer = ? AND u.oidc_subject = ?)"
                + " ON DUPLICATE KEY UPDATE id = users.id";
        String subject = UserRows.uniqueSubject("check");
        SQLException error = assertThrows(SQLException.class, () -> rows.update(sql,
                TestTokens.ISSUER, subject, TestTokens.ISSUER, subject));
        assertEquals(3819, error.getErrorCode());
    }

    @Test
    void deadlockDetectionFollowsTheCauseChain() {
        SQLException deadlock = new SQLException("Deadlock found", "40001", 1213);
        assertTrue(ResolveCurrentUser.isDeadlock(new RuntimeException(new RuntimeException(deadlock))));
        assertFalse(ResolveCurrentUser.isDeadlock(new RuntimeException(new SQLException("dup", "23000", 1062))));
    }

    @Test
    void provisioningLogsNeverContainTheTokenSubjectOrAuthorizationHeader() throws Exception {
        String subject = UserRows.uniqueSubject("log-capture-subject");
        String token = TestTokens.withSubject(subject);
        String existingSubject = UserRows.uniqueSubject("log-capture-existing");
        rows.insert(existingSubject, "ACTIVE", null);
        String rejectedSubject = UserRows.uniqueSubject("log-capture-rejected");

        CapturingHandler handler = new CapturingHandler();
        Logger root = Logger.getLogger("");
        root.addHandler(handler);
        try {
            // New user over HTTP (provisioning path), the same user again, a duplicate provisioning
            // of an existing identity, and a rejected subject.
            given().header("Authorization", "Bearer " + token).when().get(PrincipalTestResource.PATH)
                    .then().statusCode(200);
            given().header("Authorization", "Bearer " + token).when().get(PrincipalTestResource.PATH)
                    .then().statusCode(200);
            resolveCurrentUser.provision(OidcIdentity.of(TestTokens.ISSUER, existingSubject), now());
            given().header("Authorization", "Bearer " + TestTokens.withSubject(rejectedSubject + " "))
                    .when().get(PrincipalTestResource.PATH).then().statusCode(401);
        } finally {
            root.removeHandler(handler);
        }

        String logs = handler.text();
        assertTrue(logs.contains("Provisioned user"), "capture works: provisioning was logged");
        assertTrue(logs.contains("SUBJECT:ILLEGAL_CHARACTER"), "only the rejection category is logged");
        for (String secret : List.of(subject, existingSubject, rejectedSubject, token, "Bearer ey")) {
            assertFalse(logs.contains(secret), "log output contains a secret or identifier");
        }
        assertFalse(logs.toLowerCase().contains("authorization:"));
    }

    private double provisionedCount() {
        return meterRegistry.counter(ResolveCurrentUser.PROVISIONED_COUNTER).count();
    }

    /** Collects every record (all levels) with its fully formatted message and stack trace. */
    static final class CapturingHandler extends Handler {
        /** "%s" formats the message with its parameters (no exception); replaces the deprecated
         *  ExtLogRecord.getFormattedMessage(). */
        private final PatternFormatter messageFormatter = new PatternFormatter("%s");
        private final List<String> lines = new CopyOnWriteArrayList<>();

        CapturingHandler() {
            setLevel(Level.ALL);
        }

        @Override
        public void publish(LogRecord record) {
            String message = messageFormatter.format(record);
            StringBuilder line = new StringBuilder(record.getLoggerName()).append(' ').append(message);
            if (record.getThrown() != null) {
                StringWriter trace = new StringWriter();
                record.getThrown().printStackTrace(new PrintWriter(trace));
                line.append('\n').append(trace);
            }
            lines.add(line.toString());
        }

        String text() {
            return String.join("\n", lines);
        }

        @Override
        public void flush() {
        }

        @Override
        public void close() {
        }
    }
}
