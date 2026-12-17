package com.acme.schoolplatform.keycloak.smsotp;

import java.nio.charset.StandardCharsets;
import java.security.GeneralSecurityException;
import java.security.MessageDigest;
import java.util.HexFormat;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

/**
 * HMAC-SHA256 with the server key (ADR-025). The key comes from Keycloak's configuration, never
 * from the session store. Inputs are length-prefixed, so no two different input tuples produce
 * the same message.
 */
public final class OtpHasher {

    /** At least 256 bits of key material, as characters of the configured value. */
    public static final int MIN_KEY_LENGTH = 32;
    private static final String ALGORITHM = "HmacSHA256";

    private final SecretKeySpec key;

    public OtpHasher(String serverKey) {
        if (serverKey == null || serverKey.strip().length() < MIN_KEY_LENGTH) {
            throw new IllegalStateException("phone-otp: the OTP HMAC key is missing or shorter than "
                    + MIN_KEY_LENGTH + " characters");
        }
        this.key = new SecretKeySpec(serverKey.strip().getBytes(StandardCharsets.UTF_8), ALGORITHM);
    }

    /** HMAC(serverKey, authSessionId ‖ phone ‖ otp), hex. The only OTP form ever stored. */
    public String otpHash(String authSessionId, String phone, String otp) {
        return mac("otp", authSessionId, phone, otp);
    }

    /** A stable, non-reversible key for counters and locks, e.g. HMAC(serverKey, phone). */
    public String counterKey(String kind, String value) {
        return mac("key", kind, value);
    }

    /** Constant-time comparison of two hex digests. */
    public static boolean matches(String expectedHex, String actualHex) {
        if (expectedHex == null || actualHex == null) {
            return false;
        }
        return MessageDigest.isEqual(expectedHex.getBytes(StandardCharsets.US_ASCII),
                actualHex.getBytes(StandardCharsets.US_ASCII));
    }

    private String mac(String... parts) {
        try {
            Mac mac = Mac.getInstance(ALGORITHM);
            mac.init(key);
            for (String part : parts) {
                byte[] bytes = part.getBytes(StandardCharsets.UTF_8);
                mac.update(new byte[] {
                        (byte) (bytes.length >>> 24), (byte) (bytes.length >>> 16),
                        (byte) (bytes.length >>> 8), (byte) bytes.length});
                mac.update(bytes);
            }
            return HexFormat.of().formatHex(mac.doFinal());
        } catch (GeneralSecurityException e) {
            throw new IllegalStateException("HmacSHA256 unavailable", e);
        }
    }
}
