package com.acme.schoolplatform.schoolconfig.application;

import com.acme.schoolplatform.auditprivacy.application.AuditRecorder;
import com.acme.schoolplatform.schoolconfig.domain.Campus;
import com.acme.schoolplatform.schoolconfig.domain.CampusRepository;
import com.acme.schoolplatform.schoolconfig.domain.CampusStatus;
import com.acme.schoolplatform.schoolconfig.domain.PostalAddress;
import com.acme.schoolplatform.schoolconfig.domain.SchoolConfigAuditActions;
import com.acme.schoolplatform.shared.api.DuplicateCodeException;
import com.acme.schoolplatform.shared.api.FieldError;
import com.acme.schoolplatform.shared.auth.CurrentSchool;
import com.acme.schoolplatform.shared.auth.Permission;
import com.acme.schoolplatform.shared.auth.SchoolAccess;
import com.acme.schoolplatform.shared.validation.FieldErrors;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.transaction.Transactional;
import java.util.List;
import java.util.Map;
import java.util.Optional;

/**
 * createCampus (ADR-027); requires SCHOOL_PROFILE_MANAGE. Runs under the school row lock. A code
 * already used in the school (any status) is 409 DUPLICATE_CODE; a concurrent insert that slips past
 * the check fails on uq_campuses_school_code and maps to the same 409. When the school has no
 * default campus (its first campus) the new campus becomes the default whatever {@code isDefault}
 * says; {@code isDefault: true} on a later campus moves the default to it. One CAMPUS_CREATED audit
 * row.
 */
@ApplicationScoped
public class CreateCampus {

    /** Address values are as sent; an empty string in a create body is a field error, not "unset". */
    public record Command(Optional<String> code, Optional<String> name, Map<String, Optional<String>> address,
            Optional<Boolean> isDefault, List<FieldError> inputErrors) {
    }

    private final CurrentSchool currentSchool;
    private final CampusRepository campuses;
    private final AuditRecorder audit;

    public CreateCampus(CurrentSchool currentSchool, CampusRepository campuses, AuditRecorder audit) {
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
        String code = command.code().flatMap(v -> CampusRules.code(errors, v)).orElse(null);
        String name = command.name().flatMap(v -> CampusRules.name(errors, v)).orElse(null);
        PostalAddress address = new PostalAddress(addr(errors, command, "line1"), addr(errors, command, "line2"),
                addr(errors, command, "city"), addr(errors, command, "district"), addr(errors, command, "state"),
                addr(errors, command, "pinCode"), addr(errors, command, "mapUrl"));
        errors.throwIfAny();

        campuses.lockSchool(schoolId);
        if (campuses.codeExists(schoolId, code)) {
            throw new DuplicateCodeException("code");
        }
        Optional<Campus> previousDefault = campuses.findDefault(schoolId);
        boolean makeDefault = previousDefault.isEmpty() || command.isDefault().orElse(false);
        Long previousDefaultId = null;
        if (makeDefault && previousDefault.isPresent()) {
            Campus old = previousDefault.get();
            // Cleared and flushed first: the functional unique key allows one default per school.
            campuses.update(withDefault(old, false));
            previousDefaultId = old.id();
        }
        Campus created = campuses.insert(
                new Campus(null, schoolId, code, name, address, makeDefault, CampusStatus.ACTIVE, 0));
        audit.record(SchoolConfigAuditActions.CAMPUS_CREATED,
                new AuditRecorder.Subject(schoolId, access.userId(), SchoolConfigAuditActions.ENTITY_CAMPUS,
                        created.id()),
                CampusRules.AUDIT_FIELDS, null, CampusRules.snapshot(created),
                previousDefaultId == null ? null : Map.of("previousDefaultCampusId", previousDefaultId));
        return created;
    }

    private static String addr(FieldErrors errors, Command command, String name) {
        Optional<String> value = command.address().getOrDefault(name, Optional.empty());
        if (value.isEmpty()) {
            return null;
        }
        if (value.get().isEmpty()) {
            errors.add("address." + name, "must not be empty; omit the field to leave it unset");
            return null;
        }
        return CampusRules.addressField(errors, name, value.get()).orElse(null);
    }

    static Campus withDefault(Campus c, boolean isDefault) {
        return new Campus(c.id(), c.schoolId(), c.code(), c.name(), c.address(), isDefault, c.status(), c.version());
    }
}
