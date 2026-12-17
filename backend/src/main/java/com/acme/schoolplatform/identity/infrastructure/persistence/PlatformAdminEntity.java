package com.acme.schoolplatform.identity.infrastructure.persistence;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.time.Instant;

/** Maps the Flyway-owned {@code platform_admins} registry (V1, Q-ID-4). */
@Entity
@Table(name = "platform_admins")
public class PlatformAdminEntity {

    @Id
    @Column(name = "user_id", nullable = false, updatable = false)
    public Long userId;

    @Column(name = "granted_at", nullable = false, insertable = false, updatable = false)
    public Instant grantedAt;

    @Column(name = "granted_by_user_id", updatable = false)
    public Long grantedByUserId;
}
