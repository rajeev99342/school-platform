package com.acme.schoolplatform.schoolconfig.application;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.acme.schoolplatform.schoolconfig.domain.AcademicYear;
import com.acme.schoolplatform.schoolconfig.domain.AcademicYearStatus;
import com.acme.schoolplatform.shared.validation.FieldErrors;
import com.acme.schoolplatform.shared.validation.PatchField;
import java.time.LocalDate;
import java.util.Map;
import java.util.Optional;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** ADR-030 field rules, without HTTP. */
class AcademicStructureRulesTest {

    @ParameterizedTest
    @ValueSource(strings = {"1", "12", "A", "NURSERY", "KG-1", "0", "ABCDEFGHIJKLMNOPQRST"})
    void validCodes(String code) {
        assertTrue(AcademicStructureRules.code(new FieldErrors(), code).isPresent());
    }

    @ParameterizedTest
    @ValueSource(strings = {"", "-1", "kg-1", "Kg", "A_B", "A B", "ABCDEFGHIJKLMNOPQRSTU", "1 ", "١"})
    void invalidCodes(String code) {
        FieldErrors errors = new FieldErrors();
        assertFalse(AcademicStructureRules.code(errors, code).isPresent());
        assertTrue(errors.has("code"));
    }

    @ParameterizedTest
    @ValueSource(strings = {"2026-04-01", "2028-02-29", "1900-01-01", "2200-12-31"})
    void validDates(String value) {
        assertTrue(AcademicStructureRules.date(new FieldErrors(), "startsOn", value).isPresent());
    }

    @ParameterizedTest
    @ValueSource(strings = {"", "2026-4-1", "2026-02-30", "2027-02-29", "2026-13-01", "01-04-2026", "2026-04-01 ",
            "2026-04-01T00:00:00Z", "1899-12-31", "2201-01-01", "20260401", "٢٠٢٦-٠٤-٠١"})
    void invalidDates(String value) {
        FieldErrors errors = new FieldErrors();
        assertFalse(AcademicStructureRules.date(errors, "startsOn", value).isPresent());
        assertTrue(errors.has("startsOn"));
    }

    @ParameterizedTest
    @ValueSource(longs = {0, -1, 9007199254740992L})
    void invalidIds(long id) {
        assertFalse(AcademicStructureRules.id(new FieldErrors(), "campusId", id).isPresent());
    }

    @ParameterizedTest
    @ValueSource(longs = {1, 9007199254740991L})
    void validIds(long id) {
        assertTrue(AcademicStructureRules.id(new FieldErrors(), "campusId", id).isPresent());
    }

    @ParameterizedTest
    @ValueSource(strings = {"", " A", "A ", "A\u0000", "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"})
    void invalidSectionNames(String name) {
        assertFalse(AcademicStructureRules.sectionName(new FieldErrors(), name).isPresent());
    }

    @ParameterizedTest
    @ValueSource(strings = {"A", "Rose", "Section 2", "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"})
    void validSectionNames(String name) {
        assertTrue(AcademicStructureRules.sectionName(new FieldErrors(), name).isPresent());
    }

    @ParameterizedTest
    @ValueSource(strings = {" ", "x\n"})
    void descriptionsMustNotBeBlankOrHaveControlCharacters(String value) {
        assertFalse(AcademicStructureRules.description(new FieldErrors(), value).isPresent());
    }

    @org.junit.jupiter.api.Test
    void aPatchFieldThatCannotBeClearedRefusesAnEmptyValue() {
        FieldErrors errors = new FieldErrors();
        PatchField<String> result = AcademicStructureRules.patch(errors, "name", PatchField.clear(),
                v -> Optional.of(v));
        assertTrue(result.isAbsent());
        assertTrue(errors.has("name"));

        FieldErrors ok = new FieldErrors();
        assertEquals("X", AcademicStructureRules.patch(ok, "name", PatchField.set("X"), Optional::of).value());
        assertTrue(ok.isEmpty());
        assertTrue(AcademicStructureRules.patch(ok, "name", PatchField.<String>absent(), Optional::of).isAbsent());
    }

    @org.junit.jupiter.api.Test
    void yearSnapshotUsesIsoDatesAndOnlyAllowlistedKeys() {
        AcademicYear year = new AcademicYear(1L, 2L, "2026-27", LocalDate.of(2026, 4, 1), LocalDate.of(2027, 3, 31),
                true, AcademicYearStatus.ACTIVE, 3);
        Map<String, Object> snapshot = AcademicStructureRules.snapshot(year);
        assertEquals("2026-04-01", snapshot.get("startsOn"));
        assertEquals("2027-03-31", snapshot.get("endsOn"));
        assertEquals(AcademicStructureRules.YEAR_AUDIT.recorded(), snapshot.keySet());
    }
}
