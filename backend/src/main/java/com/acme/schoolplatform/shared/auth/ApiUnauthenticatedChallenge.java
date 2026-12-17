package com.acme.schoolplatform.shared.auth;

import com.acme.schoolplatform.shared.api.Problem;
import com.fasterxml.jackson.databind.ObjectMapper;
import io.quarkus.vertx.http.runtime.security.HttpAuthenticationMechanism;
import io.smallrye.mutiny.Uni;
import io.vertx.core.http.HttpHeaders;
import io.vertx.core.http.HttpServerResponse;
import io.vertx.ext.web.RoutingContext;
import jakarta.annotation.Priority;
import jakarta.decorator.Decorator;
import jakarta.decorator.Delegate;
import jakarta.enterprise.inject.Any;
import jakarta.inject.Inject;

/**
 * BD-001: with proactive authentication the HTTP layer answers 401 itself (no token under the
 * deny-by-default policy, or a token the OIDC mechanism rejects), before JAX-RS runs. Both paths
 * end in the mechanism's challenge, which only sets the status and {@code WWW-Authenticate}; this
 * decorator then writes the contract's problem+json body and ends the response, so Quarkus does
 * not end it again with an empty body. Applies only to /api ({@link ActiveUserRequestFilter#isApiPath}, the
 * same match as the ADR-019 no-store HTTP filter); /q/* and other paths keep the plain challenge.
 */
@Decorator
@Priority(1)
public abstract class ApiUnauthenticatedChallenge implements HttpAuthenticationMechanism {

    private final HttpAuthenticationMechanism delegate;
    private final ObjectMapper objectMapper;

    @Inject
    protected ApiUnauthenticatedChallenge(@Delegate @Any HttpAuthenticationMechanism delegate,
            ObjectMapper objectMapper) {
        this.delegate = delegate;
        this.objectMapper = objectMapper;
    }

    @Override
    public Uni<Boolean> sendChallenge(RoutingContext context) {
        return delegate.sendChallenge(context).invoke(() -> writeProblem(context));
    }

    private void writeProblem(RoutingContext context) {
        HttpServerResponse response = context.response();
        if (response.ended() || response.headWritten()
                || response.getStatusCode() != UnauthenticatedProblem.STATUS
                || !ActiveUserRequestFilter.isApiPath(context.normalizedPath())) {
            return;
        }
        response.putHeader(HttpHeaders.CONTENT_TYPE, Problem.MEDIA_TYPE);
        response.end(UnauthenticatedProblem.json(objectMapper));
    }
}
