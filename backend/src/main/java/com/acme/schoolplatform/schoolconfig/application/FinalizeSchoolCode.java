package com.acme.schoolplatform.schoolconfig.application;

import com.acme.schoolplatform.auditprivacy.application.AuditRecorder;
import com.acme.schoolplatform.schoolconfig.domain.SchoolConfigAuditActions;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfile;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfileRepository;
import com.acme.schoolplatform.shared.api.DuplicateCodeException;
import com.acme.schoolplatform.shared.api.FieldError;
import com.acme.schoolplatform.shared.api.StateConflictException;
import com.acme.schoolplatform.shared.api.VersionConflictException;
import com.acme.schoolplatform.shared.auth.CurrentSchool;
import com.acme.schoolplatform.shared.auth.Permission;
import com.acme.schoolplatform.shared.auth.SchoolAccess;
import com.acme.schoolplatform.shared.validation.FieldErrors;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.transaction.Transactional;
import java.time.Clock;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

/**
 * finalizeSchoolCode (ADR-029): the Principal sets the school's permanent code, once. Order:
 * permission SCHOOL_CODE_FINALIZE (PRINCIPAL only), then the input and code rules (400), then
 * "already finalized" (409 SCHOOL_CODE_STATE_CONFLICT, even for the same code), then the version
 * (409 VERSION_CONFLICT), then uniqueness against every other school (409 DUPLICATE_CODE; the
 * school's own legacy code is allowed). The code, {@code codeFinalizedAt} and the version are
 * written in one UPDATE, with one SCHOOL_CODE_FINALIZED audit row in the same transaction. A
 * concurrent finalization of the same code by another school fails on uq_schools_code (409
 * DUPLICATE_CODE); a concurrent change of this school is a VERSION_CONFLICT, or a
 * SCHOOL_CODE_STATE_CONFLICT when it was a finalization.
 */
@ApplicationScoped
public class FinalizeSchoolCode {

    /** Input from the REST layer: the values read plus the type errors found while reading the body. */
    public record Command(Optional<String> code, Optional<Long> version, List<FieldError> inputErrors) {
    }

    private final CurrentSchool currentSchool;
    private final SchoolProfileRepository profiles;
    private final AuditRecorder audit;
    private final Clock clock;

    public FinalizeSchoolCode(CurrentSchool currentSchool, SchoolProfileRepository profiles, AuditRecorder audit,
            Clock clock) {
        this.currentSchool = currentSchool;
        this.profiles = profiles;
        this.audit = audit;
        this.clock = clock;
    }

    @Transactional
    public SchoolProfile execute(Command command) {
        currentSchool.require(Permission.SCHOOL_CODE_FINALIZE);
        SchoolAccess access = currentSchool.get();
        Long schoolId = access.schoolId();
        SchoolProfile current = profiles.find(schoolId)
                .orElseThrow(() -> new IllegalStateException("The resolved school has no row"));

        FieldErrors errors = new FieldErrors(command.inputErrors());
        String code = command.code().flatMap(v -> SchoolCodeRules.validate(errors, v)).orElse(null);
        errors.throwIfAny();
        long version = command.version().orElseThrow();

        if (current.codeFinalizedAt() != null) {
            throw alreadyFinalized();
        }
        if (version != current.version()) {
            throw new VersionConflictException();
        }
        if (profiles.existsByCodeOtherThan(code, schoolId)) {
            throw new DuplicateCodeException(SchoolCodeRules.FIELD);
        }

        // DATETIME(6): microseconds, so the response equals what a later read returns.
        Instant finalizedAt = clock.instant().truncatedTo(ChronoUnit.MICROS);
        SchoolProfile saved = profiles.finalizeCode(schoolId, version, code, finalizedAt).orElseThrow(
                () -> profiles.isCodeFinalizedForUpdate(schoolId) ? alreadyFinalized() : new VersionConflictException());

        Map<String, Object> after = new LinkedHashMap<>();
        after.put("code", saved.code());
        after.put("codeFinalizedAt", saved.codeFinalizedAt().toString());
        audit.record(SchoolConfigAuditActions.SCHOOL_CODE_FINALIZED,
                new AuditRecorder.Subject(schoolId, access.userId(), SchoolConfigAuditActions.ENTITY_SCHOOL, schoolId),
                SchoolCodeRules.AUDIT_FIELDS, Map.of("code", current.code()), Map.of("code", saved.code()), after);
        return saved;
    }

    private static StateConflictException alreadyFinalized() {
        return new StateConflictException(SchoolCodeRules.SCHOOL_CODE_STATE_CONFLICT,
                "The school code has already been set. It cannot be changed.");
    }
}
