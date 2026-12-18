package com.acme.schoolplatform.schoolconfig.application;

import com.acme.schoolplatform.auditprivacy.application.AuditRecorder;
import com.acme.schoolplatform.schoolconfig.domain.Campus;
import com.acme.schoolplatform.schoolconfig.domain.CampusRepository;
import com.acme.schoolplatform.schoolconfig.domain.CampusStatus;
import com.acme.schoolplatform.schoolconfig.domain.PostalAddress;
import com.acme.schoolplatform.schoolconfig.domain.SchoolConfigAuditActions;
import com.acme.schoolplatform.shared.api.FieldError;
import com.acme.schoolplatform.shared.api.ResourceNotFoundException;
import com.acme.schoolplatform.shared.api.StateConflictException;
import com.acme.schoolplatform.shared.api.VersionConflictException;
import com.acme.schoolplatform.shared.auth.CurrentSchool;
import com.acme.schoolplatform.shared.auth.Permission;
import com.acme.schoolplatform.shared.auth.SchoolAccess;
import com.acme.schoolplatform.shared.validation.FieldErrors;
import com.acme.schoolplatform.shared.validation.PatchField;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.transaction.Transactional;
import java.util.List;
import java.util.Map;
import java.util.Optional;

/**
 * updateCampus (ADR-027): a merge patch of name, address, isDefault and status; requires
 * SCHOOL_PROFILE_MANAGE. Order: permission, field rules, school row lock, 404 for an id outside the
 * school (same body as a missing id), version, state rules (409 CAMPUS_STATE_CONFLICT). Making this
 * campus the default clears the previous default first (flushed, so the functional unique key never
 * sees two defaults) and increments its version. A patch that changes nothing returns the campus
 * unchanged without an audit row. A change writes exactly one audit row: CAMPUS_STATUS_CHANGED when
 * the status changed, else CAMPUS_DEFAULT_CHANGED when the default moved here, else CAMPUS_UPDATED.
 */
@ApplicationScoped
public class UpdateCampus {

    /** {@code campusId} is null when the path id is malformed (404 after the permission check). */
    public record Command(Long campusId, Optional<Long> version, PatchField<String> name,
            Map<String, PatchField<String>> address, PatchField<Boolean> isDefault, PatchField<String> status,
            List<FieldError> inputErrors) {
    }

    private final CurrentSchool currentSchool;
    private final CampusRepository campuses;
    private final AuditRecorder audit;

    public UpdateCampus(CurrentSchool currentSchool, CampusRepository campuses, AuditRecorder audit) {
        this.currentSchool = currentSchool;
        this.campuses = campuses;
        this.audit = audit;
    }

    @Transactional
    public Campus execute(Command command) {
        currentSchool.require(Permission.SCHOOL_PROFILE_MANAGE);
        SchoolAccess access = currentSchool.get();
        Long schoolId = access.schoolId();

        FieldErrors errors = new FieldErrors(command.inputErrors());
        PatchField<String> name = validName(errors, command.name());
        PatchField<CampusStatus> status = validStatus(errors, command.status());
        Map<String, PatchField<String>> address = new java.util.HashMap<>();
        for (Map.Entry<String, PatchField<String>> e : command.address().entrySet()) {
            PatchField<String> p = e.getValue();
            if (p.isSet() && CampusRules.addressField(errors, e.getKey(), p.value()).isEmpty()) {
                continue;
            }
            address.put(e.getKey(), p);
        }
        errors.throwIfAny();

        if (command.campusId() == null) {
            throw new ResourceNotFoundException();
        }
        campuses.lockSchool(schoolId);
        Campus current = campuses.find(schoolId, command.campusId()).orElseThrow(ResourceNotFoundException::new);
        if (command.version().orElseThrow() != current.version()) {
            throw new VersionConflictException();
        }

        CampusStatus nextStatus = status.applyTo(current.status());
        boolean wantsDefault = command.isDefault().isSet() && command.isDefault().value();
        boolean unsetsDefault = command.isDefault().isSet() && !command.isDefault().value();
        if (current.isDefault() && unsetsDefault) {
            throw conflict("The default campus stays the default until another campus is made the default.");
        }
        boolean nextDefault = current.isDefault() || wantsDefault;
        if (nextDefault && nextStatus == CampusStatus.INACTIVE) {
            throw conflict(current.isDefault()
                    ? "The default campus cannot be deactivated. Make another campus the default first."
                    : "An inactive campus cannot be the default.");
        }
        if (current.isActive() && nextStatus == CampusStatus.INACTIVE && campuses.countActive(schoolId) <= 1) {
            throw conflict("The last active campus cannot be deactivated.");
        }

        PostalAddress a = current.address();
        PostalAddress nextAddress = new PostalAddress(
                apply(address, "line1", a.line1()), apply(address, "line2", a.line2()),
                apply(address, "city", a.city()), apply(address, "district", a.district()),
                apply(address, "state", a.state()), apply(address, "pinCode", a.pinCode()),
                apply(address, "mapUrl", a.mapUrl()));
        Campus next = new Campus(current.id(), schoolId, current.code(), name.applyTo(current.name()), nextAddress,
                nextDefault, nextStatus, current.version());
        if (next.equals(current)) {
            return current;
        }

        Long previousDefaultId = null;
        if (nextDefault && !current.isDefault()) {
            Optional<Campus> previous = campuses.findDefault(schoolId);
            if (previous.isPresent()) {
                campuses.update(CreateCampus.withDefault(previous.get(), false));
                previousDefaultId = previous.get().id();
            }
        }
        Campus saved = campuses.update(next);

        String action = saved.status() != current.status() ? SchoolConfigAuditActions.CAMPUS_STATUS_CHANGED
                : saved.isDefault() != current.isDefault() ? SchoolConfigAuditActions.CAMPUS_DEFAULT_CHANGED
                : SchoolConfigAuditActions.CAMPUS_UPDATED;
        audit.record(action,
                new AuditRecorder.Subject(schoolId, access.userId(), SchoolConfigAuditActions.ENTITY_CAMPUS,
                        saved.id()),
                CampusRules.AUDIT_FIELDS, CampusRules.snapshot(current), CampusRules.snapshot(saved),
                previousDefaultId == null ? null : Map.of("previousDefaultCampusId", previousDefaultId));
        return saved;
    }

    private static PatchField<String> validName(FieldErrors errors, PatchField<String> name) {
        if (name.isClear()) {
            errors.add("name", "cannot be cleared");
            return PatchField.absent();
        }
        if (name.isSet() && CampusRules.name(errors, name.value()).isEmpty()) {
            return PatchField.absent();
        }
        return name;
    }

    private static PatchField<CampusStatus> validStatus(FieldErrors errors, PatchField<String> status) {
        if (status.isClear()) {
            errors.add("status", "cannot be cleared");
            return PatchField.absent();
        }
        if (status.isAbsent()) {
            return PatchField.absent();
        }
        return SchoolConfigRules.enumValue(errors, "status", status.value(), CampusStatus.class)
                .map(PatchField::set).orElse(PatchField.absent());
    }

    private static String apply(Map<String, PatchField<String>> address, String name, String current) {
        return address.getOrDefault(name, PatchField.absent()).applyTo(current);
    }

    private static StateConflictException conflict(String detail) {
        return new StateConflictException(CampusRules.CAMPUS_STATE_CONFLICT, detail);
    }
}
