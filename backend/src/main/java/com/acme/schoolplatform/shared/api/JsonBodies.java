package com.acme.schoolplatform.shared.api;

import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.ObjectReader;
import jakarta.enterprise.context.ApplicationScoped;
import java.io.IOException;

/**
 * Parses a JSON request body from its raw bytes (ADR-027). Resources take {@code byte[]} rather
 * than a bound type because Quarkus REST turns Jackson parse errors into a bare 400 before any
 * application mapper runs. Anything that is not exactly one well-formed JSON value (bad syntax,
 * invalid UTF-8, trailing content, empty body) is 400 {@code INVALID_REQUEST}; the parser message
 * is never returned or logged, because it can quote the body.
 */
@ApplicationScoped
public class JsonBodies {

    private final ObjectReader reader;

    public JsonBodies(ObjectMapper objectMapper) {
        this.reader = objectMapper.reader().with(DeserializationFeature.FAIL_ON_TRAILING_TOKENS);
    }

    /** @throws InvalidRequestException when the body is not a single well-formed JSON object */
    public JsonNode readObject(byte[] body) {
        if (body == null || body.length == 0) {
            throw new InvalidRequestException();
        }
        JsonNode node;
        try {
            node = reader.readTree(body);
        } catch (IOException e) {
            throw new InvalidRequestException();
        }
        if (node == null || !node.isObject()) {
            throw new InvalidRequestException();
        }
        return node;
    }
}
