package com.acme.schoolplatform.schoolconfig.infrastructure.persistence;

import com.acme.schoolplatform.schoolconfig.domain.SectionStatus;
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

/**
 * Maps the Flyway-owned {@code sections} table (V7). School, year and grade are immutable; the
 * composite tenant FKs are enforced by the database, so the parents are plain ids here.
 */
@Entity
@Table(name = "sections")
public class SectionEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id", nullable = false, updatable = false)
    public Long id;

    @Column(name = "school_id", nullable = false, updatable = false)
    public Long schoolId;

    @Column(name = "academic_year_id", nullable = false, updatable = false)
    public Long academicYearId;

    @Column(name = "grade_level_id", nullable = false, updatable = false)
    public Long gradeLevelId;

    @Column(name = "campus_id", nullable = false)
    public Long campusId;

    @Column(name = "name", length = 40, nullable = false)
    public String name;

    @Column(name = "capacity")
    public Integer capacity;

    @Enumerated(EnumType.STRING)
    @JdbcTypeCode(SqlTypes.VARCHAR)
    @Column(name = "status", length = 20, nullable = false)
    public SectionStatus status;

    @Version
    @Column(name = "version", nullable = false)
    public long version;
}
