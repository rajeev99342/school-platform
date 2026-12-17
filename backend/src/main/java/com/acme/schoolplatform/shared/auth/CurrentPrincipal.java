package com.acme.schoolplatform.shared.auth;

import io.quarkus.security.AuthenticationFailedException;
import io.quarkus.security.identity.SecurityIdentity;
import jakarta.enterprise.context.RequestScoped;

/**
 * The current request's platform user. Resolved at most once per request (the status is read from
 * the database on every request; there is no cross-request cache). {@link ActiveUserRequestFilter}
 * resolves it for every /api resource before tenant checks run.
 */
@RequestScoped
public class CurrentPrincipal {

    private final SecurityIdentity securityIdentity;
    private final PrincipalResolver resolver;
    private ResolvedPrincipal resolved;

    public CurrentPrincipal(SecurityIdentity securityIdentity, PrincipalResolver resolver) {
        this.securityIdentity = securityIdentity;
        this.resolver = resolver;
    }

    /** The ACTIVE user for this request; throws if the caller is anonymous or not an active user. */
    public ResolvedPrincipal get() {
        if (resolved == null) {
            if (securityIdentity.isAnonymous()) {
                throw new AuthenticationFailedException();
            }
            resolved = resolver.resolve(securityIdentity);
        }
        return resolved;
    }
}
