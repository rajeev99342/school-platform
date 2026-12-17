package com.acme.schoolplatform.shared.auth;

import jakarta.ws.rs.HttpMethod;
import jakarta.ws.rs.container.ContainerRequestContext;
import jakarta.ws.rs.container.ContainerRequestFilter;
import jakarta.ws.rs.container.PreMatching;
import jakarta.ws.rs.ext.Provider;

/**
 * ADR-019 (closes M1-02 V-D1): automatic JAX-RS OPTIONS responses would skip the active-user and
 * school-context filters and list the allowed methods. Every OPTIONS request on /api that reaches
 * JAX-RS is rejected with 405 {@code METHOD_NOT_ALLOWED} and no Allow header, whoever the caller is.
 * CORS preflight requests are answered earlier by the Vert.x CORS handler when CORS is enabled.
 */
@Provider
@PreMatching
public class ApiOptionsRejectFilter implements ContainerRequestFilter {

    @Override
    public void filter(ContainerRequestContext requestContext) {
        if (HttpMethod.OPTIONS.equalsIgnoreCase(requestContext.getMethod())
                && ActiveUserRequestFilter.isApiPath(requestContext.getUriInfo().getPath())) {
            throw new MethodNotAllowedException();
        }
    }
}
