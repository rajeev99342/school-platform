package com.acme.schoolplatform.keycloak.smsotp;

import java.security.SecureRandom;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.keycloak.Config;
import org.keycloak.common.util.Environment;
import org.keycloak.authentication.Authenticator;
import org.keycloak.authentication.AuthenticatorFactory;
import org.keycloak.models.AuthenticationExecutionModel;
import org.keycloak.models.KeycloakSession;
import org.keycloak.models.KeycloakSessionFactory;
import org.keycloak.provider.ProviderConfigProperty;

/**
 * Provider {@code phone-otp} (ADR-025). Start-up fails closed when the OTP HMAC key
 * ({@code KC_SPI_AUTHENTICATOR__PHONE_OTP__HMAC_KEY}) is missing or short, or when no
 * {@code sms-sender} provider is configured and available.
 */
public class PhoneOtpAuthenticatorFactory implements AuthenticatorFactory {

    public static final String ID = "phone-otp";
    public static final String HMAC_KEY_OPTION = "hmac-key";

    private static final SecureRandom RANDOM = new SecureRandom();
    private static final AuthenticationExecutionModel.Requirement[] REQUIREMENTS = {
            AuthenticationExecutionModel.Requirement.REQUIRED,
            AuthenticationExecutionModel.Requirement.DISABLED};
    private static final Map<String, String> HELP = Map.ofEntries(
            Map.entry(OtpPolicy.OTP_TTL_SECONDS, "How long a code stays valid, in seconds."),
            Map.entry(OtpPolicy.OTP_MAX_ATTEMPTS, "Wrong tries allowed per code; then the code is deleted."),
            Map.entry(OtpPolicy.RESEND_INTERVAL_SECONDS, "Minimum seconds between two codes to the same number."),
            Map.entry(OtpPolicy.PHONE_MAX_PER_HOUR, "Codes per number per clock hour."),
            Map.entry(OtpPolicy.PHONE_MAX_PER_DAY, "Codes per number per UTC day."),
            Map.entry(OtpPolicy.PHONE_MAX_FAILURES_PER_DAY, "Wrong codes per number per UTC day before the number is blocked."),
            Map.entry(OtpPolicy.PHONE_BLOCK_SECONDS, "How long a number stays blocked after too many wrong codes, in seconds."),
            Map.entry(OtpPolicy.IP_MAX_PER_HOUR, "Codes per client IP (IPv6: per /64) per clock hour."),
            Map.entry(OtpPolicy.REALM_MAX_PER_DAY, "Hard limit of codes for the whole realm per UTC day; then sending stops (cost backstop)."),
            Map.entry(OtpPolicy.PREFIX_MAX_PER_HOUR, "Codes per IPv4 /24 or IPv6 /48 per clock hour."),
            Map.entry(OtpPolicy.REALM_ALERT_PER_DAY, "Codes for the whole realm per UTC day before an alert and a challenge for every send."),
            Map.entry(OtpPolicy.IP_CHALLENGE_AFTER_PER_HOUR, "Codes per client IP per clock hour before sends from it need a challenge."),
            Map.entry(OtpPolicy.PREFIX_CHALLENGE_AFTER_PER_HOUR, "Codes per IPv4 /24 or IPv6 /48 per clock hour before a challenge."),
            Map.entry(OtpPolicy.POW_BITS, "Difficulty of the browser challenge in leading zero bits (at most 24)."));

    private OtpHasher hasher;
    private boolean devSender;

    @Override
    public void init(Config.Scope config) {
        // Outside dev mode the key must be random bytes and not an example value (S8-06).
        hasher = new OtpHasher(config.get(HMAC_KEY_OPTION), !Environment.isDevMode());
        devSender = LogSmsSenderFactory.ID.equals(Config.getProvider(SmsSenderSpi.NAME));
    }

    @Override
    public void postInit(KeycloakSessionFactory factory) {
        String provider = Config.getProvider(SmsSenderSpi.NAME);
        if (provider == null || provider.isBlank()) {
            throw new IllegalStateException("phone-otp: no sms-sender provider is configured "
                    + "(set KC_SPI_SMS_SENDER__PROVIDER); refusing to start");
        }
        if (factory.getProviderFactory(SmsSender.class, provider) == null) {
            throw new IllegalStateException("phone-otp: the configured sms-sender provider is not available; "
                    + "refusing to start");
        }
    }

    @Override
    public Authenticator create(KeycloakSession session) {
        return new PhoneOtpAuthenticator(hasher, RANDOM, devSender);
    }

    @Override
    public String getId() {
        return ID;
    }

    @Override
    public String getDisplayType() {
        return "Phone number + SMS OTP";
    }

    @Override
    public String getReferenceCategory() {
        return "phone-otp";
    }

    @Override
    public boolean isConfigurable() {
        return true;
    }

    @Override
    public AuthenticationExecutionModel.Requirement[] getRequirementChoices() {
        return REQUIREMENTS;
    }

    @Override
    public boolean isUserSetupAllowed() {
        return false;
    }

    @Override
    public String getHelpText() {
        return "Asks for an Indian mobile number, sends a one-time code by SMS and signs in (or creates) "
                + "the account with that phone_number after the code is verified (ADR-025).";
    }

    @Override
    public List<ProviderConfigProperty> getConfigProperties() {
        List<ProviderConfigProperty> properties = new ArrayList<>();
        OtpPolicy.DEFAULTS.forEach((name, value) -> {
            ProviderConfigProperty property = new ProviderConfigProperty();
            property.setName(name);
            property.setLabel(name);
            property.setType(ProviderConfigProperty.STRING_TYPE);
            property.setDefaultValue(String.valueOf(value));
            property.setHelpText(HELP.get(name));
            properties.add(property);
        });
        return properties;
    }

    @Override
    public void close() {
    }
}
