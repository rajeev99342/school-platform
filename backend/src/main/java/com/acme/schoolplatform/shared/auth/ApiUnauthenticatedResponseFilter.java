package com.acme.schoolplatform.shared.auth;

import com.acme.schoolplatform.shared.api.Problem;
import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.ws.rs.container.ContainerRequestContext;
import jakarta.ws.rs.container.ContainerResponseContext;
import jakarta.ws.rs.container.ContainerResponseFilter;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.ext.Provider;

/**
 * BD-001: a 401 raised inside JAX-RS (for example an unusable token subject, rejected by
 * {@link CurrentPrincipal}) is mapped by Quarkus to the OIDC challenge with no body. Every such
 * /api response gets the same problem+json body as the HTTP-layer 401
 * ({@link ApiUnauthenticatedChallenge}); the status and {@code WWW-Authenticate} are kept.
 */
@Provider
public class ApiUnauthenticatedResponseFilter implements ContainerResponseFilter {

    private final ObjectMapper objectMapper;

    public ApiUnauthenticatedResponseFilter(ObjectMapper objectMapper) {
        this.objectMapper = objectMapper;
    }

    @Override
    public void filter(ContainerRequestContext requestContext, ContainerResponseContext responseContext) {
        if (responseContext.getStatus() == UnauthenticatedProblem.STATUS
                && ActiveUserRequestFilter.isApiPath(requestContext.getUriInfo().getPath())) {
            responseContext.setEntity(UnauthenticatedProblem.json(objectMapper), null,
                    MediaType.valueOf(Problem.MEDIA_TYPE));
        }
    }
}
