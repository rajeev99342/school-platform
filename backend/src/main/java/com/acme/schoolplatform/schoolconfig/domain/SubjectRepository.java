package com.acme.schoolplatform.schoolconfig.domain;

import java.util.List;
import java.util.Optional;

/** Port for subjects. Every method takes the resolved school id (backend-structure rule 7). */
public interface SubjectRepository {

    /** Ordered by code; {@code status} null lists every status. */
    List<Subject> list(Long schoolId, SubjectStatus status);

    Optional<Subject> find(Long schoolId, Long subjectId);

    /** True when the school already has a subject with this code (any status; codes stay reserved). */
    boolean codeExists(Long schoolId, String code);

    Subject insert(Subject subject);

    /** @throws com.acme.schoolplatform.shared.api.VersionConflictException when the version is stale */
    Subject update(Subject changed);
}
