package com.acme.schoolplatform.keycloak.smsotp;

import java.util.LinkedHashMap;
import java.util.Map;

/**
 * OTP lifetime, tries, send limits and the abuse challenge, read from the authenticator config in
 * the realm (ADR-025 and ADR-026, owner decisions Q-OTP-1 and S8-01). A missing key takes the
 * decided default; a present but invalid value is a configuration error and fails the sign-in
 * closed.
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
        int realmMaxPerDay,
        int prefixMaxPerHour,
        int realmAlertPerDay,
        int ipChallengeAfterPerHour,
        int prefixChallengeAfterPerHour,
        int powBits) {

    public static final String OTP_TTL_SECONDS = "otpTtlSeconds";
    public static final String OTP_MAX_ATTEMPTS = "otpMaxAttempts";
    public static final String RESEND_INTERVAL_SECONDS = "resendIntervalSeconds";
    public static final String PHONE_MAX_PER_HOUR = "phoneMaxPerHour";
    public static final String PHONE_MAX_PER_DAY = "phoneMaxPerDay";
    public static final String PHONE_MAX_FAILURES_PER_DAY = "phoneMaxFailuresPerDay";
    public static final String PHONE_BLOCK_SECONDS = "phoneBlockSeconds";
    public static final String IP_MAX_PER_HOUR = "ipMaxPerHour";
    public static final String REALM_MAX_PER_DAY = "realmMaxPerDay";
    public static final String PREFIX_MAX_PER_HOUR = "prefixMaxPerHour";
    public static final String REALM_ALERT_PER_DAY = "realmAlertPerDay";
    public static final String IP_CHALLENGE_AFTER_PER_HOUR = "ipChallengeAfterPerHour";
    public static final String PREFIX_CHALLENGE_AFTER_PER_HOUR = "prefixChallengeAfterPerHour";
    public static final String POW_BITS = "powBits";

    /** Above this the browser would need far too long to solve the challenge. */
    public static final int MAX_POW_BITS = 24;

    /** The values decided by the owner on 2026-12-18 (Q-OTP-1, changed by S8-01 / ADR-026). */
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
        // ADR-026: 500 a day is now the alert threshold that turns on the challenge for everyone;
        // the hard stop is a cost backstop well above normal use (the provider's spend cap is the
        // real ceiling).
        defaults.put(REALM_MAX_PER_DAY, 5_000);
        defaults.put(PREFIX_MAX_PER_HOUR, 300);
        defaults.put(REALM_ALERT_PER_DAY, 500);
        defaults.put(IP_CHALLENGE_AFTER_PER_HOUR, 10);
        defaults.put(PREFIX_CHALLENGE_AFTER_PER_HOUR, 30);
        defaults.put(POW_BITS, 18);
        DEFAULTS = java.util.Collections.unmodifiableMap(defaults);
    }

    public static OtpPolicy defaults() {
        return from(Map.of());
    }

    public static OtpPolicy from(Map<String, String> config) {
        Map<String, String> source = config == null ? Map.of() : config;
        OtpPolicy policy = new OtpPolicy(
                read(source, OTP_TTL_SECONDS),
                read(source, OTP_MAX_ATTEMPTS),
                read(source, RESEND_INTERVAL_SECONDS),
                read(source, PHONE_MAX_PER_HOUR),
                read(source, PHONE_MAX_PER_DAY),
                read(source, PHONE_MAX_FAILURES_PER_DAY),
                read(source, PHONE_BLOCK_SECONDS),
                read(source, IP_MAX_PER_HOUR),
                read(source, REALM_MAX_PER_DAY),
                read(source, PREFIX_MAX_PER_HOUR),
                read(source, REALM_ALERT_PER_DAY),
                read(source, IP_CHALLENGE_AFTER_PER_HOUR),
                read(source, PREFIX_CHALLENGE_AFTER_PER_HOUR),
                read(source, POW_BITS));
        if (policy.realmAlertPerDay() > policy.realmMaxPerDay()) {
            throw new IllegalStateException("phone-otp config " + REALM_ALERT_PER_DAY + " must not exceed "
                    + REALM_MAX_PER_DAY);
        }
        if (policy.powBits() > MAX_POW_BITS) {
            throw new IllegalStateException("phone-otp config " + POW_BITS + " must be at most " + MAX_POW_BITS);
        }
        return policy;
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
