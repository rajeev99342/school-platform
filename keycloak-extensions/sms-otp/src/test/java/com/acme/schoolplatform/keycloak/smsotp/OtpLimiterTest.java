package com.acme.schoolplatform.keycloak.smsotp;

import static com.acme.schoolplatform.keycloak.smsotp.OtpLimiter.SendDecision.ALLOWED;
import static com.acme.schoolplatform.keycloak.smsotp.OtpLimiter.SendDecision.IP_HOURLY_LIMIT;
import static com.acme.schoolplatform.keycloak.smsotp.OtpLimiter.SendDecision.PHONE_BLOCKED;
import static com.acme.schoolplatform.keycloak.smsotp.OtpLimiter.SendDecision.PHONE_DAILY_LIMIT;
import static com.acme.schoolplatform.keycloak.smsotp.OtpLimiter.SendDecision.PHONE_HOURLY_LIMIT;
import static com.acme.schoolplatform.keycloak.smsotp.OtpLimiter.SendDecision.PREFIX_HOURLY_LIMIT;
import static com.acme.schoolplatform.keycloak.smsotp.OtpLimiter.SendDecision.REALM_DAILY_LIMIT;
import static com.acme.schoolplatform.keycloak.smsotp.OtpLimiter.SendDecision.RESEND_TOO_SOON;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class OtpLimiterTest {

    private static final String PHONE = "+919999900042";
    private static final String IP = "203.0.113.7";
    private static final String REALM = "realm-1";

    private final FakeSingleUseStore store = new FakeSingleUseStore();
    private final OtpHasher hasher = new OtpHasher("0123456789abcdef0123456789abcdef");
    private final OtpLimiter limiter = new OtpLimiter(store, hasher, OtpPolicy.defaults());
    // A UTC day boundary, so hour and day windows start together.
    private long now = 1_800_028_800L - (1_800_028_800L % 86_400);

    @BeforeEach
    void syncClock() {
        store.nowSeconds.set(now);
    }

    private OtpLimiter.SendDecision send(String phone, String ip) {
        store.nowSeconds.set(now);
        return limiter.reserveSend(phone, ip, REALM, now);
    }

    private void advance(long seconds) {
        now += seconds;
        store.nowSeconds.set(now);
    }

    @Test
    void atLeastThirtySecondsBetweenSendsToOneNumber() {
        assertEquals(ALLOWED, send(PHONE, IP));
        advance(29);
        assertEquals(RESEND_TOO_SOON, send(PHONE, IP));
        advance(1);
        assertEquals(ALLOWED, send(PHONE, IP));
        assertEquals(ALLOWED, send("+919999900043", IP), "other numbers are not affected");
    }

    @Test
    void atMostFivePerNumberPerHour() {
        for (int i = 0; i < 5; i++) {
            assertEquals(ALLOWED, send(PHONE, IP));
            advance(31);
        }
        assertEquals(PHONE_HOURLY_LIMIT, send(PHONE, IP));
        advance(3_600);
        assertEquals(ALLOWED, send(PHONE, IP));
    }

    @Test
    void atMostTenPerNumberPerDay() {
        int allowed = 0;
        for (int hour = 0; hour < 23; hour++) {
            for (int i = 0; i < 5; i++) {
                if (send(PHONE, IP) == ALLOWED) {
                    allowed++;
                }
                advance(31);
            }
            advance(3_600 - 5 * 31);
        }
        assertEquals(10, allowed);
        advance(3_600);
        assertEquals(ALLOWED, send(PHONE, IP), "a new UTC day opens a new window");
    }

    @Test
    void atMostOneHundredPerIpPerHour() {
        for (int i = 0; i < 100; i++) {
            assertEquals(ALLOWED, send(String.format("+9199999%05d", i), IP));
        }
        assertEquals(IP_HOURLY_LIMIT, send("+919999912345", IP));
        assertEquals(ALLOWED, send("+919999912345", "203.0.113.8"), "another address has its own budget");
    }

    @Test
    void ipv6IsCountedPerSlash64() {
        assertEquals("20010db8000100020000000000000000".substring(0, 16) + "::/64",
                OtpLimiter.ipBucket("2001:db8:1:2::1"));
        assertEquals(OtpLimiter.ipBucket("2001:db8:1:2::1"), OtpLimiter.ipBucket("2001:db8:1:2:ffff:ffff:ffff:ffff"));
        assertEquals(OtpLimiter.ipBucket("2001:db8:1:2::1"), OtpLimiter.ipBucket("[2001:db8:1:2::9%eth0]"));
        assertFalse(OtpLimiter.ipBucket("2001:db8:1:2::1").equals(OtpLimiter.ipBucket("2001:db8:1:3::1")));
        assertEquals("203.0.113.7", OtpLimiter.ipBucket("::ffff:203.0.113.7"));
        assertEquals("203.0.113.7", OtpLimiter.ipBucket("203.0.113.7"));
        assertEquals("unknown", OtpLimiter.ipBucket(null));
        assertEquals("not-an-ip.example", OtpLimiter.ipBucket("not-an-ip.example"));

        for (int i = 0; i < 100; i++) {
            assertEquals(ALLOWED, send(String.format("+9199999%05d", i), "2001:db8:1:2::" + Integer.toHexString(i + 1)));
        }
        assertEquals(IP_HOURLY_LIMIT, send("+919999912345", "2001:db8:1:2::abcd"));
    }

    @Test
    void realmAlertThresholdTurnsOnTheChallengeAndTheHardLimitIsOnlyABackstop() {
        OtpLimiter small = new OtpLimiter(store, hasher, OtpPolicy.from(java.util.Map.of(
                OtpPolicy.REALM_ALERT_PER_DAY, "500", OtpPolicy.REALM_MAX_PER_DAY, "600")));
        int allowed = 0;
        for (int i = 0; i < 620; i++) {
            // Every send from its own /24, so only the realm counters apply.
            String ip = "10." + (i / 250) + "." + (i % 250) + ".1";
            if (small.reserveSend(String.format("+9187654%05d", i), ip, REALM, now) == ALLOWED) {
                allowed++;
            }
            if (i == 498) {
                assertFalse(small.challengeRequired("192.0.2.1", REALM, now), "below the alert threshold");
            }
        }
        assertEquals(600, allowed, "sending goes on past the alert threshold, up to the hard limit");
        assertTrue(small.challengeRequired("192.0.2.1", REALM, now), "every client is challenged after the alert");
        assertEquals(REALM_DAILY_LIMIT, small.reserveSend("+918765412345", "192.0.2.1", REALM, now));
        assertEquals(1, store.keys().stream().filter(k -> k.contains("realm-alert:")).count());
        assertEquals(1, store.keys().stream().filter(k -> k.contains("realm-max:")).count());
    }

    @Test
    void atMostThreeHundredPerSlash24PerHour() {
        int allowed = 0;
        for (int i = 0; i < 310; i++) {
            if (send(String.format("+9187654%05d", i), "198.51.100." + (i % 250)) == ALLOWED) {
                allowed++;
            }
        }
        assertEquals(300, allowed);
        assertEquals(PREFIX_HOURLY_LIMIT, send("+918765412345", "198.51.100.7"));
        assertEquals(ALLOWED, send("+918765412345", "198.51.101.7"), "another /24 has its own budget");
    }

    @Test
    void prefixesAreSlash24AndSlash48() {
        assertEquals("198.51.100.0/24", OtpLimiter.prefixBucket("198.51.100.77"));
        assertEquals("198.51.100.0/24", OtpLimiter.prefixBucket("::ffff:198.51.100.1"));
        assertEquals(OtpLimiter.prefixBucket("2001:db8:1:2::1"), OtpLimiter.prefixBucket("2001:db8:1:ffff::1"));
        assertNotEquals(OtpLimiter.prefixBucket("2001:db8:1::1"), OtpLimiter.prefixBucket("2001:db8:2::1"));
        assertEquals("unknown", OtpLimiter.prefixBucket(null));
    }

    @Test
    void theChallengeStartsAfterTenSendsFromOneIpAndThirtyFromOnePrefix() {
        for (int i = 0; i < 10; i++) {
            assertFalse(limiter.challengeRequired(IP, REALM, now));
            assertEquals(ALLOWED, send(String.format("+9187654%05d", i), IP));
        }
        assertTrue(limiter.challengeRequired(IP, REALM, now));
        assertFalse(limiter.challengeRequired("203.0.113.8", REALM, now), "another address in the /24 is not yet");
        for (int i = 10; i < 30; i++) {
            send(String.format("+9187654%05d", i), "203.0.113." + (i + 20));
        }
        assertTrue(limiter.challengeRequired("203.0.113.200", REALM, now), "the whole /24 after 30");
        assertFalse(limiter.challengeRequired("192.0.2.1", REALM, now), "other prefixes are not affected");
    }

    @Test
    void aBlockedNumberIsReportedAsBlocked() {
        assertFalse(limiter.isBlocked(PHONE));
        for (int i = 0; i < 10; i++) {
            limiter.recordFailure(PHONE, now);
        }
        assertTrue(limiter.isBlocked(PHONE));
        assertFalse(limiter.isBlocked("+919999900043"));
    }

    @Test
    void refusedSendsDoNotConsumeTheRealmBudget() {
        assertEquals(ALLOWED, send(PHONE, IP));
        for (int i = 0; i < 50; i++) {
            assertEquals(RESEND_TOO_SOON, send(PHONE, IP));
        }
        assertEquals(1, store.keys().stream().filter(k -> k.contains("realm-d:")).count());
    }

    @Test
    void tenWrongCodesBlockSendsForTwentyFourHours() {
        for (int i = 1; i < 10; i++) {
            assertFalse(limiter.recordFailure(PHONE, now).blockedNow());
        }
        assertTrue(limiter.recordFailure(PHONE, now).blockedNow());
        assertEquals(PHONE_BLOCKED, send(PHONE, IP));
        advance(86_399);
        assertEquals(PHONE_BLOCKED, send(PHONE, IP));
        advance(1);
        assertEquals(ALLOWED, send(PHONE, IP));
    }

    @Test
    void aCorrectCodeWithdrawsTheAttemptRecordedBeforeTheComparison() {
        for (int i = 1; i < 10; i++) {
            limiter.recordFailure(PHONE, now);
        }
        OtpLimiter.Failure tenth = limiter.recordFailure(PHONE, now);
        assertTrue(tenth.blockedNow());
        limiter.forgive(tenth);
        assertEquals(ALLOWED, send(PHONE, IP), "the block set by a correct code is lifted");
        assertTrue(limiter.recordFailure(PHONE, now).blockedNow(), "the freed slot is the tenth again");
    }

    @Test
    void threeTriesPerIssuedOtp() {
        assertEquals(1, limiter.claimAttempt("otp-1"));
        assertEquals(2, limiter.claimAttempt("otp-1"));
        assertEquals(3, limiter.claimAttempt("otp-1"));
        assertEquals(0, limiter.claimAttempt("otp-1"));
        assertEquals(1, limiter.claimAttempt("otp-2"));
    }

    @Test
    void concurrentTriesNeverExceedThree() throws Exception {
        ExecutorService pool = Executors.newFixedThreadPool(16);
        List<Future<Integer>> results = new ArrayList<>();
        for (int i = 0; i < 64; i++) {
            results.add(pool.submit(() -> limiter.claimAttempt("otp-race")));
        }
        long granted = 0;
        for (Future<Integer> result : results) {
            if (result.get() > 0) {
                granted++;
            }
        }
        pool.shutdown();
        assertEquals(3, granted);
    }

    @Test
    void anOtpCanBeUsedOnceAndCreationIsLocked() {
        assertTrue(limiter.claimUse("otp-1"));
        assertFalse(limiter.claimUse("otp-1"));
        assertTrue(limiter.claimCreation(PHONE));
        assertFalse(limiter.claimCreation(PHONE));
        assertTrue(limiter.claimCreation("+919999900043"));
    }

    @Test
    void storeKeysNeverContainANumberOrAddress() {
        send(PHONE, IP);
        limiter.recordFailure(PHONE, now);
        limiter.claimCreation(PHONE);
        assertFalse(store.keys().isEmpty());
        for (String key : store.keys()) {
            assertTrue(key.startsWith("sp-otp:"), key);
            assertFalse(key.contains("9999900042") || key.contains("203.0.113"), key);
        }
    }
}
