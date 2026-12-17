package com.acme.schoolplatform.identity.infrastructure.persistence;

import com.acme.schoolplatform.identity.domain.OidcIdentity;
import com.acme.schoolplatform.identity.domain.User;
import com.acme.schoolplatform.identity.domain.UserRepository;
import io.quarkus.hibernate.orm.panache.PanacheRepositoryBase;
import jakarta.enterprise.context.ApplicationScoped;
import java.time.Instant;
import java.util.Optional;
import org.hibernate.jpa.HibernateHints;

@ApplicationScoped
public class PanacheUserRepository implements UserRepository, PanacheRepositoryBase<UserEntity, Long> {

    /**
     * Idempotent provisioning; the id comes from AUTO_INCREMENT (ADR-018). The NOT EXISTS guard makes
     * an existing identity insert nothing (0 rows), so a return of 1 means this call created the user.
     * ON DUPLICATE KEY UPDATE is the backstop for a concurrent insert that passes the guard: a no-op
     * instead of an error whose message would contain the subject. Unlike INSERT IGNORE it still
     * raises CHECK, NOT NULL and data-length violations. MySQL reads the target table through an
     * internal temporary table, which INSERT ... SELECT on the same table requires.
     */
    static final String INSERT_IF_ABSENT = """
            INSERT INTO users (oidc_issuer, oidc_subject, status, last_login_at)
            SELECT ?1, ?2, 'ACTIVE', ?3 FROM DUAL
            WHERE NOT EXISTS (SELECT 1 FROM users u WHERE u.oidc_issuer = ?1 AND u.oidc_subject = ?2)
            ON DUPLICATE KEY UPDATE id = users.id""";

    /**
     * Throttled last-login write. updated_at is assigned its own value so the ON UPDATE default
     * does not fire: a login is not a change to the user record. version and status are untouched.
     */
    static final String RECORD_LOGIN = """
            UPDATE users SET last_login_at = ?1, updated_at = updated_at
            WHERE id = ?2 AND status = 'ACTIVE' AND (last_login_at IS NULL OR last_login_at < ?3)""";

    @Override
    public Optional<User> findByIdentity(OidcIdentity identity) {
        return find("oidcIssuer = ?1 and oidcSubject = ?2", identity.issuer(), identity.subject())
                .withHint(HibernateHints.HINT_READ_ONLY, true)
                .firstResultOptional()
                .map(PanacheUserRepository::toDomain);
    }

    @Override
    public boolean insertIfAbsent(OidcIdentity identity, Instant now) {
        return getEntityManager().createNativeQuery(INSERT_IF_ABSENT)
                .setParameter(1, identity.issuer())
                .setParameter(2, identity.subject())
                .setParameter(3, now)
                .executeUpdate() == 1;
    }

    @Override
    public boolean recordLogin(Long userId, Instant now, Instant staleBefore) {
        return getEntityManager().createNativeQuery(RECORD_LOGIN)
                .setParameter(1, now)
                .setParameter(2, userId)
                .setParameter(3, staleBefore)
                .executeUpdate() > 0;
    }

    private static User toDomain(UserEntity entity) {
        return new User(entity.id, OidcIdentity.of(entity.oidcIssuer, entity.oidcSubject),
                entity.status, entity.displayName, entity.lastLoginAt);
    }
}
