package com.acme.schoolplatform.shared.auth;

import io.quarkus.security.identity.SecurityIdentity;
import jakarta.annotation.Priority;
import jakarta.ws.rs.Priorities;
import jakarta.ws.rs.container.ContainerRequestContext;
import jakarta.ws.rs.container.ContainerRequestFilter;
import jakarta.ws.rs.ext.Provider;
import java.util.regex.Pattern;

/**
 * M1-02: every JAX-RS resource under /api requires the caller to map to an ACTIVE platform user.
 * Runs after HTTP authentication (deny-by-default already rejected anonymous /api requests) and
 * before any tenant/X-School-Id filter, which must use a later priority.
 *
 * <p>Blocking: it reads the database, so /api resources must run on a worker thread (the default
 * for non-reactive return types). Operational endpoints (/q/*) are not JAX-RS resources and the
 * path check below excludes anything outside /api in any case.
 */
@Provider
@Priority(ActiveUserRequestFilter.PRIORITY)
public class ActiveUserRequestFilter implements ContainerRequestFilter {

    /** After authentication; tenant resolution must use a value greater than this. */
    public static final int PRIORITY = Priorities.AUTHENTICATION + 100;

    private static final Pattern API_PATH = Pattern.compile("/api([;/].*)?", Pattern.DOTALL);

    private final CurrentPrincipal currentPrincipal;
    private final SecurityIdentity securityIdentity;

    public ActiveUserRequestFilter(CurrentPrincipal currentPrincipal, SecurityIdentity securityIdentity) {
        this.currentPrincipal = currentPrincipal;
        this.securityIdentity = securityIdentity;
    }

    @Override
    public void filter(ContainerRequestContext requestContext) {
        if (!isApiPath(requestContext.getUriInfo().getPath())) {
            return;
        }
        if (securityIdentity.isAnonymous()) {
            // Left to the HTTP permission policy (authenticated for /api/*), never silently allowed
            // here: CurrentPrincipal.get() refuses anonymous callers.
            return;
        }
        currentPrincipal.get();
    }

    /**
     * The one /api predicate for every filter and the 401 challenge body. Same pattern as the
     * ADR-019 HTTP-layer no-store filter ({@code quarkus.http.filter.api-no-store.matches}), so a
     * matrix parameter on the first segment ({@code /api;x=1/...}) counts as /api everywhere.
     */
    static boolean isApiPath(String path) {
        if (path == null) {
            return false;
        }
        String normalised = path.startsWith("/") ? path : "/" + path;
        return API_PATH.matcher(normalised).matches();
    }
}
