package com.acme.schoolplatform.schoolconfig.application;

import com.acme.schoolplatform.auditprivacy.application.AuditFields;
import com.acme.schoolplatform.auditprivacy.application.AuditRecorder;
import com.acme.schoolplatform.schoolconfig.domain.SchoolConfigAuditActions;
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
import java.util.List;
import java.util.Map;
import java.util.Optional;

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
    static final AuditFields AUDIT_FIELDS = SchoolProfilePatcher.AUDIT_FIELDS;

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

    /** The shared ADR-027 profile rules ({@link SchoolProfilePatcher}). */
    private SchoolProfile apply(SchoolProfile c, Command p, FieldErrors errors) {
        return SchoolProfilePatcher.apply(c, new SchoolProfilePatcher.Patch(p.name(), p.shortName(), p.board(),
                p.managementType(), p.affiliationNumber(), p.udiseCode(), p.establishedYear(),
                p.mediumOfInstruction(), p.contactPhone(), p.contactEmail(), p.website(), p.timezone()), errors,
                clock);
    }

    static Map<String, Object> snapshot(SchoolProfile p) {
        return SchoolProfilePatcher.snapshot(p);
    }
}
