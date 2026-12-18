package com.acme.schoolplatform.keycloak.smsotp;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.util.HexFormat;
import java.util.regex.Pattern;

/**
 * The self-hosted send challenge (ADR-026): the page gets a random challenge and the browser finds
 * a number n so that SHA-256(challenge ":" n) starts with {@code bits} zero bits. No third-party
 * service sees the user. It makes bulk sending cost CPU time; it is not a CAPTCHA.
 */
final class ProofOfWork {

    private static final Pattern SOLUTION = Pattern.compile("^[0-9]{1,12}$");

    private ProofOfWork() {
    }

    static String newChallenge(SecureRandom random) {
        byte[] bytes = new byte[16];
        random.nextBytes(bytes);
        return HexFormat.of().formatHex(bytes);
    }

    static boolean verify(String challenge, String solution, int bits) {
        if (challenge == null || solution == null || !SOLUTION.matcher(solution).matches()) {
            return false;
        }
        return leadingZeroBits(sha256(challenge + ":" + solution)) >= bits;
    }

    /** Finds a solution; for tests and tools (the browser does the same in JavaScript). */
    static String solve(String challenge, int bits) {
        for (long n = 0; ; n++) {
            String candidate = Long.toString(n);
            if (verify(challenge, candidate, bits)) {
                return candidate;
            }
        }
    }

    static int leadingZeroBits(byte[] digest) {
        int bits = 0;
        for (byte b : digest) {
            if (b == 0) {
                bits += 8;
                continue;
            }
            return bits + Integer.numberOfLeadingZeros(b & 0xff) - 24;
        }
        return bits;
    }

    private static byte[] sha256(String input) {
        try {
            return MessageDigest.getInstance("SHA-256").digest(input.getBytes(StandardCharsets.US_ASCII));
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException("SHA-256 unavailable", e);
        }
    }
}
