package com.acme.schoolplatform.identity.application;

import com.acme.schoolplatform.identity.domain.OidcIdentity;
import com.acme.schoolplatform.identity.domain.User;
import com.acme.schoolplatform.identity.domain.UserRepository;
import io.micrometer.core.instrument.Counter;
import io.micrometer.core.instrument.MeterRegistry;
import io.quarkus.narayana.jta.QuarkusTransaction;
import jakarta.enterprise.context.ApplicationScoped;
import java.sql.SQLException;
import java.time.Clock;
import java.time.Duration;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.Optional;
import java.util.function.Supplier;
import org.jboss.logging.Logger;

/**
 * M1-02: maps a validated (issuer, subject) to the global user, provisioning it on first login.
 *
 * <p>Every database step runs in its own new transaction, never in a caller's: a lookup in an
 * existing MySQL REPEATABLE READ snapshot would not see a row a concurrent request just committed,
 * and a failed statement could mark the caller's transaction rollback-only.
 *
 * <p>Status is read from the database on every call; there is no cross-request cache. Inactive
 * users are rejected without updating last_login_at.
 */
@ApplicationScoped
public class ResolveCurrentUser {

    /** last_login_at is written at most once per this interval per user. */
    static final Duration LOGIN_RECORD_INTERVAL = Duration.ofMinutes(15);
    static final String PROVISIONED_COUNTER = "identity.users.provisioned";

    private static final Logger LOG = Logger.getLogger(ResolveCurrentUser.class);
    private static final int MYSQL_DEADLOCK = 1213;
    private static final String SQLSTATE_SERIALIZATION_FAILURE = "40001";

    private final UserRepository users;
    private final Clock clock;
    private final Counter provisioned;

    public ResolveCurrentUser(UserRepository users, Clock clock, MeterRegistry meterRegistry) {
        this.users = users;
        this.clock = clock;
        this.provisioned = Counter.builder(PROVISIONED_COUNTER)
                .description("Users created on first authenticated login")
                .register(meterRegistry);
    }

    /**
     * @return the ACTIVE user for this identity
     * @throws AccountInactiveException when the user is LOCKED or DISABLED
     */
    public User resolve(OidcIdentity identity) {
        Instant now = now();
        User user = find(identity).orElseGet(() -> provision(identity, now));
        if (!user.isActive()) {
            throw new AccountInactiveException();
        }
        Instant staleBefore = now.minus(LOGIN_RECORD_INTERVAL);
        if (user.lastLoginAt() == null || user.lastLoginAt().isBefore(staleBefore)) {
            QuarkusTransaction.requiringNew().run(() -> users.recordLogin(user.id(), now, staleBefore));
        }
        return user;
    }

    /**
     * Inserts the user unless the identity already exists (a concurrent first login may have won),
     * then reads it back in a fresh transaction. One retry on a deadlock.
     */
    User provision(OidcIdentity identity, Instant now) {
        boolean inserted = withDeadlockRetry(() ->
                QuarkusTransaction.requiringNew().call(() -> users.insertIfAbsent(identity, now)));
        User user = find(identity).orElseThrow(() ->
                new IllegalStateException("Provisioned user could not be read back"));
        if (inserted) {
            provisioned.increment();
            LOG.debugf("Provisioned user %s", user.id());
        }
        return user;
    }

    private Optional<User> find(OidcIdentity identity) {
        Optional<User> found = QuarkusTransaction.requiringNew().call(() -> users.findByIdentity(identity));
        // Fail closed if the database matched a different value (e.g. PAD SPACE collation).
        if (found.isPresent() && !found.get().identity().equals(identity)) {
            throw new IllegalStateException("User lookup returned a different identity");
        }
        return found;
    }

    private Instant now() {
        // DATETIME(6): keep microsecond precision so stored and in-memory values compare equal.
        return clock.instant().truncatedTo(ChronoUnit.MICROS);
    }

    private static <T> T withDeadlockRetry(Supplier<T> action) {
        try {
            return action.get();
        } catch (RuntimeException e) {
            if (!isDeadlock(e)) {
                throw e;
            }
            LOG.debug("Deadlock while provisioning a user; retrying once");
            return action.get();
        }
    }

    static boolean isDeadlock(Throwable error) {
        for (Throwable t = error; t != null; t = t.getCause() == t ? null : t.getCause()) {
            if (t instanceof SQLException sql
                    && (sql.getErrorCode() == MYSQL_DEADLOCK
                            || SQLSTATE_SERIALIZATION_FAILURE.equals(sql.getSQLState()))) {
                return true;
            }
        }
        return false;
    }
}
