package com.acme.schoolplatform.schoolconfig.domain;

import java.util.List;
import java.util.Optional;

/** Port for grade levels. Every method takes the resolved school id (backend-structure rule 7). */
public interface GradeLevelRepository {

    /** Ordered by displayOrder; {@code status} null lists every status. */
    List<GradeLevel> list(Long schoolId, GradeLevelStatus status);

    Optional<GradeLevel> find(Long schoolId, Long gradeLevelId);

    /** True when the school already has a grade with this code (any status; codes stay reserved). */
    boolean codeExists(Long schoolId, String code);

    /** True when another grade of the school has this displayOrder. */
    boolean displayOrderExists(Long schoolId, int displayOrder, Long exceptGradeLevelId);

    GradeLevel insert(GradeLevel gradeLevel);

    /** @throws com.acme.schoolplatform.shared.api.VersionConflictException when the version is stale */
    GradeLevel update(GradeLevel changed);
}
