package com.acme.schoolplatform.identity.infrastructure.persistence;

import com.acme.schoolplatform.identity.domain.MembershipStatus;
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

/** Maps the Flyway-owned {@code school_memberships} table (V1). Timestamps with DB defaults are read-only. */
@Entity
@Table(name = "school_memberships")
public class SchoolMembershipEntity {

    /** BIGINT AUTO_INCREMENT (ADR-018). */
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id", nullable = false, updatable = false)
    public Long id;

    @Column(name = "school_id", nullable = false, updatable = false)
    public Long schoolId;

    @Column(name = "user_id", nullable = false, updatable = false)
    public Long userId;

    @Enumerated(EnumType.STRING)
    @JdbcTypeCode(SqlTypes.VARCHAR)
    @Column(name = "status", length = 20, nullable = false)
    public MembershipStatus status;

    @Column(name = "joined_at")
    public Instant joinedAt;

    @Column(name = "status_changed_at")
    public Instant statusChangedAt;

    @Version
    @Column(name = "version", nullable = false)
    public long version;

    @Column(name = "created_at", nullable = false, insertable = false, updatable = false)
    public Instant createdAt;

    @Column(name = "updated_at", nullable = false, insertable = false, updatable = false)
    public Instant updatedAt;
}
