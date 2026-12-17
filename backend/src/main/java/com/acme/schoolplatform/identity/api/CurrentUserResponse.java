package com.acme.schoolplatform.identity.api;

import java.util.List;

/** Contract schema {@code CurrentUser} (v1.1.0). {@code fullName} is null when display_name is NULL. */
public record CurrentUserResponse(Long userId, String fullName, boolean platformAdmin,
        List<MembershipResponse> memberships) {

    /** Contract schema {@code Membership}; status is always ACTIVE in /me. */
    public record MembershipResponse(Long schoolId, String schoolName, List<String> roles, String status) {
    }
}
