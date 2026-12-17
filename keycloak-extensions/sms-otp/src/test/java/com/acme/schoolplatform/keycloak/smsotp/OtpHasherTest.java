package com.acme.schoolplatform.keycloak.smsotp;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.charset.StandardCharsets;
import java.util.HexFormat;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import org.junit.jupiter.api.Test;

class OtpHasherTest {

    private static final String KEY = "0123456789abcdef0123456789abcdef";
    private final OtpHasher hasher = new OtpHasher(KEY);

    @Test
    void isHmacSha256OfTheLengthPrefixedSessionPhoneAndOtp() throws Exception {
        Mac mac = Mac.getInstance("HmacSHA256");
        mac.init(new SecretKeySpec(KEY.getBytes(StandardCharsets.UTF_8), "HmacSHA256"));
        for (String part : new String[] {"otp", "session.tab", "+919876543210", "123456"}) {
            byte[] bytes = part.getBytes(StandardCharsets.UTF_8);
            mac.update(new byte[] {0, 0, 0, (byte) bytes.length});
            mac.update(bytes);
        }
        assertEquals(HexFormat.of().formatHex(mac.doFinal()),
                hasher.otpHash("session.tab", "+919876543210", "123456"));
    }

    @Test
    void dependsOnEveryInputAndTheKey() {
        String base = hasher.otpHash("s1", "+919876543210", "123456");
        assertEquals(base, hasher.otpHash("s1", "+919876543210", "123456"));
        assertNotEquals(base, hasher.otpHash("s2", "+919876543210", "123456"));
        assertNotEquals(base, hasher.otpHash("s1", "+919876543211", "123456"));
        assertNotEquals(base, hasher.otpHash("s1", "+919876543210", "123457"));
        assertNotEquals(base, new OtpHasher(KEY + "x").otpHash("s1", "+919876543210", "123456"));
    }

    @Test
    void concatenationIsUnambiguous() {
        assertNotEquals(hasher.otpHash("ab", "c", "d"), hasher.otpHash("a", "bc", "d"));
        assertNotEquals(hasher.counterKey("phone", "x"), hasher.counterKey("phonex", ""));
    }

    @Test
    void counterKeysNeverContainThePlainValue() {
        String key = hasher.counterKey("phone", "+919876543210");
        assertFalse(key.contains("9876543210"));
        assertEquals(64, key.length());
    }

    @Test
    void comparesDigests() {
        String hash = hasher.otpHash("s", "+919876543210", "123456");
        assertTrue(OtpHasher.matches(hash, hasher.otpHash("s", "+919876543210", "123456")));
        assertFalse(OtpHasher.matches(hash, hasher.otpHash("s", "+919876543210", "654321")));
        assertFalse(OtpHasher.matches(hash, null));
        assertFalse(OtpHasher.matches(null, hash));
    }

    @Test
    void refusesAMissingOrShortKey() {
        assertThrows(IllegalStateException.class, () -> new OtpHasher(null));
        assertThrows(IllegalStateException.class, () -> new OtpHasher(""));
        assertThrows(IllegalStateException.class, () -> new OtpHasher("   " + "x".repeat(31) + "  "));
    }
}
