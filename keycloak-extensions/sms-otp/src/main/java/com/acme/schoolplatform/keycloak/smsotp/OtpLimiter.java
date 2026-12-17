package com.acme.schoolplatform.keycloak.smsotp;

import java.net.Inet6Address;
import java.net.InetAddress;
import java.net.UnknownHostException;
import java.util.HexFormat;
import java.util.regex.Pattern;
import org.jboss.logging.Logger;
import org.keycloak.models.SingleUseObjectProvider;

/**
 * Send limits, per-OTP tries, the failure block and the account-creation lock (ADR-025,
 * Q-OTP-1). Everything lives in Keycloak's {@link SingleUseObjectProvider}; every key is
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
        ALLOWED, PHONE_BLOCKED, IP_HOURLY_LIMIT, RESEND_TOO_SOON, PHONE_HOURLY_LIMIT,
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
     * Checks and consumes the send budget, cheapest refusal first. The realm-wide budget is
     * consumed last, so refused sends never drain it.
     */
    public SendDecision reserveSend(String phone, String clientIp, String realmId, long nowSeconds) {
        String phoneKey = phoneKey(phone);
        if (store.contains(NS + "block:" + phoneKey)) {
            return SendDecision.PHONE_BLOCKED;
        }
        String ipKey = hasher.counterKey("ip", ipBucket(clientIp));
        if (!claim("ip-h:" + ipKey, nowSeconds, HOUR, policy.ipMaxPerHour())) {
            return SendDecision.IP_HOURLY_LIMIT;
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
        if (!claim("realm-d:" + realmId, nowSeconds, DAY, policy.realmMaxPerDay())) {
            String alertKey = SlotCounter.window(NS + "realm-alert:" + realmId, nowSeconds, DAY);
            if (store.putIfAbsent(alertKey, DAY + SLOT_GRACE)) {
                LOG.errorf("ALERT phone-otp: realm %s reached its daily SMS limit of %d; OTP sending is "
                        + "stopped until the window resets (circuit breaker, ADR-025)", realmId,
                        policy.realmMaxPerDay());
            }
            return SendDecision.REALM_DAILY_LIMIT;
        }
        return SendDecision.ALLOWED;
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
}
