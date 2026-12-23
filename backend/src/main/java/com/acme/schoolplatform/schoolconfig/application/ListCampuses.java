package com.acme.schoolplatform.schoolconfig.application;

import com.acme.schoolplatform.schoolconfig.domain.Campus;
import com.acme.schoolplatform.schoolconfig.domain.CampusRepository;
import com.acme.schoolplatform.schoolconfig.domain.CampusStatus;
import com.acme.schoolplatform.shared.api.FieldError;
import com.acme.schoolplatform.shared.auth.CurrentSchool;
import com.acme.schoolplatform.shared.auth.Permission;
import com.acme.schoolplatform.shared.persistence.PageResult;
import com.acme.schoolplatform.shared.validation.FieldErrors;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.transaction.Transactional;
import java.util.List;
import java.util.Optional;

/**
 * listCampuses: the selected school's campuses, paged, default campus first, then code, then id;
 * optional status filter. Requires SCHOOL_PROFILE_READ. A school with no campus gets an empty page.
 */
@ApplicationScoped
public class ListCampuses {

    public record Query(Optional<String> status, int page, int size, List<FieldError> inputErrors) {
    }

    private final CurrentSchool currentSchool;
    private final CampusRepository campuses;

    public ListCampuses(CurrentSchool currentSchool, CampusRepository campuses) {
        this.currentSchool = currentSchool;
        this.campuses = campuses;
    }

    @Transactional
    public PageResult<Campus> execute(Query query) {
        currentSchool.require(Permission.SCHOOL_PROFILE_READ);
        FieldErrors errors = new FieldErrors(query.inputErrors());
        CampusStatus status = query.status()
                .flatMap(s -> SchoolConfigRules.enumValue(errors, "status", s, CampusStatus.class))
                .orElse(null);
        errors.throwIfAny();
        return campuses.list(currentSchool.schoolId(), status, query.page(), query.size());
    }
}
