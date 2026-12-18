package com.acme.schoolplatform.keycloak.smsotp;

import java.nio.charset.StandardCharsets;
import java.security.GeneralSecurityException;
import java.security.MessageDigest;
import java.util.Base64;
import java.util.HexFormat;
import java.util.Locale;
import java.util.regex.Pattern;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

/**
 * HMAC-SHA256 with the server key (ADR-025). The key comes from Keycloak's configuration, never
 * from the session store. Inputs are length-prefixed, so no two different input tuples produce
 * the same message.
 *
 * <p>Outside dev mode the key must be random bytes (S8-06): hex of at least 64 characters or
 * standard base64 of at least 32 bytes ({@code openssl rand -hex 32}), and never a published
 * example value. In dev mode any value of 32 or more characters is accepted. Rotating the key
 * invalidates open codes and resets every counter and block.
 */
public final class OtpHasher {

    /** At least 256 bits of key material, as characters of the configured value. */
    public static final int MIN_KEY_LENGTH = 32;
    /** Bytes of decoded key material required outside dev mode. */
    public static final int MIN_KEY_BYTES = 32;
    private static final String ALGORITHM = "HmacSHA256";
    private static final Pattern HEX = Pattern.compile("^(?:[0-9a-fA-F]{2})+$");
    private static final Pattern BASE64 = Pattern.compile("^[A-Za-z0-9+/]+={0,2}$");
    private static final String[] EXAMPLE_MARKERS = {"dev_only", "change_me", "changeme", "example"};

    private final SecretKeySpec key;

    /** A dev-mode hasher: any key of at least {@link #MIN_KEY_LENGTH} characters. */
    public OtpHasher(String serverKey) {
        this(serverKey, false);
    }

    /** {@code strict} (outside dev mode) requires decoded random key bytes and refuses example values. */
    public OtpHasher(String serverKey, boolean strict) {
        if (serverKey == null || serverKey.strip().length() < MIN_KEY_LENGTH) {
            throw new IllegalStateException("phone-otp: the OTP HMAC key is missing or shorter than "
                    + MIN_KEY_LENGTH + " characters");
        }
        String value = serverKey.strip();
        byte[] decoded = decode(value);
        if (strict) {
            String lower = value.toLowerCase(Locale.ROOT);
            for (String marker : EXAMPLE_MARKERS) {
                if (lower.contains(marker)) {
                    throw new IllegalStateException("phone-otp: the OTP HMAC key is an example value; "
                            + "generate one with 'openssl rand -hex 32'");
                }
            }
            if (decoded == null || decoded.length < MIN_KEY_BYTES) {
                throw new IllegalStateException("phone-otp: outside dev mode the OTP HMAC key must be hex or "
                        + "base64 of at least " + MIN_KEY_BYTES + " random bytes ('openssl rand -hex 32')");
            }
        }
        byte[] material = decoded != null && decoded.length >= MIN_KEY_BYTES
                ? decoded
                : value.getBytes(StandardCharsets.UTF_8);
        this.key = new SecretKeySpec(material, ALGORITHM);
    }

    /** Hex first, then standard base64; null when the value is neither. */
    static byte[] decode(String value) {
        if (HEX.matcher(value).matches()) {
            return HexFormat.of().parseHex(value);
        }
        if (BASE64.matcher(value).matches() && value.length() % 4 == 0) {
            try {
                return Base64.getDecoder().decode(value);
            } catch (IllegalArgumentException e) {
                return null;
            }
        }
        return null;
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
