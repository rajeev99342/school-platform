package com.acme.schoolplatform.schoolconfig.application;

import static com.acme.schoolplatform.schoolconfig.application.SchoolConfigRules.MIN_ESTABLISHED_YEAR;

import com.acme.schoolplatform.auditprivacy.application.AuditFields;
import com.acme.schoolplatform.auditprivacy.application.AuditRecorder;
import com.acme.schoolplatform.schoolconfig.domain.SchoolBoard;
import com.acme.schoolplatform.schoolconfig.domain.SchoolConfigAuditActions;
import com.acme.schoolplatform.schoolconfig.domain.SchoolManagementType;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfile;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfileRepository;
import com.acme.schoolplatform.shared.api.FieldError;
import com.acme.schoolplatform.shared.api.VersionConflictException;
import com.acme.schoolplatform.shared.auth.CurrentSchool;
import com.acme.schoolplatform.shared.auth.Permission;
import com.acme.schoolplatform.shared.auth.SchoolAccess;
import com.acme.schoolplatform.shared.validation.FieldErrors;
import com.acme.schoolplatform.shared.validation.PatchField;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.transaction.Transactional;
import java.time.Clock;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.function.Function;

/**
 * updateSchoolProfile (ADR-027): a merge patch of the editable profile fields; requires
 * SCHOOL_PROFILE_MANAGE. Permission first, then every field rule (one 400 naming every invalid
 * field), then the optimistic-lock version. A patch that changes nothing returns the profile
 * unchanged, without a version increment or an audit row. A real change increments the version by
 * one and writes one SCHOOL_PROFILE_UPDATED audit row in the same transaction.
 */
@ApplicationScoped
public class UpdateSchoolProfile {

    /** Audited with values; contact details only by name (ADR-015, ADR-027). */
    static final AuditFields AUDIT_FIELDS = new AuditFields(
            Set.of("name", "shortName", "board", "managementType", "affiliationNumber", "udiseCode",
                    "establishedYear", "mediumOfInstruction", "website", "timezone"),
            Set.of("contactPhone", "contactEmail"));

    /** Input from the REST layer: tri-state fields plus the type errors found while reading the body. */
    public record Command(Optional<Long> version, PatchField<String> name, PatchField<String> shortName,
            PatchField<String> board, PatchField<String> managementType, PatchField<String> affiliationNumber,
            PatchField<String> udiseCode, PatchField<Long> establishedYear, PatchField<String> mediumOfInstruction,
            PatchField<String> contactPhone, PatchField<String> contactEmail, PatchField<String> website,
            PatchField<String> timezone, List<FieldError> inputErrors) {

        @Override
        public String toString() {
            return "UpdateSchoolProfile.Command[...]";
        }
    }

    private final CurrentSchool currentSchool;
    private final SchoolProfileRepository profiles;
    private final AuditRecorder audit;
    private final Clock clock;

    public UpdateSchoolProfile(CurrentSchool currentSchool, SchoolProfileRepository profiles, AuditRecorder audit,
            Clock clock) {
        this.currentSchool = currentSchool;
        this.profiles = profiles;
        this.audit = audit;
        this.clock = clock;
    }

    @Transactional
    public SchoolProfile execute(Command command) {
        currentSchool.require(Permission.SCHOOL_PROFILE_MANAGE);
        SchoolAccess access = currentSchool.get();
        SchoolProfile current = profiles.find(access.schoolId())
                .orElseThrow(() -> new IllegalStateException("The resolved school has no row"));

        FieldErrors errors = new FieldErrors(command.inputErrors());
        SchoolProfile next = apply(current, command, errors);
        errors.throwIfAny();
        long version = command.version().orElseThrow();
        if (version != current.version()) {
            throw new VersionConflictException();
        }
        if (next.equals(current)) {
            return current;
        }
        SchoolProfile saved = profiles.update(next);
        audit.record(SchoolConfigAuditActions.SCHOOL_PROFILE_UPDATED,
                new AuditRecorder.Subject(access.schoolId(), access.userId(), SchoolConfigAuditActions.ENTITY_SCHOOL,
                        access.schoolId()),
                AUDIT_FIELDS, snapshot(current), snapshot(saved), null);
        return saved;
    }

    private SchoolProfile apply(SchoolProfile c, Command p, FieldErrors errors) {
        String name = required(errors, "name", p.name(), c.name(),
                v -> SchoolConfigRules.name(errors, "name", v, 2, 200));
        String shortName = optional(p.shortName(), c.shortName(),
                v -> SchoolConfigRules.freeText(errors, "shortName", v, 40));
        SchoolBoard board = required(errors, "board", p.board(), c.board(),
                v -> SchoolConfigRules.enumValue(errors, "board", v, SchoolBoard.class));
        SchoolManagementType managementType = required(errors, "managementType", p.managementType(),
                c.managementType(),
                v -> SchoolConfigRules.enumValue(errors, "managementType", v, SchoolManagementType.class));
        String affiliationNumber = optional(p.affiliationNumber(), c.affiliationNumber(),
                v -> SchoolConfigRules.asciiText(errors, "affiliationNumber", v, 30));
        String udiseCode = optional(p.udiseCode(), c.udiseCode(),
                v -> SchoolConfigRules.matches(errors, "udiseCode", v, SchoolConfigRules.UDISE,
                        "must be exactly 11 digits"));
        String medium = optional(p.mediumOfInstruction(), c.mediumOfInstruction(),
                v -> SchoolConfigRules.freeText(errors, "mediumOfInstruction", v, 40));
        String phone = optional(p.contactPhone(), c.contactPhone(),
                v -> SchoolConfigRules.matches(errors, "contactPhone", v, SchoolConfigRules.E164,
                        "must be an E.164 phone number, for example +919876543210"));
        String email = optional(p.contactEmail(), c.contactEmail(),
                v -> SchoolConfigRules.email(errors, "contactEmail", v));
        String website = optional(p.website(), c.website(),
                v -> SchoolConfigRules.url(errors, "website", v, false, 255));
        String timezone = required(errors, "timezone", p.timezone(), c.timezone(),
                v -> SchoolConfigRules.timezone(errors, "timezone", v));
        Short establishedYear = required(errors, "establishedYear", p.establishedYear(), c.establishedYear(),
                v -> establishedYear(errors, v, errors.has("timezone") ? c.timezone() : timezone));
        return new SchoolProfile(c.id(), c.code(), name, shortName, board, managementType, affiliationNumber,
                udiseCode, establishedYear, medium, phone, email, website, timezone, c.defaultLanguage(),
                c.status(), c.version());
    }

    private Optional<Short> establishedYear(FieldErrors errors, long year, String timezone) {
        int currentYear = ZonedDateTime.now(clock.withZone(ZoneId.of(timezone))).getYear();
        if (year < MIN_ESTABLISHED_YEAR || year > currentYear) {
            errors.add("establishedYear", "must be between " + MIN_ESTABLISHED_YEAR + " and " + currentYear);
            return Optional.empty();
        }
        return Optional.of((short) year);
    }

    /** A field that cannot be cleared: "" is an error. */
    private static <I, T> T required(FieldErrors errors, String field, PatchField<I> patch, T current,
            Function<I, Optional<T>> validate) {
        if (patch.isAbsent()) {
            return current;
        }
        if (patch.isClear()) {
            errors.add(field, "cannot be cleared");
            return current;
        }
        return validate.apply(patch.value()).orElse(current);
    }

    /** An optional text field: "" clears it. */
    private static <T> T optional(PatchField<String> patch, T current, Function<String, Optional<T>> validate) {
        if (patch.isAbsent()) {
            return current;
        }
        if (patch.isClear()) {
            return null;
        }
        return validate.apply(patch.value()).orElse(current);
    }

    static Map<String, Object> snapshot(SchoolProfile p) {
        Map<String, Object> m = new HashMap<>();
        m.put("name", p.name());
        m.put("shortName", p.shortName());
        m.put("board", p.board() == null ? null : p.board().name());
        m.put("managementType", p.managementType() == null ? null : p.managementType().name());
        m.put("affiliationNumber", p.affiliationNumber());
        m.put("udiseCode", p.udiseCode());
        m.put("establishedYear", p.establishedYear());
        m.put("mediumOfInstruction", p.mediumOfInstruction());
        m.put("contactPhone", p.contactPhone());
        m.put("contactEmail", p.contactEmail());
        m.put("website", p.website());
        m.put("timezone", p.timezone());
        return m;
    }
}
