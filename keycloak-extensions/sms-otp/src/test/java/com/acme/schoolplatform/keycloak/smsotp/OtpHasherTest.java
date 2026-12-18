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

    @Test
    void outsideDevModeOnlyRandomKeyBytesAreAccepted() {
        String hex = "a1".repeat(32);
        assertEquals(new OtpHasher(hex, true).counterKey("k", "v"), new OtpHasher(hex, false).counterKey("k", "v"),
                "the same decoded key in both modes");
        new OtpHasher(java.util.Base64.getEncoder().encodeToString(new byte[32]).replace('A', 'B'), true);
        // The published example value, and a long passphrase that is neither hex nor base64.
        assertThrows(IllegalStateException.class,
                () -> new OtpHasher("dev_only_change_me_0123456789abcdef0123456789", true));
        assertThrows(IllegalStateException.class,
                () -> new OtpHasher("this is a long passphrase of forty characters", true));
        assertThrows(IllegalStateException.class, () -> new OtpHasher("ab".repeat(20), true), "20 bytes are too few");
        assertThrows(IllegalStateException.class, () -> new OtpHasher("EXAMPLE" + "a1".repeat(32), true));
        // Dev mode keeps accepting any 32+ characters (Compose, tests).
        new OtpHasher("dev_only_change_me_0123456789abcdef0123456789", false);
    }
}
