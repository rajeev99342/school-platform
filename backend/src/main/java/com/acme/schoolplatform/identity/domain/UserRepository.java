package com.acme.schoolplatform.identity.domain;

import java.time.Instant;
import java.util.Optional;

/** Persistence port for global users. Callers own the transaction boundaries. */
public interface UserRepository {

    /** Exact (issuer, subject) lookup. */
    Optional<User> findByIdentity(OidcIdentity identity);

    /**
     * Inserts an ACTIVE user with a NULL display name and a database-assigned id unless a row with
     * the same identity already exists. Never raises a duplicate-key error, so the duplicate value is
     * never logged. Any other constraint violation is raised.
     *
     * @return true when this call inserted the row
     */
    boolean insertIfAbsent(OidcIdentity identity, Instant now);

    /**
     * Sets last_login_at to {@code now} for an ACTIVE user whose last login is unknown or older than
     * {@code staleBefore}. Touches no other column (not version, status or updated_at).
     *
     * @return true when a row was updated
     */
    boolean recordLogin(Long userId, Instant now, Instant staleBefore);
}
