package com.acme.schoolplatform.schoolconfig.infrastructure.persistence;

import com.acme.schoolplatform.schoolconfig.domain.GradeLevelStatus;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import jakarta.persistence.Version;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

/** Maps the Flyway-owned {@code grade_levels} table (V7). {@code school_id} and {@code code} are immutable. */
@Entity
@Table(name = "grade_levels")
public class GradeLevelEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id", nullable = false, updatable = false)
    public Long id;

    @Column(name = "school_id", nullable = false, updatable = false)
    public Long schoolId;

    @Column(name = "code", length = 20, nullable = false, updatable = false)
    public String code;

    @Column(name = "name", length = 80, nullable = false)
    public String name;

    @Column(name = "display_order", nullable = false)
    public int displayOrder;

    @Enumerated(EnumType.STRING)
    @JdbcTypeCode(SqlTypes.VARCHAR)
    @Column(name = "status", length = 20, nullable = false)
    public GradeLevelStatus status;

    @Version
    @Column(name = "version", nullable = false)
    public long version;
}
