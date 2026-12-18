package com.acme.schoolplatform.schoolconfig.application;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.acme.schoolplatform.shared.validation.FieldErrors;
import com.acme.schoolplatform.shared.validation.TextRules;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** ADR-027 field rules, without HTTP. */
class SchoolConfigRulesTest {

    @ParameterizedTest
    @ValueSource(strings = {"Asia/Kolkata", "Asia/Kathmandu", "Europe/London", "UTC", "Etc/UTC", "America/Argentina/Buenos_Aires"})
    void ianaRegionIdsAreAccepted(String zone) {
        FieldErrors errors = new FieldErrors();
        assertTrue(SchoolConfigRules.timezone(errors, "timezone", zone).isPresent());
        assertTrue(errors.isEmpty());
    }

    @ParameterizedTest
    @ValueSource(strings = {"+05:30", "UTC+05:30", "GMT+5", "Etc/GMT+5", "Etc/GMT-14", "asia/kolkata", "IST",
            "Asia/Kolkata ", " Asia/Kolkata", "Z", "SystemV/EST5", "SystemV/PST8", "EST5EDT", "GMT0", "Etc/GMT0",
            "EST", "GMT", "Etc/Greenwich"})
    void offsetsCaseVariantsAndAbbreviationsAreRefused(String zone) {
        FieldErrors errors = new FieldErrors();
        assertFalse(SchoolConfigRules.timezone(errors, "timezone", zone).isPresent());
        assertTrue(errors.has("timezone"));
    }

    @ParameterizedTest
    @ValueSource(strings = {"http://a.example.test", "https://a.example.test/x?y=1"})
    void httpAndHttpsWebsitesAreAccepted(String url) {
        assertTrue(SchoolConfigRules.url(new FieldErrors(), "website", url, false, 255).isPresent());
    }

    @ParameterizedTest
    @ValueSource(strings = {"http://a.example.test", "ftp://a.example.test", "https://", "https:///path"})
    void mapUrlMustBeHttpsWithAHost(String url) {
        assertFalse(SchoolConfigRules.url(new FieldErrors(), "address.mapUrl", url, true, 500).isPresent());
    }

    @ParameterizedTest
    @ValueSource(strings = {"MAIN", "AB", "NORTH-2", "0-A", "ABCDEFGHIJKLMNOPQRST"})
    void validCampusCodes(String code) {
        assertTrue(CampusRules.code(new FieldErrors(), code).isPresent());
    }

    @ParameterizedTest
    @ValueSource(strings = {"A", "-AB", "main", "A_B", "ABCDEFGHIJKLMNOPQRSTU", "AB ", "١٢"})
    void invalidCampusCodes(String code) {
        assertFalse(CampusRules.code(new FieldErrors(), code).isPresent());
    }

    @ParameterizedTest
    @ValueSource(strings = {" ", " ", "\t", "  "})
    void whitespaceOnlyIsBlank(String value) {
        assertTrue(TextRules.isWhitespaceOnly(value));
    }

    @org.junit.jupiter.api.Test
    void emptyIsNotWhitespaceOnlyAndLengthCountsCodePoints() {
        assertFalse(TextRules.isWhitespaceOnly(""));
        assertEquals(1, TextRules.length("🏫"));
        assertTrue(TextRules.hasLeadingOrTrailingWhitespace("School "));
        assertTrue(TextRules.hasControlCharacters("a\u0000"));
    }
}
