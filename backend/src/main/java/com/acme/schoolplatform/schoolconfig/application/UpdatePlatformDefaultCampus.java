package com.acme.schoolplatform.schoolconfig.application;

import com.acme.schoolplatform.auditprivacy.application.AuditRecorder;
import com.acme.schoolplatform.schoolconfig.domain.Campus;
import com.acme.schoolplatform.schoolconfig.domain.CampusRepository;
import com.acme.schoolplatform.schoolconfig.domain.PostalAddress;
import com.acme.schoolplatform.schoolconfig.domain.SchoolConfigAuditActions;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfileRepository;
import com.acme.schoolplatform.shared.api.FieldError;
import com.acme.schoolplatform.shared.api.ResourceNotFoundException;
import com.acme.schoolplatform.shared.api.VersionConflictException;
import com.acme.schoolplatform.shared.auth.CurrentPlatformAdmin;
import com.acme.schoolplatform.shared.auth.PlatformAccess;
import com.acme.schoolplatform.shared.auth.PlatformPermission;
import com.acme.schoolplatform.shared.validation.FieldErrors;
import com.acme.schoolplatform.shared.validation.PatchField;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.transaction.Transactional;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

/**
 * updatePlatformSchoolDefaultCampus (ADR-028): a merge patch of the default campus name and address
 * only (the ADR-027 campus field rules); requires the platform permission SCHOOL_UPDATE. Order:
 * permission, field rules, 404 for an unknown or malformed school id, school row lock, 404 when the
 * school has no default campus, the campus version. A patch that changes nothing returns the school
 * unchanged without an audit row; a change writes one CAMPUS_UPDATED audit row.
 */
@ApplicationScoped
public class UpdatePlatformDefaultCampus {

    /** {@code schoolId} is null when the path id is malformed. */
    public record Command(Long schoolId, Optional<Long> version, PatchField<String> name,
            Map<String, PatchField<String>> address, List<FieldError> inputErrors) {
    }

    private final CurrentPlatformAdmin platformAdmin;
    private final SchoolProfileRepository profiles;
    private final CampusRepository campuses;
    private final AuditRecorder audit;

    public UpdatePlatformDefaultCampus(CurrentPlatformAdmin platformAdmin, SchoolProfileRepository profiles,
            CampusRepository campuses, AuditRecorder audit) {
        this.platformAdmin = platformAdmin;
        this.profiles = profiles;
        this.campuses = campuses;
        this.audit = audit;
    }

    @Transactional
    public PlatformSchool execute(Command c) {
        PlatformAccess access = platformAdmin.require(PlatformPermission.SCHOOL_UPDATE);

        FieldErrors errors = new FieldErrors(c.inputErrors());
        PatchField<String> name = c.name();
        if (name.isClear()) {
            errors.add("name", "cannot be cleared");
            name = PatchField.absent();
        } else if (name.isSet() && CampusRules.name(errors, name.value()).isEmpty()) {
            name = PatchField.absent();
        }
        Map<String, PatchField<String>> address = new HashMap<>();
        for (Map.Entry<String, PatchField<String>> e : c.address().entrySet()) {
            PatchField<String> p = e.getValue();
            if (p.isSet() && CampusRules.addressField(errors, e.getKey(), p.value()).isEmpty()) {
                continue;
            }
            address.put(e.getKey(), p);
        }
        errors.throwIfAny();

        if (c.schoolId() == null || profiles.find(c.schoolId()).isEmpty()) {
            throw new ResourceNotFoundException();
        }
        Long schoolId = c.schoolId();
        campuses.lockSchool(schoolId);
        Campus current = campuses.findDefault(schoolId).orElseThrow(ResourceNotFoundException::new);
        if (c.version().orElseThrow() != current.version()) {
            throw new VersionConflictException();
        }

        PostalAddress a = current.address();
        PostalAddress nextAddress = new PostalAddress(
                apply(address, "line1", a.line1()), apply(address, "line2", a.line2()),
                apply(address, "city", a.city()), apply(address, "district", a.district()),
                apply(address, "state", a.state()), apply(address, "pinCode", a.pinCode()),
                apply(address, "mapUrl", a.mapUrl()));
        Campus next = new Campus(current.id(), schoolId, current.code(), name.applyTo(current.name()), nextAddress,
                current.isDefault(), current.status(), current.version());
        if (!next.equals(current)) {
            Campus saved = campuses.update(next);
            audit.record(SchoolConfigAuditActions.CAMPUS_UPDATED,
                    new AuditRecorder.Subject(schoolId, access.userId(), SchoolConfigAuditActions.ENTITY_CAMPUS,
                            saved.id()),
                    CampusRules.AUDIT_FIELDS, CampusRules.snapshot(current), CampusRules.snapshot(saved), null);
        }
        return PlatformSchoolRules.load(profiles, campuses, schoolId);
    }

    private static String apply(Map<String, PatchField<String>> address, String name, String current) {
        return address.getOrDefault(name, PatchField.absent()).applyTo(current);
    }
}
