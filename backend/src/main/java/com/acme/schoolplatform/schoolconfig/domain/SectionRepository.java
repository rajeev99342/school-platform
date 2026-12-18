package com.acme.schoolplatform.schoolconfig.domain;

import java.util.List;
import java.util.Optional;

/** Port for sections. Every method takes the resolved school id (backend-structure rule 7). */
public interface SectionRepository {

    int MAX_LIST = 500;

    /**
     * Sections of one year ordered by grade displayOrder, then name, then id; at most
     * {@value #MAX_LIST}. {@code gradeLevelId} and {@code status} are optional filters.
     */
    List<Section> list(Long schoolId, Long academicYearId, Long gradeLevelId, SectionStatus status);

    Optional<Section> find(Long schoolId, Long sectionId);

    /** True when another section of the same year and grade (any status) has this name. */
    boolean nameExists(Long schoolId, Long academicYearId, Long gradeLevelId, String name, Long exceptSectionId);

    Section insert(Section section);

    /** @throws com.acme.schoolplatform.shared.api.VersionConflictException when the version is stale */
    Section update(Section changed);
}
