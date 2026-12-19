package com.acme.schoolplatform.schoolconfig.application;

import com.acme.schoolplatform.auditprivacy.application.AuditRecorder;
import com.acme.schoolplatform.schoolconfig.domain.CampusRepository;
import com.acme.schoolplatform.schoolconfig.domain.SchoolConfigAuditActions;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfile;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfileRepository;
import com.acme.schoolplatform.shared.api.FieldError;
import com.acme.schoolplatform.shared.api.StateConflictException;
import com.acme.schoolplatform.shared.api.VersionConflictException;
import com.acme.schoolplatform.shared.auth.CurrentPlatformAdmin;
import com.acme.schoolplatform.shared.auth.PlatformAccess;
import com.acme.schoolplatform.shared.auth.PlatformPermission;
import com.acme.schoolplatform.shared.validation.FieldErrors;
import com.acme.schoolplatform.shared.validation.PatchField;
import com.acme.schoolplatform.shared.validation.TextRules;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.transaction.Transactional;
import java.time.Clock;
import java.util.List;
import java.util.Map;
import java.util.Optional;

/**
 * updatePlatformSchool (ADR-028): a merge patch of the profile (the ADR-027 rules, through
 * {@link SchoolProfilePatcher}) and of the status. Order: SCHOOL_UPDATE, plus SCHOOL_STATUS_CHANGE
 * when the body contains {@code status}; 404 for an unknown or malformed id; every field rule (one
 * 400); the version (shared with updateSchoolProfile); the status rules. {@code status} moves only
 * between ACTIVE and SUSPENDED: CLOSED as the target, or any status sent for a CLOSED school, is 409
 * SCHOOL_STATE_CONFLICT. A patch that changes nothing returns the school unchanged without a version
 * increment or audit row. A change increments the version once and writes SCHOOL_PROFILE_UPDATED
 * when a profile field changed and SCHOOL_STATUS_CHANGED (with {@code statusReason} as the audit
 * reason) when the status changed. {@code statusReason} is validated but otherwise ignored when the
 * status does not change. Suspension takes effect on each member's next request (ADR-019).
 */
@ApplicationScoped
public class UpdatePlatformSchool {

    /**
     * Input from the REST layer. {@code schoolId} is null when the path id is malformed;
     * {@code statusSent} is true when the body has a {@code status} property with any value.
     */
    public record Command(Long schoolId, Optional<Long> version, PatchField<String> name,
            PatchField<String> shortName, PatchField<String> board, PatchField<String> managementType,
            PatchField<String> affiliationNumber, PatchField<String> udiseCode, PatchField<Long> establishedYear,
            PatchField<String> mediumOfInstruction, PatchField<String> contactPhone, PatchField<String> contactEmail,
            PatchField<String> website, PatchField<String> timezone, boolean statusSent, PatchField<String> status,
            PatchField<String> statusReason, List<FieldError> inputErrors) {

        @Override
        public String toString() {
            return "UpdatePlatformSchool.Command[schoolId=" + schoolId + "]";
        }
    }

    private final CurrentPlatformAdmin platformAdmin;
    private final SchoolProfileRepository profiles;
    private final CampusRepository campuses;
    private final AuditRecorder audit;
    private final Clock clock;

    public UpdatePlatformSchool(CurrentPlatformAdmin platformAdmin, SchoolProfileRepository profiles,
            CampusRepository campuses, AuditRecorder audit, Clock clock) {
        this.platformAdmin = platformAdmin;
        this.profiles = profiles;
        this.campuses = campuses;
        this.audit = audit;
        this.clock = clock;
    }

    @Transactional
    public PlatformSchool execute(Command c) {
        PlatformAccess access = platformAdmin.require(PlatformPermission.SCHOOL_UPDATE);
        if (c.statusSent()) {
            platformAdmin.require(PlatformPermission.SCHOOL_STATUS_CHANGE);
        }
        PlatformSchool loaded = PlatformSchoolRules.load(profiles, campuses, c.schoolId());
        SchoolProfile current = loaded.profile();

        FieldErrors errors = new FieldErrors(c.inputErrors());
        SchoolProfile patched = SchoolProfilePatcher.apply(current, new SchoolProfilePatcher.Patch(c.name(),
                c.shortName(), c.board(), c.managementType(), c.affiliationNumber(), c.udiseCode(),
                c.establishedYear(), c.mediumOfInstruction(), c.contactPhone(), c.contactEmail(), c.website(),
                c.timezone()), errors, clock);
        String status = status(errors, c.status()).orElse(current.status());
        String reason = reason(errors, c.statusReason());
        errors.throwIfAny();

        if (c.version().orElseThrow() != current.version()) {
            throw new VersionConflictException();
        }
        if (c.status().isSet()) {
            if (PlatformSchoolRules.CLOSED.equals(status)) {
                throw conflict("A school cannot be closed here.");
            }
            if (PlatformSchoolRules.CLOSED.equals(current.status())) {
                throw conflict("The status of a closed school cannot be changed.");
            }
        }

        SchoolProfile next = withStatus(patched, status);
        if (next.equals(current)) {
            return loaded;
        }
        SchoolProfile saved = profiles.update(next);
        AuditRecorder.Subject subject = new AuditRecorder.Subject(current.id(), access.userId(),
                SchoolConfigAuditActions.ENTITY_SCHOOL, current.id());
        Map<String, Object> before = SchoolProfilePatcher.snapshot(current);
        Map<String, Object> after = SchoolProfilePatcher.snapshot(saved);
        if (!before.equals(after)) {
            audit.record(SchoolConfigAuditActions.SCHOOL_PROFILE_UPDATED, subject, SchoolProfilePatcher.AUDIT_FIELDS,
                    before, after, null);
        }
        if (!saved.status().equals(current.status())) {
            audit.record(SchoolConfigAuditActions.SCHOOL_STATUS_CHANGED, subject,
                    PlatformSchoolRules.STATUS_AUDIT_FIELDS, Map.of("status", current.status()),
                    Map.of("status", saved.status()), null, reason);
        }
        return new PlatformSchool(saved, loaded.defaultCampus(), loaded.createdAt());
    }

    private static Optional<String> status(FieldErrors errors, PatchField<String> status) {
        if (status.isClear()) {
            errors.add("status", "cannot be cleared");
            return Optional.empty();
        }
        if (status.isAbsent()) {
            return Optional.empty();
        }
        if (!PlatformSchoolRules.STATUSES.contains(status.value())) {
            errors.add("status", "must be one of [ACTIVE, SUSPENDED, CLOSED]");
            return Optional.empty();
        }
        return Optional.of(status.value());
    }

    private static String reason(FieldErrors errors, PatchField<String> reason) {
        if (reason.isClear()) {
            errors.add("statusReason", "must not be empty; omit the field to give no reason");
            return null;
        }
        if (reason.isAbsent() || !TextRules.freeText(errors, "statusReason", reason.value(), 500)) {
            return null;
        }
        return reason.value();
    }

    private static SchoolProfile withStatus(SchoolProfile p, String status) {
        return new SchoolProfile(p.id(), p.code(), p.codeFinalizedAt(), p.name(), p.shortName(), p.board(),
                p.managementType(), p.affiliationNumber(), p.udiseCode(), p.establishedYear(),
                p.mediumOfInstruction(), p.contactPhone(), p.contactEmail(), p.website(), p.timezone(),
                p.defaultLanguage(), status, p.version());
    }

    private static StateConflictException conflict(String detail) {
        return new StateConflictException(PlatformSchoolRules.SCHOOL_STATE_CONFLICT, detail);
    }
}
