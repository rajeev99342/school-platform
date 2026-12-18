package com.acme.schoolplatform.schoolconfig.domain;

import com.acme.schoolplatform.shared.persistence.PageResult;
import java.util.Optional;

/**
 * Port for the school profile. School-scoped callers pass the resolved school id; platform callers
 * (ADR-028) pass the school id from the path after the platform permission check.
 */
public interface SchoolProfileRepository {

    Optional<SchoolProfile> find(Long schoolId);

    /** The school with its creation instant (platform reads, ADR-028). */
    Optional<RegisteredSchool> findRegistered(Long schoolId);

    /** Every school (any status, or only {@code status} when not null), sorted by name, then id. */
    PageResult<RegisteredSchool> page(String status, int page, int size);

    /** True when a school already has this code (the column collation compares case-insensitively). */
    boolean existsByCode(String code);

    /**
     * Inserts a new school with {@code school}'s code, profile fields, default language and status
     * ({@code id} and {@code version} are ignored), flushes, and returns it with its generated id,
     * version and creation instant.
     *
     * @throws jakarta.persistence.PersistenceException on uq_schools_code (409 DUPLICATE_CODE)
     */
    RegisteredSchool insert(SchoolProfile school);

    /**
     * Writes the editable fields and the status of {@code changed} to the school
     * {@code changed.id()} if its current version is still {@code changed.version()}, flushes, and
     * returns the stored profile with its new version.
     *
     * @throws com.acme.schoolplatform.shared.api.VersionConflictException when the version is stale
     */
    SchoolProfile update(SchoolProfile changed);
}
