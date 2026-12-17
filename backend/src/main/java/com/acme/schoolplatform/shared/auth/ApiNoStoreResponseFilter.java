package com.acme.schoolplatform.shared.auth;

import io.vertx.core.http.HttpServerResponse;
import jakarta.ws.rs.container.ContainerRequestContext;
import jakarta.ws.rs.container.ContainerResponseContext;
import jakarta.ws.rs.container.ContainerResponseFilter;
import jakarta.ws.rs.core.HttpHeaders;
import jakarta.ws.rs.ext.Provider;

/**
 * ADR-019 defence in depth: every JAX-RS response on /api carries {@code Cache-Control: no-store},
 * even when the HTTP-layer filter ({@code quarkus.http.filter.api-no-store}) did not match the raw
 * path. The value the HTTP layer may already have set is removed first, so exactly one header is
 * sent whichever layer adds it.
 */
@Provider
public class ApiNoStoreResponseFilter implements ContainerResponseFilter {

    static final String NO_STORE = "no-store";

    private final HttpServerResponse httpResponse;

    public ApiNoStoreResponseFilter(HttpServerResponse httpResponse) {
        this.httpResponse = httpResponse;
    }

    @Override
    public void filter(ContainerRequestContext requestContext, ContainerResponseContext responseContext) {
        if (ActiveUserRequestFilter.isApiPath(requestContext.getUriInfo().getPath())) {
            httpResponse.headers().remove(HttpHeaders.CACHE_CONTROL);
            responseContext.getHeaders().putSingle(HttpHeaders.CACHE_CONTROL, NO_STORE);
        }
    }
}
