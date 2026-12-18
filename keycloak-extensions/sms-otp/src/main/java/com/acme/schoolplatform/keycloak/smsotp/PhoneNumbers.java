package com.acme.schoolplatform.keycloak.smsotp;

import java.util.Optional;
import java.util.regex.Pattern;

/**
 * Indian mobile numbers only (ADR-025): 10 digits starting 6-9, with an optional {@code +91} or
 * {@code 0} prefix, normalised to E.164 {@code +91XXXXXXXXXX}. Spaces and hyphens between digits
 * are ignored. Only ASCII digits are accepted.
 */
public final class PhoneNumbers {

    /** The same pattern the realm's user profile enforces for {@code phone_number}. */
    public static final Pattern E164_INDIA = Pattern.compile("^\\+91[6-9][0-9]{9}$");

    /**
     * The synthetic dev users' range {@code +919999900000}–{@code +919999909999} (S8-07). These may
     * belong to real people, so codes go to them only through the dev {@code log} sender.
     */
    public static final Pattern RESERVED_DEV_RANGE = Pattern.compile("^\\+91999990[0-9]{4}$");

    private static final Pattern INPUT = Pattern.compile("^(?:\\+91|0)?([6-9][0-9]{9})$");
    private static final int MAX_INPUT_LENGTH = 32;

    private PhoneNumbers() {
    }

    /** Returns the E.164 form, or empty when the input is not a well-formed Indian mobile number. */
    public static Optional<String> normalise(String input) {
        if (input == null || input.length() > MAX_INPUT_LENGTH) {
            return Optional.empty();
        }
        String compact = input.strip().replace(" ", "").replace("-", "");
        var matcher = INPUT.matcher(compact);
        return matcher.matches() ? Optional.of("+91" + matcher.group(1)) : Optional.empty();
    }

    /** Whether the number is in the synthetic dev users' range (S8-07). */
    public static boolean isReservedDev(String e164) {
        return e164 != null && RESERVED_DEV_RANGE.matcher(e164).matches();
    }

    /** For the OTP page: {@code +91 98xxxxxx21}. */
    public static String mask(String e164) {
        requireE164(e164);
        String national = e164.substring(3);
        return "+91 " + national.substring(0, 2) + "xxxxxx" + national.substring(8);
    }

    /** The only form a number may take in logs: {@code ********21}. */
    public static String lastTwo(String e164) {
        if (e164 == null || e164.length() < 2) {
            return "**";
        }
        return "********" + e164.substring(e164.length() - 2);
    }

    private static void requireE164(String e164) {
        if (e164 == null || !E164_INDIA.matcher(e164).matches()) {
            throw new IllegalArgumentException("not a normalised Indian mobile number");
        }
    }
}
