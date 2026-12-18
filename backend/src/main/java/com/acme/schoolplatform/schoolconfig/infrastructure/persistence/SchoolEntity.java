package com.acme.schoolplatform.schoolconfig.infrastructure.persistence;

import com.acme.schoolplatform.schoolconfig.domain.SchoolBoard;
import com.acme.schoolplatform.schoolconfig.domain.SchoolManagementType;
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
 * Maps the Flyway-owned {@code schools} table (V1, V4, V6). Schools are inserted only by the platform
 * create (ADR-028); {@code default_language} is set at insert and never updated, and {@code status}
 * is written only by the platform status change. {@code code} and {@code code_finalized_at} are not
 * updatable through this entity, so no profile PATCH can change them: only the bulk update of
 * {@code PanacheSchoolProfileRepository.finalizeCode} (ADR-029) writes them, together. Identity keeps reading schools
 * through native joins.
 */
@Entity
@Table(name = "schools")
public class SchoolEntity {

    /** BIGINT AUTO_INCREMENT (ADR-018). */
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id", nullable = false, updatable = false)
    public Long id;

    @Column(name = "code", length = 40, nullable = false, updatable = false)
    public String code;

    /** Null until the Principal sets the permanent code (ADR-029); DATETIME(6), UTC. */
    @Column(name = "code_finalized_at", insertable = false, updatable = false)
    public Instant codeFinalizedAt;

    @Column(name = "name", length = 200, nullable = false)
    public String name;

    @Column(name = "short_name", length = 40)
    public String shortName;

    @Enumerated(EnumType.STRING)
    @JdbcTypeCode(SqlTypes.VARCHAR)
    @Column(name = "board", length = 20, nullable = false)
    public SchoolBoard board;

    @Enumerated(EnumType.STRING)
    @JdbcTypeCode(SqlTypes.VARCHAR)
    @Column(name = "management_type", length = 30)
    public SchoolManagementType managementType;

    @Column(name = "medium_of_instruction", length = 40)
    public String mediumOfInstruction;

    @Column(name = "udise_code", length = 11)
    public String udiseCode;

    @Column(name = "affiliation_number", length = 30)
    public String affiliationNumber;

    /** SMALLINT. */
    @Column(name = "established_year")
    public Short establishedYear;

    @Column(name = "contact_phone_e164", length = 16)
    public String contactPhoneE164;

    @Column(name = "contact_email", length = 254)
    public String contactEmail;

    @Column(name = "website_url", length = 255)
    public String websiteUrl;

    @Column(name = "timezone", length = 64, nullable = false)
    public String timezone;

    @Column(name = "default_language", length = 10, nullable = false, updatable = false)
    public String defaultLanguage;

    @Column(name = "status", length = 20, nullable = false)
    public String status;

    @Version
    @Column(name = "version", nullable = false)
    public long version;

    @Column(name = "created_at", nullable = false, insertable = false, updatable = false)
    public Instant createdAt;

    @Column(name = "updated_at", nullable = false, insertable = false, updatable = false)
    public Instant updatedAt;
}
