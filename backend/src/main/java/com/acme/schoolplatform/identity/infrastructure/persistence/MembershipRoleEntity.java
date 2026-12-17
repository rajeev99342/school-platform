package com.acme.schoolplatform.identity.infrastructure.persistence;

import jakarta.persistence.Column;
import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import java.time.Instant;

/** Maps the Flyway-owned {@code membership_roles} table (V1, CHECK replaced by V3). */
@Entity
@Table(name = "membership_roles")
public class MembershipRoleEntity {

    @EmbeddedId
    public MembershipRoleId id;

    @Column(name = "assigned_by_membership_id")
    public Long assignedByMembershipId;

    @Column(name = "assigned_at", nullable = false, insertable = false, updatable = false)
    public Instant assignedAt;
}
