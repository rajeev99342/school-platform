package com.acme.schoolplatform.schoolconfig.application;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.HashSet;
import java.util.Set;
import org.junit.jupiter.api.Test;

/** ADR-028 temporary school code format. */
class TemporarySchoolCodesTest {

    @Test
    void codesHaveThePrefixAndEightUnambiguousCharacters() {
        TemporarySchoolCodes codes = new TemporarySchoolCodes();
        Set<Character> seen = new HashSet<>();
        for (int i = 0; i < 2000; i++) {
            String code = codes.next();
            assertTrue(TemporarySchoolCodes.FORMAT.matcher(code).matches(), code);
            assertEquals(12, code.length());
            for (char ch : code.substring(4).toCharArray()) {
                seen.add(ch);
            }
        }
        for (char ambiguous : new char[] {'0', '1', 'I', 'O', 'a', '-'}) {
            assertTrue(!seen.contains(ambiguous), "used " + ambiguous);
        }
        // 16000 draws from 32 characters: every character appears.
        assertEquals(32, seen.size());
    }

    @Test
    void alphabetIsTheAdrAlphabet() {
        assertEquals("23456789ABCDEFGHJKLMNPQRSTUVWXYZ", TemporarySchoolCodes.ALPHABET);
        assertEquals(32, TemporarySchoolCodes.ALPHABET.chars().distinct().count());
    }

    @Test
    void codesAreNotRepeatedInPractice() {
        TemporarySchoolCodes codes = new TemporarySchoolCodes();
        Set<String> drawn = new HashSet<>();
        for (int i = 0; i < 1000; i++) {
            assertTrue(drawn.add(codes.next()));
        }
    }

    @Test
    void formatRefusesOtherShapes() {
        for (String bad : new String[] {"TMP-ABCDEFG", "TMP-ABCDEFGHJ", "tmp-ABCDEFGH", "TMP-ABCDEFG0", "TMP-ABCDEFGI",
                "XYZ-ABCDEFGH", "TMP-abcdefgh"}) {
            assertTrue(!TemporarySchoolCodes.FORMAT.matcher(bad).matches(), bad);
        }
    }
}
