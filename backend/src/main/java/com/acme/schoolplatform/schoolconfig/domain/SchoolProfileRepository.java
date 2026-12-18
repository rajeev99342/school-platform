package com.acme.schoolplatform.schoolconfig.domain;

import java.util.Optional;

/** Port for the school profile. Every method is scoped by the resolved school id. */
public interface SchoolProfileRepository {

    Optional<SchoolProfile> find(Long schoolId);

    /**
     * Writes the editable fields of {@code changed} to the school {@code changed.id()} if its
     * current version is still {@code changed.version()}, flushes, and returns the stored profile
     * with its new version.
     *
     * @throws com.acme.schoolplatform.shared.api.VersionConflictException when the version is stale
     */
    SchoolProfile update(SchoolProfile changed);
}
