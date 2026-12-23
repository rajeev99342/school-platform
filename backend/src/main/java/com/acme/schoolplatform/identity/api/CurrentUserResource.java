package com.acme.schoolplatform.identity.api;

import com.acme.schoolplatform.identity.application.GetCurrentUser;
import com.acme.schoolplatform.identity.domain.RoleCode;
import com.acme.schoolplatform.shared.auth.WithoutSchoolContext;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;

/**
 * GET /api/v1/me (operationId getCurrentUser, ADR-020). Callable before a school is chosen: opted
 * out of the school context (allowlisted in SchoolContextExemptionsTest). Takes no input at all;
 * X-School-Id, query parameters and any body are ignored. Blocking (plain return type).
 */
@Path("/api/v1/me")
public class CurrentUserResource {

    static final String ACTIVE = "ACTIVE";

    private final GetCurrentUser getCurrentUser;

    public CurrentUserResource(GetCurrentUser getCurrentUser) {
        this.getCurrentUser = getCurrentUser;
    }

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @WithoutSchoolContext(userLevel = true)
    public CurrentUserResponse getCurrentUser() {
        GetCurrentUser.CurrentUser user = getCurrentUser.execute();
        return new CurrentUserResponse(user.userId(), user.fullName(), user.platformAdmin(),
                user.memberships().stream()
                        .map(m -> new CurrentUserResponse.MembershipResponse(m.schoolId(), m.schoolName(),
                                m.roles().stream().map(RoleCode::name).toList(), ACTIVE))
                        .toList());
    }
}
