package com.acme.schoolplatform.schoolconfig.application;

import com.acme.schoolplatform.schoolconfig.domain.SchoolProfile;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfileRepository;
import com.acme.schoolplatform.shared.auth.CurrentSchool;
import com.acme.schoolplatform.shared.auth.Permission;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.transaction.Transactional;

/** getSchoolProfile: the profile of the school selected by X-School-Id; requires SCHOOL_PROFILE_READ. */
@ApplicationScoped
public class GetSchoolProfile {

    private final CurrentSchool currentSchool;
    private final SchoolProfileRepository profiles;

    public GetSchoolProfile(CurrentSchool currentSchool, SchoolProfileRepository profiles) {
        this.currentSchool = currentSchool;
        this.profiles = profiles;
    }

    @Transactional
    public SchoolProfile execute() {
        currentSchool.require(Permission.SCHOOL_PROFILE_READ);
        // The school context filter has just proved the school exists and is ACTIVE.
        return profiles.find(currentSchool.schoolId())
                .orElseThrow(() -> new IllegalStateException("The resolved school has no row"));
    }
}
