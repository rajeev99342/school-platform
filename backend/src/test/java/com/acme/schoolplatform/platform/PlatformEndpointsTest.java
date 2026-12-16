package com.acme.schoolplatform.platform;

import static io.restassured.RestAssured.given;
import static org.hamcrest.Matchers.equalTo;
import static org.junit.jupiter.api.Assertions.assertEquals;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.dataformat.yaml.YAMLFactory;
import io.quarkus.test.junit.QuarkusTest;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Set;
import java.util.SortedSet;
import java.util.TreeSet;
import org.junit.jupiter.api.Test;

/**
 * M0 smoke test: the service boots against MySQL and exposes health, the static OpenAPI contract
 * and Swagger UI. No business endpoints exist yet.
 */
@QuarkusTest
class PlatformEndpointsTest {

    private static final ObjectMapper YAML = new ObjectMapper(new YAMLFactory());

    private static final Path CANONICAL_CONTRACT =
            Path.of("..", "contracts", "openapi", "school-platform.yaml");

    @Test
    void healthIsUpIncludingDatabase() {
        given().when().get("/q/health")
                .then()
                .statusCode(200)
                .body("status", equalTo("UP"))
                .body("checks.find { it.name == 'Database connections health check' }.status",
                        equalTo("UP"));
    }

    @Test
    void servesTheCanonicalContractNotAScannedOne() throws IOException {
        String served = given().accept("application/yaml")
                .when().get("/q/openapi")
                .then()
                .statusCode(200)
                .extract().asString();

        JsonNode canonical = YAML.readTree(Files.readString(CANONICAL_CONTRACT, StandardCharsets.UTF_8));
        JsonNode actual = YAML.readTree(served);

        // SmallRye re-serialises the document, so compare semantic content rather than bytes.
        assertEquals(canonical.path("openapi").asText(), actual.path("openapi").asText());
        assertEquals("3.0.3", actual.path("openapi").asText());
        assertEquals(canonical.path("info").path("version").asText(),
                actual.path("info").path("version").asText());
        assertEquals(operations(canonical), operations(actual));
        assertEquals(fieldNames(canonical.path("components").path("schemas")),
                fieldNames(actual.path("components").path("schemas")));
    }

    @Test
    void bundledStaticContractIsByteIdenticalToCanonical() throws IOException {
        try (InputStream bundled = getClass().getResourceAsStream("/META-INF/openapi.yaml")) {
            String bundledText = new String(bundled.readAllBytes(), StandardCharsets.UTF_8);
            assertEquals(Files.readString(CANONICAL_CONTRACT, StandardCharsets.UTF_8), bundledText,
                    "Run scripts/sync-openapi.sh");
        }
    }

    @Test
    void swaggerUiIsAvailableOutsideProd() {
        given().when().get("/q/swagger-ui/")
                .then()
                .statusCode(200);
    }

    private static final Set<String> HTTP_METHODS =
            Set.of("get", "put", "post", "delete", "options", "head", "patch", "trace");

    /** Set of "METHOD path operationId" entries. */
    private static SortedSet<String> operations(JsonNode doc) {
        SortedSet<String> result = new TreeSet<>();
        doc.path("paths").fields().forEachRemaining(path ->
                path.getValue().fields().forEachRemaining(op -> {
                    if (HTTP_METHODS.contains(op.getKey())) {
                        result.add(op.getKey().toUpperCase() + " " + path.getKey() + " "
                                + op.getValue().path("operationId").asText());
                    }
                }));
        return result;
    }

    private static SortedSet<String> fieldNames(JsonNode node) {
        SortedSet<String> names = new TreeSet<>();
        node.fieldNames().forEachRemaining(names::add);
        return names;
    }
}
