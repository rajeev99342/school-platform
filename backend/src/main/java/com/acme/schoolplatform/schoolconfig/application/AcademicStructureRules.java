package com.acme.schoolplatform.schoolconfig.application;

import com.acme.schoolplatform.auditprivacy.application.AuditFields;
import com.acme.schoolplatform.schoolconfig.domain.AcademicYear;
import com.acme.schoolplatform.schoolconfig.domain.GradeLevel;
import com.acme.schoolplatform.schoolconfig.domain.Section;
import com.acme.schoolplatform.schoolconfig.domain.Subject;
import com.acme.schoolplatform.shared.validation.FieldErrors;
import com.acme.schoolplatform.shared.validation.PatchField;
import java.time.DateTimeException;
import java.time.LocalDate;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.function.Function;
import java.util.regex.Pattern;

/** Field rules and audit allowlists of academic years, grade levels, sections and subjects (ADR-030). */
final class AcademicStructureRules {

    static final String ACADEMIC_YEAR_STATE_CONFLICT = "ACADEMIC_YEAR_STATE_CONFLICT";
    static final String ACADEMIC_YEAR_OVERLAP = "ACADEMIC_YEAR_OVERLAP";
    static final String SECTION_STATE_CONFLICT = "SECTION_STATE_CONFLICT";

    /** Upper case only; shared by grade level and subject codes (CHECK ck_*_code, V7). */
    static final Pattern CODE = Pattern.compile("^[A-Z0-9][A-Z0-9-]{0,19}$");
    private static final Pattern ISO_DATE = Pattern.compile("^[0-9]{4}-[0-9]{2}-[0-9]{2}$");
    static final int MIN_YEAR = 1900;
    static final int MAX_YEAR = 2200;
    static final long MAX_ID = 9007199254740991L;

    static final AuditFields YEAR_AUDIT = new AuditFields(
            Set.of("name", "startsOn", "endsOn", "isCurrent", "status"), Set.of());
    static final AuditFields GRADE_AUDIT = new AuditFields(
            Set.of("code", "name", "displayOrder", "status"), Set.of());
    static final AuditFields SECTION_AUDIT = new AuditFields(
            Set.of("academicYearId", "gradeLevelId", "campusId", "name", "capacity", "status"), Set.of());
    /** The description is free text and could hold personal data, so only the fact that it changed is audited. */
    static final AuditFields SUBJECT_AUDIT = new AuditFields(
            Set.of("code", "name", "status"), Set.of("description"));

    private AcademicStructureRules() {
    }

    static Optional<String> code(FieldErrors errors, String value) {
        return SchoolConfigRules.matches(errors, "code", value, CODE,
                "must be 1 to 20 characters: upper-case A-Z, 0-9 and '-', not starting with '-'");
    }

    static Optional<String> yearName(FieldErrors errors, String value) {
        return SchoolConfigRules.name(errors, "name", value, 1, 80);
    }

    static Optional<String> gradeName(FieldErrors errors, String value) {
        return SchoolConfigRules.name(errors, "name", value, 1, 80);
    }

    static Optional<String> sectionName(FieldErrors errors, String value) {
        return SchoolConfigRules.name(errors, "name", value, 1, 40);
    }

    static Optional<String> subjectName(FieldErrors errors, String value) {
        return SchoolConfigRules.name(errors, "name", value, 1, 120);
    }

    static Optional<String> description(FieldErrors errors, String value) {
        return SchoolConfigRules.freeText(errors, "description", value, 500);
    }

    /** A strict ISO date (yyyy-MM-dd) with a year between {@value #MIN_YEAR} and {@value #MAX_YEAR}. */
    static Optional<LocalDate> date(FieldErrors errors, String field, String value) {
        if (ISO_DATE.matcher(value).matches()) {
            try {
                LocalDate date = LocalDate.parse(value);
                if (date.getYear() >= MIN_YEAR && date.getYear() <= MAX_YEAR) {
                    return Optional.of(date);
                }
            } catch (DateTimeException e) {
                // falls through to the field error
            }
        }
        errors.add(field, "must be a date as yyyy-MM-dd between " + MIN_YEAR + " and " + MAX_YEAR);
        return Optional.empty();
    }

    /** A database id: a positive integer no larger than 2^53 - 1. */
    static Optional<Long> id(FieldErrors errors, String field, long value) {
        if (value < 1 || value > MAX_ID) {
            errors.add(field, "must be a positive integer no larger than " + MAX_ID);
            return Optional.empty();
        }
        return Optional.of(value);
    }

    static Optional<Long> range(FieldErrors errors, String field, long value, long min, long max) {
        if (value < min || value > max) {
            errors.add(field, "must be between " + min + " and " + max);
            return Optional.empty();
        }
        return Optional.of(value);
    }

    /** A merge-patch field that cannot be cleared: "" is a field error; a value goes through {@code parse}. */
    static <T> PatchField<T> patch(FieldErrors errors, String field, PatchField<String> in,
            Function<String, Optional<T>> parse) {
        if (in.isClear()) {
            errors.add(field, "cannot be cleared");
            return PatchField.absent();
        }
        if (in.isSet()) {
            return parse.apply(in.value()).map(PatchField::set).orElse(PatchField.absent());
        }
        return PatchField.absent();
    }

    static <T> PatchField<T> patchNumber(FieldErrors errors, String field, PatchField<Long> in,
            Function<Long, Optional<T>> parse) {
        if (in.isSet()) {
            return parse.apply(in.value()).map(PatchField::set).orElse(PatchField.absent());
        }
        return PatchField.absent();
    }

    static Map<String, Object> snapshot(AcademicYear y) {
        Map<String, Object> m = new HashMap<>();
        m.put("name", y.name());
        m.put("startsOn", y.startsOn().toString());
        m.put("endsOn", y.endsOn().toString());
        m.put("isCurrent", y.isCurrent());
        m.put("status", y.status().name());
        return m;
    }

    static Map<String, Object> snapshot(GradeLevel g) {
        Map<String, Object> m = new HashMap<>();
        m.put("code", g.code());
        m.put("name", g.name());
        m.put("displayOrder", g.displayOrder());
        m.put("status", g.status().name());
        return m;
    }

    static Map<String, Object> snapshot(Section s) {
        Map<String, Object> m = new HashMap<>();
        m.put("academicYearId", s.academicYearId());
        m.put("gradeLevelId", s.gradeLevelId());
        m.put("campusId", s.campusId());
        m.put("name", s.name());
        m.put("capacity", s.capacity());
        m.put("status", s.status().name());
        return m;
    }

    static Map<String, Object> snapshot(Subject s) {
        Map<String, Object> m = new HashMap<>();
        m.put("code", s.code());
        m.put("name", s.name());
        m.put("description", s.description());
        m.put("status", s.status().name());
        return m;
    }
}
