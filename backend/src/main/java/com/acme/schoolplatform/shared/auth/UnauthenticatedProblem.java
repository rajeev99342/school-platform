package com.acme.schoolplatform.shared.auth;

import com.acme.schoolplatform.shared.api.ApiProblemExceptionMapper;
import com.acme.schoolplatform.shared.api.Problem;
import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;

/**
 * BD-001: the one 401 body for /api. Every cause (no token, malformed, expired, wrong issuer or
 * audience, bad signature, unusable subject) gets this identical problem+json with code
 * {@value #CODE}; it never says why the caller was rejected and never echoes the token.
 */
final class UnauthenticatedProblem {

    static final String CODE = "UNAUTHENTICATED";
    static final int STATUS = 401;

    private static final Problem PROBLEM = new Problem(ApiProblemExceptionMapper.TYPE, "Unauthorized", STATUS,
            "Authentication is required.", null, CODE, null);

    private UnauthenticatedProblem() {
    }

    static String json(ObjectMapper objectMapper) {
        try {
            return objectMapper.writeValueAsString(PROBLEM);
        } catch (JsonProcessingException e) {
            throw new IllegalStateException("Problem serialisation failed", e);
        }
    }
}
