package com.acme.schoolplatform.security;

import static com.acme.schoolplatform.testsupport.UnauthenticatedResponses.assertUnauthenticated;
import static io.restassured.RestAssured.given;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotEquals;

import io.quarkus.test.common.QuarkusTestResource;
import io.quarkus.test.junit.QuarkusTest;
import io.quarkus.test.oidc.server.OidcWiremockTestResource;
import io.restassured.response.ExtractableResponse;
import io.restassured.response.Response;
import io.smallrye.jwt.build.Jwt;
import io.smallrye.jwt.build.JwtClaimsBuilder;
import java.nio.charset.StandardCharsets;
import java.security.KeyPairGenerator;
import java.security.PrivateKey;
import java.time.Instant;
import java.util.Base64;
import org.junit.jupiter.api.Test;

/**
 * M1-01 / ADR-014: bearer tokens are validated for signature, issuer, audience and expiry, and are
 * accepted only in the Authorization header. Runs against the in-JVM OIDC WireMock server; the
 * test resource is global, so every @QuarkusTest in this module uses it.
 */
@QuarkusTest
@QuarkusTestResource(OidcWiremockTestResource.class)
class OidcTokenValidationTest {

    static final String ISSUER = "https://issuer.example.test/realms/school-platform";
    static final String AUDIENCE = "school-platform-api";
    /** Synthetic subject; identity is (iss, sub) only. */
    static final String SUBJECT = "6f1c2a7e-0000-4000-8000-000000000003";

    /** Private key matching kid "1" in the WireMock JWKS (bundled in quarkus-test-oidc-server). */
    private static final String SIGNING_KEY = "privateKey.jwk";
    private static final String PROTECTED_PATH = "/api/v1/me";

    static String validAccessToken() {
        return claims().audience(AUDIENCE).jws().keyId("1").sign(SIGNING_KEY);
    }

    private static JwtClaimsBuilder claims() {
        Instant now = Instant.now();
        return Jwt.issuer(ISSUER)
                .subject(SUBJECT)
                .issuedAt(now)
                .expiresAt(now.plusSeconds(300))
                .claim("typ", "Bearer");
    }

    /** BD-001: every rejection is the same generic problem+json, never echoing the credential. */
    private static void assertRejected(String authorizationHeader) throws Exception {
        String reference = given().when().get(PROTECTED_PATH).then().extract().asString();
        ExtractableResponse<Response> response =
                given().header("Authorization", authorizationHeader).when().get(PROTECTED_PATH).then().extract();
        assertUnauthenticated(response, authorizationHeader.substring(authorizationHeader.indexOf(' ') + 1));
        assertEquals(reference, response.asString(), "the body never reveals why the token was rejected");
    }

    @Test
    void noTokenIsRejected() throws Exception {
        assertUnauthenticated(given().when().get(PROTECTED_PATH).then().extract(), null);
    }

    @Test
    void malformedTokenIsRejected() throws Exception {
        assertRejected("Bearer not-a-jwt");
    }

    @Test
    void nonBearerSchemeIsRejected() throws Exception {
        assertRejected("Basic ZGV2LnRlYWNoZXI6eA==");
    }

    @Test
    void tokenSignedWithUnknownKeyIsRejected() throws Exception {
        KeyPairGenerator generator = KeyPairGenerator.getInstance("RSA");
        generator.initialize(2048);
        PrivateKey attackerKey = generator.generateKeyPair().getPrivate();
        assertRejected("Bearer " + claims().audience(AUDIENCE).jws().keyId("1").sign(attackerKey));
    }

    @Test
    void unsignedAlgNoneTokenIsRejected() throws Exception {
        Base64.Encoder b64 = Base64.getUrlEncoder().withoutPadding();
        String header = b64.encodeToString("{\"alg\":\"none\",\"kid\":\"1\"}".getBytes(StandardCharsets.UTF_8));
        long exp = Instant.now().plusSeconds(300).getEpochSecond();
        String payload = b64.encodeToString(("{\"iss\":\"" + ISSUER + "\",\"sub\":\"" + SUBJECT
                + "\",\"aud\":\"" + AUDIENCE + "\",\"exp\":" + exp + "}").getBytes(StandardCharsets.UTF_8));
        assertRejected("Bearer " + header + "." + payload + ".");
    }

    @Test
    void expiredTokenIsRejected() throws Exception {
        Instant past = Instant.now().minusSeconds(3600);
        String token = Jwt.issuer(ISSUER).subject(SUBJECT).audience(AUDIENCE)
                .issuedAt(past).expiresAt(past.plusSeconds(300))
                .jws().keyId("1").sign(SIGNING_KEY);
        assertRejected("Bearer " + token);
    }

    @Test
    void wrongIssuerIsRejected() throws Exception {
        String token = claims().issuer("https://attacker.example.test/realms/school-platform")
                .audience(AUDIENCE).jws().keyId("1").sign(SIGNING_KEY);
        assertRejected("Bearer " + token);
    }

    @Test
    void missingAudienceIsRejected() throws Exception {
        assertRejected("Bearer " + claims().jws().keyId("1").sign(SIGNING_KEY));
    }

    @Test
    void wrongAudienceIsRejected() throws Exception {
        assertRejected("Bearer " + claims().audience("some-other-api").jws().keyId("1").sign(SIGNING_KEY));
    }

    @Test
    void idTokenUsedAsBearerIsRejected() throws Exception {
        // An OIDC ID token is addressed to the client (aud = client id), not to the API.
        String idToken = claims().audience("school-platform-app")
                .claim("typ", "ID").claim("azp", "school-platform-app")
                .jws().keyId("1").sign(SIGNING_KEY);
        assertRejected("Bearer " + idToken);
    }

    @Test
    void tokenInQueryParameterIsRejected() throws Exception {
        String token = validAccessToken();
        assertUnauthenticated(given().queryParam("access_token", token)
                .when().get(PROTECTED_PATH).then().extract(), token);
    }

    @Test
    void validAccessTokenPassesAuthentication() {
        int status = given().header("Authorization", "Bearer " + validAccessToken())
                .when().get(PROTECTED_PATH)
                .then().extract().statusCode();
        // GET /me (M1-05) needs no school context, so a valid token alone gets 200.
        assertNotEquals(401, status);
        assertNotEquals(403, status);
        assertEquals(200, status);
    }

    @Test
    void operationalEndpointsStayPublic() {
        given().when().get("/q/health").then().statusCode(200);
        given().when().get("/q/openapi").then().statusCode(200);
    }
}
