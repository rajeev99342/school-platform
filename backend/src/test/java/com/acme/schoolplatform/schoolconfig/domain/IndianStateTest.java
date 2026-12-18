package com.acme.schoolplatform.schoolconfig.domain;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Set;
import java.util.TreeSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.NullAndEmptySource;
import org.junit.jupiter.params.provider.ValueSource;

/** Current ISO 3166-2:IN codes (28 states, 8 union territories), aligned with the Flutter list. */
class IndianStateTest {

    @ParameterizedTest
    @ValueSource(strings = {"AN", "AP", "AR", "AS", "BR", "CH", "CG", "DH", "DL", "GA", "GJ", "HR", "HP", "JK",
            "JH", "KA", "KL", "LA", "LD", "MP", "MH", "MN", "ML", "MZ", "NL", "OD", "PY", "PB", "RJ", "SK", "TN",
            "TS", "TR", "UP", "UK", "WB"})
    void everyCurrentCodeIsAccepted(String code) {
        assertTrue(IndianState.isValid(code));
    }

    @ParameterizedTest
    @ValueSource(strings = {"CT", "OR", "TG", "UT", "DD", "DN"})
    void withdrawnCodesAreRejected(String code) {
        assertFalse(IndianState.isValid(code));
    }

    @ParameterizedTest
    @ValueSource(strings = {"ka", "Ka", "kA", "od", "ts", "dh"})
    void lowerAndMixedCaseAreRejected(String code) {
        assertFalse(IndianState.isValid(code));
    }

    @ParameterizedTest
    @NullAndEmptySource
    @ValueSource(strings = {"IN-KA", "KAR", "K", " KA", "KA ", "XX", "ZZ", "IN"})
    void otherValuesAreRejected(String code) {
        assertFalse(IndianState.isValid(code));
    }

    @Test
    void thereAre28StatesAnd8UnionTerritories() {
        assertEquals(36, IndianState.CODES.size());
    }

    /** Drift guard: the Flutter dropdown and the server must offer exactly the same codes. */
    @Test
    void matchesTheFlutterReferenceList() throws IOException {
        Path dart = Path.of("..", "frontend", "lib", "features", "school_profile", "domain", "reference_data.dart");
        String source = Files.readString(dart);
        int start = source.indexOf("indianStates");
        int end = source.indexOf("};", start);
        assertTrue(start >= 0 && end > start, "indianStates map not found in " + dart);
        Matcher m = Pattern.compile("'([A-Z]{2})'\\s*:").matcher(source.substring(start, end));
        Set<String> flutter = new TreeSet<>();
        while (m.find()) {
            flutter.add(m.group(1));
        }
        assertEquals(new TreeSet<>(IndianState.CODES), flutter);
    }
}
