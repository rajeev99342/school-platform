package com.acme.schoolplatform.schoolconfig.infrastructure.persistence;

import com.acme.schoolplatform.schoolconfig.domain.CampusStatus;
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
 * Maps the Flyway-owned {@code campuses} table (V5). The hidden generated column behind
 * {@code uq_campuses_one_default_per_school} is deliberately not mapped. {@code school_id} and
 * {@code code} are immutable. Timestamps are database-managed (UTC).
 */
@Entity
@Table(name = "campuses")
public class CampusEntity {

    /** BIGINT AUTO_INCREMENT (ADR-018). */
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id", nullable = false, updatable = false)
    public Long id;

    @Column(name = "school_id", nullable = false, updatable = false)
    public Long schoolId;

    @Column(name = "code", length = 20, nullable = false, updatable = false)
    public String code;

    @Column(name = "name", length = 160, nullable = false)
    public String name;

    @Column(name = "is_default", nullable = false)
    public boolean isDefault;

    @Column(name = "address_line1", length = 200)
    public String addressLine1;

    @Column(name = "address_line2", length = 200)
    public String addressLine2;

    @Column(name = "city", length = 100)
    public String city;

    @Column(name = "district", length = 100)
    public String district;

    @Column(name = "state_code", length = 2)
    public String stateCode;

    @Column(name = "pin_code", length = 6)
    public String pinCode;

    @Column(name = "map_url", length = 500)
    public String mapUrl;

    @Enumerated(EnumType.STRING)
    @JdbcTypeCode(SqlTypes.VARCHAR)
    @Column(name = "status", length = 20, nullable = false)
    public CampusStatus status;

    @Version
    @Column(name = "version", nullable = false)
    public long version;

    @Column(name = "created_at", nullable = false, insertable = false, updatable = false)
    public Instant createdAt;

    @Column(name = "updated_at", nullable = false, insertable = false, updatable = false)
    public Instant updatedAt;
}
