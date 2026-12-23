package com.acme.schoolplatform.schoolconfig.application;

import com.acme.schoolplatform.schoolconfig.domain.Campus;
import com.acme.schoolplatform.schoolconfig.domain.CampusRepository;
import com.acme.schoolplatform.schoolconfig.domain.RegisteredSchool;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfileRepository;
import com.acme.schoolplatform.shared.api.FieldError;
import com.acme.schoolplatform.shared.auth.CurrentPlatformAdmin;
import com.acme.schoolplatform.shared.auth.PlatformPermission;
import com.acme.schoolplatform.shared.persistence.PageResult;
import com.acme.schoolplatform.shared.validation.FieldErrors;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.transaction.Transactional;
import java.util.List;
import java.util.Map;
import java.util.Optional;

/**
 * listPlatformSchools (ADR-028): every school in any status (or only {@code status}), paged,
 * sorted by name, then id, each with its default campus. Requires the platform permission
 * SCHOOL_READ.
 */
@ApplicationScoped
public class ListPlatformSchools {

    public record Query(Optional<String> status, int page, int size, List<FieldError> inputErrors) {
    }

    private final CurrentPlatformAdmin platformAdmin;
    private final SchoolProfileRepository profiles;
    private final CampusRepository campuses;

    public ListPlatformSchools(CurrentPlatformAdmin platformAdmin, SchoolProfileRepository profiles,
            CampusRepository campuses) {
        this.platformAdmin = platformAdmin;
        this.profiles = profiles;
        this.campuses = campuses;
    }

    @Transactional
    public PageResult<PlatformSchool> execute(Query query) {
        platformAdmin.require(PlatformPermission.SCHOOL_READ);
        FieldErrors errors = new FieldErrors(query.inputErrors());
        String status = query.status().orElse(null);
        if (status != null && !PlatformSchoolRules.STATUSES.contains(status)) {
            errors.add("status", "must be one of [ACTIVE, SUSPENDED, CLOSED]");
        }
        errors.throwIfAny();
        PageResult<RegisteredSchool> page = profiles.page(status, query.page(), query.size());
        Map<Long, Campus> defaults = campuses.findDefaults(
                page.items().stream().map(s -> s.profile().id()).toList());
        return new PageResult<>(page.items().stream()
                .map(s -> PlatformSchool.of(s, defaults.get(s.profile().id()))).toList(),
                page.page(), page.size(), page.totalElements());
    }
}
