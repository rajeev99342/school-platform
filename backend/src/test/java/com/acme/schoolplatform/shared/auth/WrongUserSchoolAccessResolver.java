package com.acme.schoolplatform.shared.auth;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.enterprise.inject.Alternative;
import java.util.EnumSet;
import java.util.Optional;

/**
 * Test-only broken resolver, enabled only by {@link SchoolContextWrongUserTest}'s profile: returns
 * access that belongs to a different user, which the filter must refuse to install.
 */
@Alternative
@ApplicationScoped
public class WrongUserSchoolAccessResolver implements SchoolAccessResolver {

    @Override
    public Optional<SchoolAccess> resolve(String userId, String schoolId) {
        return Optional.of(new SchoolAccess(424242L, 1L, Long.parseLong(userId) + 1,
                EnumSet.allOf(Permission.class)));
    }
}
