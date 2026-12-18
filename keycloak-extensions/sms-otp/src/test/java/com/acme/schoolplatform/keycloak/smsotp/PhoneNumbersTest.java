package com.acme.schoolplatform.keycloak.smsotp;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.Optional;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.NullSource;
import org.junit.jupiter.params.provider.ValueSource;
import org.junit.jupiter.api.Test;

class PhoneNumbersTest {

    @ParameterizedTest
    @ValueSource(strings = {"9876543210", "+919876543210", "09876543210", " 98765 43210 ", "+91 98765-43210",
            "98-7654-3210"})
    void normalisesWellFormedIndianMobiles(String input) {
        assertEquals(Optional.of("+919876543210"), PhoneNumbers.normalise(input));
    }

    @ParameterizedTest
    @ValueSource(strings = {"6000000000", "7000000000", "8000000000"})
    void acceptsEveryMobileLeadingDigit(String input) {
        assertEquals(Optional.of("+91" + input), PhoneNumbers.normalise(input));
    }

    @ParameterizedTest
    @NullSource
    @ValueSource(strings = {"", "5876543210", "987654321", "98765432100", "+929876543210", "919876543210",
            "0091 9876543210", "+91-0-9876543210", "98765abcde", "９８７６５４３２１０", "+91 98765 4321O",
            "98765\n43210", "(98765) 43210", "+91+919876543210", "1234567890123456789012345678901234567890"})
    void rejectsAnythingElse(String input) {
        assertTrue(PhoneNumbers.normalise(input).isEmpty(), "should reject: " + input);
    }

    @Test
    void masksAllButTheFirstTwoAndLastTwoNationalDigits() {
        assertEquals("+91 98xxxxxx21", PhoneNumbers.mask("+919812345621"));
        assertThrows(IllegalArgumentException.class, () -> PhoneNumbers.mask("9812345621"));
    }

    @Test
    void logsOnlyTheLastTwoDigits() {
        assertEquals("********21", PhoneNumbers.lastTwo("+919812345621"));
        assertEquals("**", PhoneNumbers.lastTwo(null));
    }

    @Test
    void userProfilePatternMatchesNormalisedOutputOnly() {
        assertTrue(PhoneNumbers.E164_INDIA.matcher("+919876543210").matches());
        assertTrue(!PhoneNumbers.E164_INDIA.matcher("9876543210").matches());
        assertTrue(!PhoneNumbers.E164_INDIA.matcher("+915876543210").matches());
    }

    @org.junit.jupiter.api.Test
    void theSyntheticDevRangeIsRecognised() {
        org.junit.jupiter.api.Assertions.assertTrue(PhoneNumbers.isReservedDev("+919999900001"));
        org.junit.jupiter.api.Assertions.assertTrue(PhoneNumbers.isReservedDev("+919999909999"));
        org.junit.jupiter.api.Assertions.assertFalse(PhoneNumbers.isReservedDev("+919999910000"));
        org.junit.jupiter.api.Assertions.assertFalse(PhoneNumbers.isReservedDev("+919876500001"));
        org.junit.jupiter.api.Assertions.assertFalse(PhoneNumbers.isReservedDev(null));
    }
}
