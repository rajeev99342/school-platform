package com.acme.schoolplatform.identity.infrastructure.persistence;

import com.acme.schoolplatform.identity.domain.UserStatus;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import jakarta.persistence.Version;
import java.time.Instant;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

/**
 * Maps the Flyway-owned {@code users} table (V1). created_at/updated_at are database-managed and
 * not mapped. Inserts and last-login updates use targeted SQL in {@link PanacheUserRepository};
 * the read path never merges this entity.
 */
@Entity
@Table(name = "users")
public class UserEntity {

    /** BIGINT AUTO_INCREMENT (ADR-018). */
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id", nullable = false, updatable = false)
    public Long id;

    @Column(name = "oidc_issuer", length = 255, nullable = false, updatable = false)
    public String oidcIssuer;

    @Column(name = "oidc_subject", length = 255, nullable = false, updatable = false)
    public String oidcSubject;

    @Column(name = "display_name", length = 180)
    public String displayName;

    @Enumerated(EnumType.STRING)
    @JdbcTypeCode(SqlTypes.VARCHAR)
    @Column(name = "status", length = 20, nullable = false)
    public UserStatus status;

    @Column(name = "last_login_at")
    public Instant lastLoginAt;

    @Version
    @Column(name = "version", nullable = false)
    public long version;
}
