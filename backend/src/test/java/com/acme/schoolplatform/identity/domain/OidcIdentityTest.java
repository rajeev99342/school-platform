package com.acme.schoolplatform.identity.domain;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

import com.acme.schoolplatform.identity.domain.InvalidOidcIdentityException.Reason;
import java.util.stream.Stream;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.Arguments;
import org.junit.jupiter.params.provider.MethodSource;

class OidcIdentityTest {

    private static final String ISSUER = "https://issuer.example.test/realms/school-platform";
    private static final String OTHER_ISSUER = "https://other-issuer.example.test/realms/school-platform";

    static Stream<Arguments> invalidSubjects() {
        return Stream.of(
                Arguments.of(null, Reason.MISSING),
                Arguments.of("", Reason.EMPTY),
                Arguments.of(" sub", Reason.ILLEGAL_CHARACTER),
                Arguments.of("sub ", Reason.ILLEGAL_CHARACTER),
                Arguments.of("s ub", Reason.ILLEGAL_CHARACTER),
                Arguments.of("sub\t", Reason.ILLEGAL_CHARACTER),
                Arguments.of("sub\n", Reason.ILLEGAL_CHARACTER),
                Arguments.of("subé", Reason.ILLEGAL_CHARACTER),
                Arguments.of("sub\u007f", Reason.ILLEGAL_CHARACTER),
                Arguments.of("sub\u0000", Reason.ILLEGAL_CHARACTER),
                Arguments.of("x".repeat(256), Reason.TOO_LONG));
    }

    @ParameterizedTest
    @MethodSource("invalidSubjects")
    void invalidSubjectsAreRejectedWithoutEchoingTheValue(String subject, Reason reason) {
        InvalidOidcIdentityException error =
                assertThrows(InvalidOidcIdentityException.class, () -> OidcIdentity.of(ISSUER, subject));
        assertEquals(OidcIdentity.Part.SUBJECT, error.part());
        assertEquals(reason, error.reason());
        assertEquals("SUBJECT:" + reason, error.getMessage());
    }

    @Test
    void invalidIssuerIsRejected() {
        assertEquals(Reason.MISSING,
                assertThrows(InvalidOidcIdentityException.class, () -> OidcIdentity.of(null, "abc")).reason());
        assertEquals(Reason.EMPTY,
                assertThrows(InvalidOidcIdentityException.class, () -> OidcIdentity.of("", "abc")).reason());
        assertEquals(Reason.ILLEGAL_CHARACTER,
                assertThrows(InvalidOidcIdentityException.class, () -> OidcIdentity.of(ISSUER + " ", "abc")).reason());
        assertEquals(Reason.TOO_LONG, assertThrows(InvalidOidcIdentityException.class,
                () -> OidcIdentity.of("https://" + "x".repeat(250), "abc")).reason());
    }

    @Test
    void boundaryValuesAreAcceptedUnchanged() {
        String max = "s".repeat(OidcIdentity.MAX_LENGTH);
        assertEquals(max, OidcIdentity.of(ISSUER, max).subject());
        assertEquals("a", OidcIdentity.of(ISSUER, "a").subject());
        // Whole printable range 0x21..0x7E is legal and never trimmed or normalised.
        StringBuilder printable = new StringBuilder();
        for (char c = 0x21; c <= 0x7E; c++) {
            printable.append(c);
        }
        assertEquals(printable.toString(), OidcIdentity.of(ISSUER, printable.toString()).subject());
    }

    @Test
    void identityIsIssuerAndSubjectComparedExactly() {
        assertEquals(OidcIdentity.of(ISSUER, "abc"), OidcIdentity.of(ISSUER, "abc"));
        assertNotEquals(OidcIdentity.of(ISSUER, "abc"), OidcIdentity.of(OTHER_ISSUER, "abc"));
        assertNotEquals(OidcIdentity.of(ISSUER, "abc"), OidcIdentity.of(ISSUER, "ABC"));
    }

    @Test
    void toStringNeverContainsTheSubject() {
        assertFalse(OidcIdentity.of(ISSUER, "secret-subject-value").toString().contains("secret-subject-value"));
    }
}
