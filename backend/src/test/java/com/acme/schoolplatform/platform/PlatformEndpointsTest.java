package com.acme.schoolplatform.platform;

import static io.restassured.RestAssured.given;
import static org.hamcrest.Matchers.containsString;
import static org.hamcrest.Matchers.equalTo;
import static org.junit.jupiter.api.Assertions.assertEquals;

import io.quarkus.test.junit.QuarkusTest;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import org.junit.jupiter.api.Test;

/**
 * M0 smoke test: the service boots against MySQL and exposes health, the static OpenAPI contract
 * and Swagger UI. No business endpoints exist yet.
 */
@QuarkusTest
class PlatformEndpointsTest {

    private static final Path CANONICAL_CONTRACT =
            Path.of("..", "contracts", "openapi", "school-platform.yaml");

    @Test
    void healthIsUpIncludingDatabase() {
        given().when().get("/q/health")
                .then()
                .statusCode(200)
                .body("status", equalTo("UP"));
    }

    @Test
    void servesTheCanonicalContractNotAScannedOne() throws IOException {
        String served = given().accept("application/yaml")
                .when().get("/q/openapi")
                .then()
                .statusCode(200)
                .body(containsString("openapi: 3.0.3"))
                .extract().asString();

        String canonical = Files.readString(CANONICAL_CONTRACT, StandardCharsets.UTF_8);
        // SmallRye re-serialises the document, so compare the declared paths rather than bytes.
        // Byte equality of the static copy is enforced by scripts/verify-contract-sync.sh.
        assertEquals(topLevelPathKeys(canonical), topLevelPathKeys(served));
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

    private static java.util.SortedSet<String> topLevelPathKeys(String yaml) {
        java.util.SortedSet<String> keys = new java.util.TreeSet<>();
        boolean inPaths = false;
        for (String line : yaml.split("\\R")) {
            if (line.startsWith("paths:")) {
                inPaths = true;
                continue;
            }
            if (inPaths && !line.isEmpty() && !Character.isWhitespace(line.charAt(0))) {
                break;
            }
            if (inPaths && line.matches("^ {2}['\"]?/.*")) {
                keys.add(line.trim().replaceAll("['\":]+$", "").replaceAll("^['\"]", ""));
            }
        }
        return keys;
    }
}
