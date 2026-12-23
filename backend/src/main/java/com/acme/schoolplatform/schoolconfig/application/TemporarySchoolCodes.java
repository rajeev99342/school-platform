package com.acme.schoolplatform.schoolconfig.application;

import jakarta.enterprise.context.ApplicationScoped;
import java.security.SecureRandom;
import java.util.regex.Pattern;

/**
 * Temporary school codes (ADR-028): {@value #PREFIX} plus 8 {@link SecureRandom} characters from
 * {@value #ALPHABET} (no 0, 1, I or O, so a code read aloud or retyped is unambiguous). The
 * permanent code is M2-01b, which reserves the {@value #PREFIX} prefix. Uniqueness is checked by
 * {@link CreateSchool}.
 */
@ApplicationScoped
public class TemporarySchoolCodes {

    static final String PREFIX = "TMP-";
    static final String ALPHABET = "23456789ABCDEFGHJKLMNPQRSTUVWXYZ";
    static final int LENGTH = 8;
    static final Pattern FORMAT = Pattern.compile("^TMP-[" + ALPHABET + "]{" + LENGTH + "}$");

    private final SecureRandom random = new SecureRandom();

    /** A new random temporary code; not checked for uniqueness. */
    public String next() {
        StringBuilder code = new StringBuilder(PREFIX.length() + LENGTH).append(PREFIX);
        for (int i = 0; i < LENGTH; i++) {
            code.append(ALPHABET.charAt(random.nextInt(ALPHABET.length())));
        }
        return code.toString();
    }
}
