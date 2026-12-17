package com.acme.schoolplatform.shared.auth;

import io.quarkus.runtime.StartupEvent;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.enterprise.event.Observes;
import java.net.URI;
import java.util.List;
import java.util.Locale;
import java.util.Optional;
import org.eclipse.microprofile.config.inject.ConfigProperty;

/**
 * Fails startup outside local dev/test when the OIDC configuration is unsafe (ADR-014):
 * the auth server URL must be https, the expected token issuer must be pinned to a non-blank https
 * URL (identity is (iss, sub), ADR-011; this also refuses the "any" wildcard) and a token audience
 * must be configured. Quarkus treats
 * {@code quarkus.oidc.token.audience} as optional, so an unset {@code OIDC_AUDIENCE} would otherwise
 * silently disable audience validation.
 * {@code school.oidc.enforce-production-checks} is true by default and false only in %dev and %test.
 */
@ApplicationScoped
public class OidcStartupCheck {

    private final boolean enforce;
    private final String authServerUrl;
    private final Optional<List<String>> audience;
    private final Optional<String> issuer;

    OidcStartupCheck(
            @ConfigProperty(name = "school.oidc.enforce-production-checks", defaultValue = "true") boolean enforce,
            @ConfigProperty(name = "quarkus.oidc.auth-server-url") String authServerUrl,
            @ConfigProperty(name = "quarkus.oidc.token.audience") Optional<List<String>> audience,
            @ConfigProperty(name = "quarkus.oidc.token.issuer") Optional<String> issuer) {
        this.enforce = enforce;
        this.authServerUrl = authServerUrl;
        this.audience = audience;
        this.issuer = issuer;
    }

    void onStart(@Observes StartupEvent event) {
        if (enforce) {
            requireHttpsUrl(authServerUrl);
            requireIssuer(issuer);
            requireAudience(audience);
        }
    }

    static void requireHttpsUrl(String url) {
        requireHttpsUrl("quarkus.oidc.auth-server-url", url);
    }

    static void requireIssuer(Optional<String> issuer) {
        if (issuer.isEmpty() || issuer.get().isBlank()) {
            throw new IllegalStateException(
                    "quarkus.oidc.token.issuer (OIDC_ISSUER) must be set outside the dev and test profiles");
        }
        requireHttpsUrl("quarkus.oidc.token.issuer", issuer.get());
    }

    private static void requireHttpsUrl(String property, String url) {
        String scheme;
        String host;
        try {
            URI uri = URI.create(url.trim());
            scheme = uri.getScheme();
            host = uri.getHost();
        } catch (IllegalArgumentException e) {
            throw new IllegalStateException(property + " is not a valid URL", e);
        }
        if (scheme == null || !"https".equals(scheme.toLowerCase(Locale.ROOT)) || host == null) {
            throw new IllegalStateException(property + " must be an https URL outside the dev and test profiles");
        }
    }

    static void requireAudience(Optional<List<String>> audience) {
        boolean present = audience.map(values -> values.stream()
                        .anyMatch(value -> value != null && !value.isBlank()))
                .orElse(false);
        if (!present) {
            throw new IllegalStateException(
                    "quarkus.oidc.token.audience (OIDC_AUDIENCE) must be set outside the dev and test profiles");
        }
    }
}
