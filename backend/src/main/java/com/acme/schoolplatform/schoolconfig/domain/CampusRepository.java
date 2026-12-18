package com.acme.schoolplatform.schoolconfig.domain;

import com.acme.schoolplatform.shared.persistence.PageResult;
import java.util.Collection;
import java.util.Map;
import java.util.Optional;

/**
 * Port for campuses. Every method takes the resolved school id: there is no unscoped lookup by
 * campus id (backend-structure rule 7).
 */
public interface CampusRepository {

    /** Default campus first, then code, then id; {@code status} null lists every status. */
    PageResult<Campus> list(Long schoolId, CampusStatus status, int page, int size);

    Optional<Campus> find(Long schoolId, Long campusId);

    /** True when the school already has a campus with this code (any status; codes stay reserved). */
    boolean codeExists(Long schoolId, String code);

    long count(Long schoolId);

    long countActive(Long schoolId);

    Optional<Campus> findDefault(Long schoolId);

    /** The default campus of each listed school that has one, by school id (platform list, ADR-028). */
    Map<Long, Campus> findDefaults(Collection<Long> schoolIds);

    /**
     * {@code SELECT … FOR UPDATE} on the school row, so campus writes of one school (and the
     * default switch in particular) are serialised until the transaction ends.
     */
    void lockSchool(Long schoolId);

    /** Inserts and flushes; returns the campus with its id and version. */
    Campus insert(Campus campus);

    /**
     * Writes {@code changed} if the stored version is still {@code changed.version()}, flushes and
     * returns the stored campus with its new version.
     *
     * @throws com.acme.schoolplatform.shared.api.VersionConflictException when the version is stale
     */
    Campus update(Campus changed);
}
