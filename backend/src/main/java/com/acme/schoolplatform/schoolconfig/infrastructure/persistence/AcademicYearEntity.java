package com.acme.schoolplatform.schoolconfig.infrastructure.persistence;

import com.acme.schoolplatform.schoolconfig.domain.AcademicYearStatus;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import jakarta.persistence.Version;
import java.time.LocalDate;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

/**
 * Maps the Flyway-owned {@code academic_years} table (V7). The hidden generated column behind
 * {@code uq_academic_years_one_current_per_school} is deliberately not mapped. Timestamps are
 * database-managed and not mapped.
 */
@Entity
@Table(name = "academic_years")
public class AcademicYearEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id", nullable = false, updatable = false)
    public Long id;

    @Column(name = "school_id", nullable = false, updatable = false)
    public Long schoolId;

    @Column(name = "name", length = 80, nullable = false)
    public String name;

    @Column(name = "starts_on", nullable = false)
    public LocalDate startsOn;

    @Column(name = "ends_on", nullable = false)
    public LocalDate endsOn;

    @Column(name = "is_current", nullable = false)
    public boolean isCurrent;

    @Enumerated(EnumType.STRING)
    @JdbcTypeCode(SqlTypes.VARCHAR)
    @Column(name = "status", length = 20, nullable = false)
    public AcademicYearStatus status;

    @Version
    @Column(name = "version", nullable = false)
    public long version;
}
