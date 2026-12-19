package com.acme.schoolplatform.schoolconfig.domain;

import com.acme.schoolplatform.shared.persistence.PageResult;
import java.time.LocalDate;
import java.util.Optional;

/** Port for academic years. Every method takes the resolved school id (backend-structure rule 7). */
public interface AcademicYearRepository {

    /** Newest first (startsOn descending, then id); {@code status} null lists every status. */
    PageResult<AcademicYear> list(Long schoolId, AcademicYearStatus status, int page, int size);

    Optional<AcademicYear> find(Long schoolId, Long yearId);

    Optional<AcademicYear> findCurrent(Long schoolId);

    /** True when another year (any status, so archived names stay reserved) already has this name. */
    boolean nameExists(Long schoolId, String name, Long exceptYearId);

    /** True when another non-ARCHIVED year overlaps [startsOn, endsOn] (inclusive). */
    boolean overlaps(Long schoolId, LocalDate startsOn, LocalDate endsOn, Long exceptYearId);

    /** Inserts and flushes; returns the year with its id and version. */
    AcademicYear insert(AcademicYear year);

    /**
     * Writes {@code changed} if the stored version is still {@code changed.version()}, flushes and
     * returns the stored year with its new version.
     *
     * @throws com.acme.schoolplatform.shared.api.VersionConflictException when the version is stale
     */
    AcademicYear update(AcademicYear changed);
}
