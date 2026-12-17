package com.acme.schoolplatform.keycloak.smsotp;

import java.util.LinkedHashMap;
import java.util.Map;

/**
 * OTP lifetime, tries and send limits, read from the authenticator config in the realm
 * (ADR-025, owner decision Q-OTP-1). A missing key takes the decided default; a present but
 * invalid value is a configuration error and fails the sign-in closed.
 */
public record OtpPolicy(
        int otpTtlSeconds,
        int otpMaxAttempts,
        int resendIntervalSeconds,
        int phoneMaxPerHour,
        int phoneMaxPerDay,
        int phoneMaxFailuresPerDay,
        int phoneBlockSeconds,
        int ipMaxPerHour,
        int realmMaxPerDay) {

    public static final String OTP_TTL_SECONDS = "otpTtlSeconds";
    public static final String OTP_MAX_ATTEMPTS = "otpMaxAttempts";
    public static final String RESEND_INTERVAL_SECONDS = "resendIntervalSeconds";
    public static final String PHONE_MAX_PER_HOUR = "phoneMaxPerHour";
    public static final String PHONE_MAX_PER_DAY = "phoneMaxPerDay";
    public static final String PHONE_MAX_FAILURES_PER_DAY = "phoneMaxFailuresPerDay";
    public static final String PHONE_BLOCK_SECONDS = "phoneBlockSeconds";
    public static final String IP_MAX_PER_HOUR = "ipMaxPerHour";
    public static final String REALM_MAX_PER_DAY = "realmMaxPerDay";

    /** The values decided by the owner on 2026-12-18 (Q-OTP-1). */
    public static final Map<String, Integer> DEFAULTS;

    static {
        Map<String, Integer> defaults = new LinkedHashMap<>();
        defaults.put(OTP_TTL_SECONDS, 300);
        defaults.put(OTP_MAX_ATTEMPTS, 3);
        defaults.put(RESEND_INTERVAL_SECONDS, 30);
        defaults.put(PHONE_MAX_PER_HOUR, 5);
        defaults.put(PHONE_MAX_PER_DAY, 10);
        defaults.put(PHONE_MAX_FAILURES_PER_DAY, 10);
        defaults.put(PHONE_BLOCK_SECONDS, 86_400);
        defaults.put(IP_MAX_PER_HOUR, 100);
        defaults.put(REALM_MAX_PER_DAY, 500);
        DEFAULTS = java.util.Collections.unmodifiableMap(defaults);
    }

    public static OtpPolicy defaults() {
        return from(Map.of());
    }

    public static OtpPolicy from(Map<String, String> config) {
        Map<String, String> source = config == null ? Map.of() : config;
        return new OtpPolicy(
                read(source, OTP_TTL_SECONDS),
                read(source, OTP_MAX_ATTEMPTS),
                read(source, RESEND_INTERVAL_SECONDS),
                read(source, PHONE_MAX_PER_HOUR),
                read(source, PHONE_MAX_PER_DAY),
                read(source, PHONE_MAX_FAILURES_PER_DAY),
                read(source, PHONE_BLOCK_SECONDS),
                read(source, IP_MAX_PER_HOUR),
                read(source, REALM_MAX_PER_DAY));
    }

    private static int read(Map<String, String> config, String key) {
        String raw = config.get(key);
        if (raw == null || raw.isBlank()) {
            return DEFAULTS.get(key);
        }
        try {
            int value = Integer.parseInt(raw.strip());
            if (value < 1) {
                throw new IllegalStateException("phone-otp config " + key + " must be a positive integer");
            }
            return value;
        } catch (NumberFormatException e) {
            throw new IllegalStateException("phone-otp config " + key + " must be a positive integer", e);
        }
    }
}
