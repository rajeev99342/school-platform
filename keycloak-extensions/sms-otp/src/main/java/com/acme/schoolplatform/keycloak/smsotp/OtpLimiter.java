package com.acme.schoolplatform.keycloak.smsotp;

import java.net.Inet6Address;
import java.net.InetAddress;
import java.net.UnknownHostException;
import java.util.HexFormat;
import java.util.regex.Pattern;
import org.jboss.logging.Logger;
import org.keycloak.models.SingleUseObjectProvider;

/**
 * Send limits, the abuse challenge trigger, per-OTP tries, the failure block and the
 * account-creation lock (ADR-025, Q-OTP-1; ADR-026 for prefixes, the soft realm threshold and the
 * challenge). Everything lives in Keycloak's {@link SingleUseObjectProvider}; every key is
 * namespaced and built from {@code HMAC(serverKey, ...)}, never the plain number or address.
 */
public final class OtpLimiter {

    private static final Logger LOG = Logger.getLogger(OtpLimiter.class);
    private static final String NS = "sp-otp:";
    private static final long HOUR = 3_600;
    private static final long DAY = 86_400;
    /** Slots outlive their window a little, so a window never "reopens" early. */
    private static final long SLOT_GRACE = 60;
    private static final long CREATION_LOCK_SECONDS = 60;
    private static final Pattern IP_LITERAL = Pattern.compile("^[0-9A-Fa-f:.]+$");

    /** Why a send was refused; never shown to the user (they all get the same text). */
    public enum SendDecision {
        ALLOWED, PHONE_BLOCKED, IP_HOURLY_LIMIT, PREFIX_HOURLY_LIMIT, RESEND_TOO_SOON, PHONE_HOURLY_LIMIT,
        PHONE_DAILY_LIMIT, REALM_DAILY_LIMIT
    }

    /** A claimed failure slot (null when none could be claimed) and whether this failure set the block. */
    public record Failure(String slotKey, String blockKey, boolean blockedNow) {
    }

    private final SingleUseObjectProvider store;
    private final OtpHasher hasher;
    private final OtpPolicy policy;

    public OtpLimiter(SingleUseObjectProvider store, OtpHasher hasher, OtpPolicy policy) {
        this.store = store;
        this.hasher = hasher;
        this.policy = policy;
    }

    /**
     * Whether the next send from this client must carry a solved challenge (ADR-026): the realm
     * passed its daily alert threshold, or this IP or its prefix passed its hourly challenge
     * threshold. It never depends on the number, so it reveals nothing about accounts.
     */
    public boolean challengeRequired(String clientIp, String realmId, long nowSeconds) {
        return SlotCounter.taken(store, realmDayPrefix(realmId, nowSeconds), policy.realmAlertPerDay())
                || SlotCounter.taken(store, SlotCounter.window(NS + "ip-h:" + ipKey(clientIp), nowSeconds, HOUR),
                        policy.ipChallengeAfterPerHour())
                || SlotCounter.taken(store,
                        SlotCounter.window(NS + "pfx-h:" + prefixKey(clientIp), nowSeconds, HOUR),
                        policy.prefixChallengeAfterPerHour());
    }

    /** Whether sends to and codes for this number are blocked after too many wrong codes. */
    public boolean isBlocked(String phone) {
        return store.contains(NS + "block:" + phoneKey(phone));
    }

    /**
     * Checks and consumes the send budget, cheapest refusal first. The realm-wide budget is
     * consumed last, so refused sends never drain it. Passing the realm alert threshold logs one
     * alert per day; the hard realm limit is only a cost backstop (ADR-026).
     */
    public SendDecision reserveSend(String phone, String clientIp, String realmId, long nowSeconds) {
        String phoneKey = phoneKey(phone);
        if (store.contains(NS + "block:" + phoneKey)) {
            return SendDecision.PHONE_BLOCKED;
        }
        if (!claim("ip-h:" + ipKey(clientIp), nowSeconds, HOUR, policy.ipMaxPerHour())) {
            return SendDecision.IP_HOURLY_LIMIT;
        }
        if (!claim("pfx-h:" + prefixKey(clientIp), nowSeconds, HOUR, policy.prefixMaxPerHour())) {
            return SendDecision.PREFIX_HOURLY_LIMIT;
        }
        if (!store.putIfAbsent(NS + "gap:" + phoneKey, policy.resendIntervalSeconds())) {
            return SendDecision.RESEND_TOO_SOON;
        }
        if (!claim("ph-h:" + phoneKey, nowSeconds, HOUR, policy.phoneMaxPerHour())) {
            return SendDecision.PHONE_HOURLY_LIMIT;
        }
        if (!claim("ph-d:" + phoneKey, nowSeconds, DAY, policy.phoneMaxPerDay())) {
            return SendDecision.PHONE_DAILY_LIMIT;
        }
        String realmSlot = SlotCounter.claim(store, realmDayPrefix(realmId, nowSeconds), policy.realmMaxPerDay(),
                DAY + SLOT_GRACE);
        if (realmSlot == null) {
            alertOnce("realm-max", realmId, nowSeconds, "ALERT phone-otp: realm %s reached its hard daily SMS "
                    + "limit of %d; OTP sending is stopped until the window resets (cost backstop, ADR-026)",
                    policy.realmMaxPerDay());
            return SendDecision.REALM_DAILY_LIMIT;
        }
        if (SlotCounter.index(realmSlot) == policy.realmAlertPerDay()) {
            alertOnce("realm-alert", realmId, nowSeconds, "ALERT phone-otp: realm %s sent %d SMS today; every "
                    + "further send needs a solved challenge until the window resets (ADR-026)",
                    policy.realmAlertPerDay());
        }
        return SendDecision.ALLOWED;
    }

    private void alertOnce(String kind, String realmId, long nowSeconds, String format, int limit) {
        String alertKey = SlotCounter.window(NS + kind + ":" + realmId, nowSeconds, DAY);
        if (store.putIfAbsent(alertKey, DAY + SLOT_GRACE)) {
            LOG.errorf(format, realmId, limit);
        }
    }

    private static String realmDayPrefix(String realmId, long nowSeconds) {
        return SlotCounter.window(NS + "realm-d:" + realmId, nowSeconds, DAY);
    }

    private String ipKey(String clientIp) {
        return hasher.counterKey("ip", ipBucket(clientIp));
    }

    private String prefixKey(String clientIp) {
        return hasher.counterKey("prefix", prefixBucket(clientIp));
    }

    /** Claims try number 1..otpMaxAttempts of one issued OTP; 0 when all tries are used. */
    public int claimAttempt(String otpId) {
        for (int n = 1; n <= policy.otpMaxAttempts(); n++) {
            if (store.putIfAbsent(NS + "try:" + otpId + ":" + n, policy.otpTtlSeconds() + SLOT_GRACE)) {
                return n;
            }
        }
        return 0;
    }

    /**
     * Records one wrong-code attempt for the number, before the code is compared. The tenth
     * failure in the 24 h window blocks sends to the number for {@code phoneBlockSeconds}.
     */
    public Failure recordFailure(String phone, long nowSeconds) {
        String phoneKey = phoneKey(phone);
        String prefix = SlotCounter.window(NS + "fail-d:" + phoneKey, nowSeconds, DAY);
        int limit = policy.phoneMaxFailuresPerDay();
        String slot = SlotCounter.claim(store, prefix, limit, DAY + SLOT_GRACE);
        String blockKey = NS + "block:" + phoneKey;
        boolean blockedNow = false;
        if (slot == null || slot.equals(prefix + ":" + limit)) {
            blockedNow = store.putIfAbsent(blockKey, policy.phoneBlockSeconds());
        }
        return new Failure(slot, blockKey, blockedNow);
    }

    /** The code turned out to be right: the attempt recorded before the comparison is withdrawn. */
    public void forgive(Failure failure) {
        if (failure.slotKey() != null) {
            store.remove(failure.slotKey());
        }
        if (failure.blockedNow()) {
            store.remove(failure.blockKey());
        }
    }

    /** Single use: only one request may complete a sign-in with a given issued OTP. */
    public boolean claimUse(String otpId) {
        return store.putIfAbsent(NS + "used:" + otpId, policy.otpTtlSeconds() + SLOT_GRACE);
    }

    /** The creation lock for a bare account (Q-OTP-3); it expires on its own and is never released early. */
    public boolean claimCreation(String phone) {
        return store.putIfAbsent(NS + "create:" + phoneKey(phone), CREATION_LOCK_SECONDS);
    }

    private String phoneKey(String phone) {
        return hasher.counterKey("phone", phone);
    }

    private boolean claim(String name, long nowSeconds, long windowSeconds, int limit) {
        String prefix = SlotCounter.window(NS + name, nowSeconds, windowSeconds);
        return SlotCounter.claim(store, prefix, limit, windowSeconds + SLOT_GRACE) != null;
    }

    /**
     * The per-IP bucket: IPv4 as is, IPv6 by its /64 prefix (one subscriber usually holds a whole
     * /64). Anything unparsable is counted as itself.
     */
    static String ipBucket(String remoteAddr) {
        if (remoteAddr == null || remoteAddr.isBlank()) {
            return "unknown";
        }
        String literal = remoteAddr.strip();
        if (literal.startsWith("[") && literal.endsWith("]")) {
            literal = literal.substring(1, literal.length() - 1);
        }
        int zone = literal.indexOf('%');
        if (zone >= 0) {
            literal = literal.substring(0, zone);
        }
        if (!literal.contains(":") || !IP_LITERAL.matcher(literal).matches()) {
            return literal;
        }
        try {
            // A literal (checked above), so this never performs a DNS lookup.
            InetAddress address = InetAddress.getByName(literal);
            if (address instanceof Inet6Address) {
                byte[] prefix = new byte[8];
                System.arraycopy(address.getAddress(), 0, prefix, 0, 8);
                return HexFormat.of().formatHex(prefix) + "::/64";
            }
            return address.getHostAddress(); // IPv4-mapped IPv6 comes back as IPv4
        } catch (UnknownHostException e) {
            return literal;
        }
    }

    /**
     * The per-prefix bucket (ADR-026): IPv4 by its /24, IPv6 by its /48, so one provider block or
     * VPS range shares one budget. Anything unparsable is counted as itself.
     */
    static String prefixBucket(String remoteAddr) {
        String bucket = ipBucket(remoteAddr);
        if (bucket.endsWith("::/64")) {
            return bucket.substring(0, 12) + "::/48";
        }
        String[] octets = bucket.split("\\.");
        if (octets.length == 4 && bucket.matches("^[0-9.]+$")) {
            return octets[0] + "." + octets[1] + "." + octets[2] + ".0/24";
        }
        return bucket;
    }
}
