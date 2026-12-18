package com.acme.schoolplatform.keycloak.smsotp;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

import java.util.Map;
import org.junit.jupiter.api.Test;

class OtpPolicyTest {

    @Test
    void defaultsAreTheOwnerDecision() {
        assertEquals(new OtpPolicy(300, 3, 30, 5, 10, 10, 86_400, 100, 5_000, 300, 500, 10, 30, 18), OtpPolicy.defaults());
        assertEquals(OtpPolicy.defaults(), OtpPolicy.from(null));
    }

    @Test
    void readsTheAuthenticatorConfig() {
        OtpPolicy policy = OtpPolicy.from(Map.of(OtpPolicy.PHONE_MAX_PER_HOUR, "2", OtpPolicy.OTP_TTL_SECONDS, " 60 "));
        assertEquals(2, policy.phoneMaxPerHour());
        assertEquals(60, policy.otpTtlSeconds());
        assertEquals(10, policy.phoneMaxPerDay());
    }

    @Test
    void invalidValuesFailClosed() {
        for (String bad : new String[] {"0", "-1", "abc", "1.5", "99999999999"}) {
            assertThrows(IllegalStateException.class,
                    () -> OtpPolicy.from(Map.of(OtpPolicy.REALM_MAX_PER_DAY, bad)), bad);
        }
    }

    @Test
    void theAlertThresholdMayNotExceedTheHardLimitAndTheChallengeStaysSolvable() {
        assertThrows(IllegalStateException.class, () -> OtpPolicy.from(Map.of(
                OtpPolicy.REALM_ALERT_PER_DAY, "600", OtpPolicy.REALM_MAX_PER_DAY, "500")));
        assertThrows(IllegalStateException.class, () -> OtpPolicy.from(Map.of(OtpPolicy.POW_BITS, "25")));
        assertEquals(24, OtpPolicy.from(Map.of(OtpPolicy.POW_BITS, "24")).powBits());
    }
}
