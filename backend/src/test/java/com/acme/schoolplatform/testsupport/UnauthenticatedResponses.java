package com.acme.schoolplatform.testsupport;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import io.restassured.response.ExtractableResponse;
import io.restassured.response.Response;
import java.util.Iterator;
import java.util.List;
import java.util.function.Function;

/** BD-001: the contract's 401 for /api, identical for every cause and never echoing the token. */
public final class UnauthenticatedResponses {

    private static final ObjectMapper JSON = new ObjectMapper();

    private UnauthenticatedResponses() {
    }

    /**
     * Asserts status 401, {@code WWW-Authenticate: Bearer}, {@code Cache-Control: no-store} and a
     * problem+json body with code UNAUTHENTICATED; {@code token} (may be null) and each of its
     * dot-separated parts must not appear in the body.
     */
    public static JsonNode assertUnauthenticated(ExtractableResponse<Response> response, String token)
            throws Exception {
        return assertUnauthenticated(response.statusCode(), response::header, response.asString(), token);
    }

    /** The same checks for a response read byte for byte by {@link RawHttp}. */
    public static JsonNode assertUnauthenticated(RawHttp.Response response, String token) throws Exception {
        return assertUnauthenticated(response.status(), response::header, response.body(), token);
    }

    private static JsonNode assertUnauthenticated(int status, Function<String, String> header, String body,
            String token) throws Exception {
        assertEquals(401, status, body);
        assertNotNull(header.apply("WWW-Authenticate"), "WWW-Authenticate is sent");
        assertTrue(header.apply("WWW-Authenticate").startsWith("Bearer"), header.apply("WWW-Authenticate"));
        assertEquals("no-store", header.apply("Cache-Control"));
        assertEquals("application/problem+json", header.apply("Content-Type"));
        JsonNode problem = JSON.readTree(body);
        assertEquals("UNAUTHENTICATED", problem.path("code").asText());
        assertEquals(401, problem.path("status").asInt());
        assertEquals("about:blank", problem.path("type").asText());
        assertEquals("Unauthorized", problem.path("title").asText());
        assertEquals("Authentication is required.", problem.path("detail").asText());
        List<String> allowed = List.of("type", "title", "status", "detail", "code");
        for (Iterator<String> names = problem.fieldNames(); names.hasNext();) {
            String name = names.next();
            assertTrue(allowed.contains(name), "unexpected field " + name);
        }
        if (token != null && !token.isEmpty()) {
            assertFalse(body.contains(token), "token echoed in the 401 body");
            for (String part : token.split("\\.")) {
                if (part.length() >= 8) {
                    assertFalse(body.contains(part), "token fragment echoed in the 401 body");
                }
            }
        }
        return problem;
    }
}
