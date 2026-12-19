package com.acme.schoolplatform.schoolconfig.application;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.acme.schoolplatform.shared.api.FieldError;
import com.acme.schoolplatform.shared.validation.FieldErrors;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** ADR-029 permanent school code rules. */
class SchoolCodeRulesTest {

    @ParameterizedTest
    @ValueSource(strings = {"ABCD", "A1B2", "1ABC", "ABC1", "GVS-BLR", "GVS-BLR-01", "DPS-RKP-2024",
            "ABCDEFGHIJKLMNOPQRST", "A-B-C", "TMP1", "TMPX-ABCD", "XTMP-ABCD", "ADMINS", "TEST-1", "API1", "ROOTS"})
    void validCodesAreAcceptedUnchanged(String code) {
        FieldErrors errors = new FieldErrors();
        assertEquals(Optional.of(code), SchoolCodeRules.validate(errors, code));
        assertTrue(errors.isEmpty());
    }

    @ParameterizedTest
    @ValueSource(strings = {"", "A", "ABC", "ABCDEFGHIJKLMNOPQRSTU", "abcd", "Abcd", "ABCd", "-ABC", "ABC-",
            "AB--CD", "A---B", "AB_CD", "AB CD", " ABCD", "ABCD ", "ABCD\n", "AB.CD", "AB/CD", "ÅBCD",
            "ＡBCD", "١٢٣A", "1234", "2024-25", "1-2-3-4", "TMP-ABCD", "TMP-ABCD2345", "TMP-1A",
            "ADMIN", "PLATFORM", "SYSTEM", "SUPPORT", "ROOT", "TEST", "DEMO", "NULL", "NONE"})
    void invalidCodesAreOneFieldErrorThatNeverEchoesTheValue(String code) {
        FieldErrors errors = new FieldErrors();
        assertEquals(Optional.empty(), SchoolCodeRules.validate(errors, code));
        List<FieldError> list = errors.asList();
        assertEquals(1, list.size());
        assertEquals("code", list.get(0).field());
        if (code.length() > 2) {
            assertFalse(list.get(0).message().contains(code), list.get(0).message());
        }
    }

    @Test
    void reservedWordsAreExactlyTheAdrList() {
        assertEquals(java.util.Set.of("ADMIN", "PLATFORM", "SYSTEM", "SUPPORT", "ROOT", "API", "TEST", "DEMO",
                "NULL", "NONE"), SchoolCodeRules.RESERVED);
        // "API" is three characters: already refused by the length rule.
        assertEquals(Optional.empty(), SchoolCodeRules.validate(new FieldErrors(), "API"));
    }

    @Test
    void theTemporaryPrefixIsTheOneTemporaryCodesUse() {
        String temporary = new TemporarySchoolCodes().next();
        FieldErrors errors = new FieldErrors();
        assertEquals(Optional.empty(), SchoolCodeRules.validate(errors, temporary));
        assertTrue(errors.asList().get(0).message().contains("TMP-"));
    }

    @Test
    void eachRuleHasItsOwnMessage() {
        assertEquals("must not contain '--'", message("AB--CD"));
        assertEquals("must contain at least one letter", message("12-34"));
        assertEquals("is a reserved word", message("ADMIN"));
        assertTrue(message("abcd").startsWith("must be 4 to 20 characters"));
    }

    private static String message(String code) {
        FieldErrors errors = new FieldErrors();
        SchoolCodeRules.validate(errors, code);
        return errors.asList().get(0).message();
    }
}
