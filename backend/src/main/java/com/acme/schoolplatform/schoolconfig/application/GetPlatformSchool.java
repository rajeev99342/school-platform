package com.acme.schoolplatform.schoolconfig.application;

import com.acme.schoolplatform.schoolconfig.domain.CampusRepository;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfileRepository;
import com.acme.schoolplatform.shared.auth.CurrentPlatformAdmin;
import com.acme.schoolplatform.shared.auth.PlatformPermission;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.transaction.Transactional;

/**
 * getPlatformSchool (ADR-028): one school in any status with its default campus; requires the
 * platform permission SCHOOL_READ. An unknown or malformed id is 404 after the permission check.
 */
@ApplicationScoped
public class GetPlatformSchool {

    private final CurrentPlatformAdmin platformAdmin;
    private final SchoolProfileRepository profiles;
    private final CampusRepository campuses;

    public GetPlatformSchool(CurrentPlatformAdmin platformAdmin, SchoolProfileRepository profiles,
            CampusRepository campuses) {
        this.platformAdmin = platformAdmin;
        this.profiles = profiles;
        this.campuses = campuses;
    }

    /** @param schoolId null when the path id is malformed */
    @Transactional
    public PlatformSchool execute(Long schoolId) {
        platformAdmin.require(PlatformPermission.SCHOOL_READ);
        return PlatformSchoolRules.load(profiles, campuses, schoolId);
    }
}
