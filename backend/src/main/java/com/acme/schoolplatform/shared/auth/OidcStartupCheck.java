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
 * the issuer URL must be https and a token audience must be configured. Quarkus treats
 * {@code quarkus.oidc.token.audience} as optional, so an unset {@code OIDC_AUDIENCE} would otherwise
 * silently disable audience validation.
 * {@code school.oidc.enforce-production-checks} is true by default and false only in %dev and %test.
 */
@ApplicationScoped
public class OidcStartupCheck {

    private final boolean enforce;
    private final String authServerUrl;
    private final Optional<List<String>> audience;

    OidcStartupCheck(
            @ConfigProperty(name = "school.oidc.enforce-production-checks", defaultValue = "true") boolean enforce,
            @ConfigProperty(name = "quarkus.oidc.auth-server-url") String authServerUrl,
            @ConfigProperty(name = "quarkus.oidc.token.audience") Optional<List<String>> audience) {
        this.enforce = enforce;
        this.authServerUrl = authServerUrl;
        this.audience = audience;
    }

    void onStart(@Observes StartupEvent event) {
        if (enforce) {
            requireHttpsUrl(authServerUrl);
            requireAudience(audience);
        }
    }

    static void requireHttpsUrl(String url) {
        String scheme;
        try {
            scheme = URI.create(url.trim()).getScheme();
        } catch (IllegalArgumentException e) {
            throw new IllegalStateException("quarkus.oidc.auth-server-url is not a valid URL", e);
        }
        if (scheme == null || !"https".equals(scheme.toLowerCase(Locale.ROOT))) {
            throw new IllegalStateException(
                    "quarkus.oidc.auth-server-url must use https outside the dev and test profiles");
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
