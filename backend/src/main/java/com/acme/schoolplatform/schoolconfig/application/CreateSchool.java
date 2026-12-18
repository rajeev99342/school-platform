package com.acme.schoolplatform.schoolconfig.application;

import com.acme.schoolplatform.auditprivacy.application.AuditRecorder;
import com.acme.schoolplatform.schoolconfig.domain.Campus;
import com.acme.schoolplatform.schoolconfig.domain.CampusRepository;
import com.acme.schoolplatform.schoolconfig.domain.CampusStatus;
import com.acme.schoolplatform.schoolconfig.domain.PostalAddress;
import com.acme.schoolplatform.schoolconfig.domain.RegisteredSchool;
import com.acme.schoolplatform.schoolconfig.domain.SchoolBoard;
import com.acme.schoolplatform.schoolconfig.domain.SchoolConfigAuditActions;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfile;
import com.acme.schoolplatform.schoolconfig.domain.SchoolProfileRepository;
import com.acme.schoolplatform.shared.api.DuplicateCodeException;
import com.acme.schoolplatform.shared.api.FieldError;
import com.acme.schoolplatform.shared.auth.CurrentPlatformAdmin;
import com.acme.schoolplatform.shared.auth.PlatformAccess;
import com.acme.schoolplatform.shared.auth.PlatformPermission;
import com.acme.schoolplatform.shared.validation.FieldErrors;
import com.acme.schoolplatform.shared.validation.PatchField;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.transaction.Transactional;
import java.time.Clock;
import java.util.List;
import java.util.Map;
import java.util.Optional;

/**
 * createPlatformSchool (ADR-028); requires the platform permission SCHOOL_CREATE. Order: permission,
 * every field rule (one 400), temporary code, then the school (ACTIVE, defaultLanguage {@code en})
 * and its default campus {@value #DEFAULT_CAMPUS_CODE} with the SCHOOL_CREATED and CAMPUS_CREATED
 * audit rows, all in one transaction: any failure creates nothing.
 *
 * <p>Field rules are those of the profile patch ({@link SchoolProfilePatcher}) applied to a blank
 * school whose board is CBSE and time zone Asia/Kolkata; then name, shortName, contactPhone and
 * address line1, city, state and pinCode are required. An explicit null is a field error (read by
 * the REST layer); "" leaves an optional profile text field unset and is an error in an address
 * field. The temporary code is drawn up to {@value #CODE_ATTEMPTS} times (the first draw and up to
 * five retries) until no school has it; if every draw is taken, or a concurrent insert takes the
 * code first (uq_schools_code), the answer is 409 DUPLICATE_CODE for {@code code}.
 */
@ApplicationScoped
public class CreateSchool {

    static final String DEFAULT_CAMPUS_CODE = "MAIN";
    static final String DEFAULT_CAMPUS_NAME = "Main campus";
    static final String DEFAULT_TIMEZONE = "Asia/Kolkata";
    static final int CODE_ATTEMPTS = 6;
    static final List<String> REQUIRED_ADDRESS_FIELDS = List.of("line1", "city", "state", "pinCode");

    /**
     * Input from the REST layer. Profile fields as merge-patch fields (absent, "" or a value);
     * {@code address} is empty when the body had no usable address object (already a field error).
     */
    public record Command(PatchField<String> name, PatchField<String> shortName, PatchField<String> board,
            PatchField<String> managementType, PatchField<String> affiliationNumber, PatchField<String> udiseCode,
            PatchField<Long> establishedYear, PatchField<String> mediumOfInstruction, PatchField<String> contactPhone,
            PatchField<String> contactEmail, PatchField<String> website, PatchField<String> timezone,
            Optional<Map<String, PatchField<String>>> address, List<FieldError> inputErrors) {

        @Override
        public String toString() {
            return "CreateSchool.Command[...]";
        }
    }

    private final CurrentPlatformAdmin platformAdmin;
    private final SchoolProfileRepository profiles;
    private final CampusRepository campuses;
    private final TemporarySchoolCodes codes;
    private final AuditRecorder audit;
    private final Clock clock;

    public CreateSchool(CurrentPlatformAdmin platformAdmin, SchoolProfileRepository profiles,
            CampusRepository campuses, TemporarySchoolCodes codes, AuditRecorder audit, Clock clock) {
        this.platformAdmin = platformAdmin;
        this.profiles = profiles;
        this.campuses = campuses;
        this.codes = codes;
        this.audit = audit;
        this.clock = clock;
    }

    @Transactional
    public PlatformSchool execute(Command c) {
        PlatformAccess access = platformAdmin.require(PlatformPermission.SCHOOL_CREATE);

        FieldErrors errors = new FieldErrors(c.inputErrors());
        SchoolProfile blank = new SchoolProfile(null, null, null, null, null, SchoolBoard.CBSE, null, null, null,
                null, null, null, null, null, DEFAULT_TIMEZONE, PlatformSchoolRules.DEFAULT_LANGUAGE,
                PlatformSchoolRules.ACTIVE, 0);
        SchoolProfile profile = SchoolProfilePatcher.apply(blank, new SchoolProfilePatcher.Patch(
                requiredText(errors, "name", c.name()), requiredText(errors, "shortName", c.shortName()), c.board(),
                c.managementType(), c.affiliationNumber(), c.udiseCode(), c.establishedYear(),
                c.mediumOfInstruction(), requiredText(errors, "contactPhone", c.contactPhone()), c.contactEmail(),
                c.website(), c.timezone()), errors, clock);
        PostalAddress address = c.address().map(a -> address(errors, a)).orElse(PostalAddress.EMPTY);
        errors.throwIfAny();

        String code = temporaryCode();
        RegisteredSchool school = profiles.insert(new SchoolProfile(null, code, null, profile.name(),
                profile.shortName(), profile.board(), profile.managementType(), profile.affiliationNumber(),
                profile.udiseCode(), profile.establishedYear(), profile.mediumOfInstruction(), profile.contactPhone(),
                profile.contactEmail(), profile.website(), profile.timezone(), profile.defaultLanguage(),
                profile.status(), 0));
        Long schoolId = school.profile().id();
        Campus campus = campuses.insert(new Campus(null, schoolId, DEFAULT_CAMPUS_CODE, DEFAULT_CAMPUS_NAME, address,
                true, CampusStatus.ACTIVE, 0));

        audit.record(SchoolConfigAuditActions.SCHOOL_CREATED,
                new AuditRecorder.Subject(schoolId, access.userId(), SchoolConfigAuditActions.ENTITY_SCHOOL, schoolId),
                PlatformSchoolRules.CREATE_AUDIT_FIELDS, null, createSnapshot(school.profile()), null);
        audit.record(SchoolConfigAuditActions.CAMPUS_CREATED,
                new AuditRecorder.Subject(schoolId, access.userId(), SchoolConfigAuditActions.ENTITY_CAMPUS,
                        campus.id()),
                CampusRules.AUDIT_FIELDS, null, CampusRules.snapshot(campus), null);
        return PlatformSchool.of(school, campus);
    }

    private String temporaryCode() {
        for (int attempt = 0; attempt < CODE_ATTEMPTS; attempt++) {
            String code = codes.next();
            if (!profiles.existsByCode(code)) {
                return code;
            }
        }
        throw new DuplicateCodeException("code");
    }

    /** Required at creation: absent or "" is "is required" (the patcher never sees it). */
    private static PatchField<String> requiredText(FieldErrors errors, String field, PatchField<String> value) {
        if (value.isAbsent() || value.isClear()) {
            if (!errors.has(field)) {
                errors.add(field, "is required");
            }
            return PatchField.absent();
        }
        return value;
    }

    private static PostalAddress address(FieldErrors errors, Map<String, PatchField<String>> a) {
        return new PostalAddress(addr(errors, a, "line1"), addr(errors, a, "line2"), addr(errors, a, "city"),
                addr(errors, a, "district"), addr(errors, a, "state"), addr(errors, a, "pinCode"),
                addr(errors, a, "mapUrl"));
    }

    /** As in createCampus: "" is an error, not "unset"; the four required fields must be sent. */
    private static String addr(FieldErrors errors, Map<String, PatchField<String>> a, String name) {
        String field = "address." + name;
        PatchField<String> value = a.getOrDefault(name, PatchField.absent());
        if (value.isAbsent()) {
            if (REQUIRED_ADDRESS_FIELDS.contains(name) && !errors.has(field)) {
                errors.add(field, "is required");
            }
            return null;
        }
        if (value.isClear()) {
            errors.add(field, "must not be empty; omit the field to leave it unset");
            return null;
        }
        return CampusRules.addressField(errors, name, value.value()).orElse(null);
    }

    private static Map<String, Object> createSnapshot(SchoolProfile p) {
        Map<String, Object> m = SchoolProfilePatcher.snapshot(p);
        m.put("code", p.code());
        m.put("status", p.status());
        m.put("defaultLanguage", p.defaultLanguage());
        return m;
    }
}
