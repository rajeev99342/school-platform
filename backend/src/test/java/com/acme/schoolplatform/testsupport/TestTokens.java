package com.acme.schoolplatform.testsupport;

import io.smallrye.jwt.algorithm.SignatureAlgorithm;
import io.smallrye.jwt.build.Jwt;
import io.smallrye.jwt.build.JwtClaimsBuilder;
import io.smallrye.jwt.util.KeyUtils;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.time.Instant;
import org.jose4j.jws.AlgorithmIdentifiers;
import org.jose4j.jws.JsonWebSignature;
import org.jose4j.lang.JoseException;

/** Signs synthetic access tokens accepted by the in-JVM OIDC WireMock server (ADR-014). */
public final class TestTokens {

    public static final String ISSUER = "https://issuer.example.test/realms/school-platform";
    public static final String AUDIENCE = "school-platform-api";
    private static final String SIGNING_KEY = "privateKey.jwk";

    private TestTokens() {
    }

    /** A valid access token whose {@code sub} claim is exactly {@code subject} (any JSON value). */
    public static String withSubject(Object subject) {
        return sign(base().claim("sub", subject));
    }

    /**
     * A correctly signed token whose {@code sub} is a JSON number. Built with jose4j because the
     * smallrye builder refuses non-string subjects.
     */
    public static String withNumericSubject(long subject) {
        long now = Instant.now().getEpochSecond();
        String payload = "{\"iss\":\"" + ISSUER + "\",\"aud\":\"" + AUDIENCE + "\",\"sub\":" + subject
                + ",\"typ\":\"Bearer\",\"iat\":" + now + ",\"exp\":" + (now + 300) + "}";
        JsonWebSignature jws = new JsonWebSignature();
        jws.setPayload(payload);
        jws.setAlgorithmHeaderValue(AlgorithmIdentifiers.RSA_USING_SHA256);
        jws.setKeyIdHeaderValue("1");
        try {
            jws.setKey(KeyUtils.readSigningKey(SIGNING_KEY, "1", SignatureAlgorithm.RS256));
            return jws.getCompactSerialization();
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        } catch (JoseException e) {
            throw new IllegalStateException(e);
        }
    }

    /** A valid access token without a {@code sub} claim. */
    public static String withoutSubject() {
        return sign(base());
    }

    /** An expired token: rejected by the OIDC layer itself (reference 401). */
    public static String expired(String subject) {
        Instant past = Instant.now().minusSeconds(3600);
        return Jwt.issuer(ISSUER).subject(subject).audience(AUDIENCE)
                .issuedAt(past).expiresAt(past.plusSeconds(300))
                .jws().keyId("1").sign(SIGNING_KEY);
    }

    private static JwtClaimsBuilder base() {
        Instant now = Instant.now();
        return Jwt.issuer(ISSUER)
                .audience(AUDIENCE)
                .issuedAt(now)
                .expiresAt(now.plusSeconds(300))
                .claim("typ", "Bearer")
                // Synthetic profile claims that must never reach users.display_name.
                .claim("name", "Synthetic Test Person")
                .claim("preferred_username", "synthetic.user");
    }

    private static String sign(JwtClaimsBuilder claims) {
        return claims.jws().keyId("1").sign(SIGNING_KEY);
    }
}
