package com.acme.schoolplatform.shared.auth;

import static org.junit.jupiter.api.Assertions.assertDoesNotThrow;
import static org.junit.jupiter.api.Assertions.assertThrows;

import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Test;

class OidcStartupCheckTest {

    private static final String HTTPS_ISSUER = "https://login.example.test/realms/school-platform";
    private static final Optional<List<String>> AUDIENCE = Optional.of(List.of("school-platform-api"));

    @Test
    void httpsIssuerIsAccepted() {
        assertDoesNotThrow(() -> OidcStartupCheck.requireHttpsUrl(HTTPS_ISSUER));
    }

    @Test
    void plainHttpIssuerIsRefused() {
        assertThrows(IllegalStateException.class, () -> OidcStartupCheck.requireHttpsUrl(
                "http://login.example.test/realms/school-platform"));
    }

    @Test
    void relativeOrInvalidIssuerIsRefused() {
        assertThrows(IllegalStateException.class,
                () -> OidcStartupCheck.requireHttpsUrl("login.example.test/realms/x"));
        assertThrows(IllegalStateException.class,
                () -> OidcStartupCheck.requireHttpsUrl("https://bad host/realms"));
    }

    @Test
    void enforcedCheckFailsStartupForHttpIssuer() {
        OidcStartupCheck check = new OidcStartupCheck(true, "http://login.example.test/realms/x", AUDIENCE);
        assertThrows(IllegalStateException.class, () -> check.onStart(null));
    }

    @Test
    void enforcedCheckFailsStartupWhenAudienceIsMissing() {
        // Outside dev/test an unset OIDC_AUDIENCE must not silently disable audience validation.
        OidcStartupCheck check = new OidcStartupCheck(true, HTTPS_ISSUER, Optional.empty());
        assertThrows(IllegalStateException.class, () -> check.onStart(null));
    }

    @Test
    void enforcedCheckFailsStartupWhenAudienceIsBlank() {
        OidcStartupCheck check = new OidcStartupCheck(true, HTTPS_ISSUER, Optional.of(List.of(" ")));
        assertThrows(IllegalStateException.class, () -> check.onStart(null));
    }

    @Test
    void enforcedCheckAcceptsHttpsIssuerWithAudience() {
        OidcStartupCheck check = new OidcStartupCheck(true, HTTPS_ISSUER, AUDIENCE);
        assertDoesNotThrow(() -> check.onStart(null));
    }

    @Test
    void checksAreSkippedInDevAndTest() {
        OidcStartupCheck check = new OidcStartupCheck(false, "http://localhost:8180/realms/x", Optional.empty());
        assertDoesNotThrow(() -> check.onStart(null));
    }
}
