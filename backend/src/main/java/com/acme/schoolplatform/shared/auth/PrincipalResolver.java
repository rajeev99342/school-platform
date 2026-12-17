package com.acme.schoolplatform.shared.auth;

import io.quarkus.security.identity.SecurityIdentity;

/**
 * Maps an authenticated security identity to an ACTIVE platform user. Implemented by the identity
 * module, so {@code shared} never depends on it.
 *
 * <p>Implementations throw {@link io.quarkus.security.AuthenticationFailedException} when the token
 * cannot identify a user, and an {@link com.acme.schoolplatform.shared.api.ApiProblemException}
 * (403) when the account is not active. They must run outside any caller transaction.
 */
public interface PrincipalResolver {

    ResolvedPrincipal resolve(SecurityIdentity identity);
}
