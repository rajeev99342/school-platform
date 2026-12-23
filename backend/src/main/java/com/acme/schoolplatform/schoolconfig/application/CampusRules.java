package com.acme.schoolplatform.schoolconfig.application;

import com.acme.schoolplatform.auditprivacy.application.AuditFields;
import com.acme.schoolplatform.schoolconfig.domain.Campus;
import com.acme.schoolplatform.schoolconfig.domain.IndianState;
import com.acme.schoolplatform.schoolconfig.domain.PostalAddress;
import com.acme.schoolplatform.shared.validation.FieldErrors;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;
import java.util.Set;

/** Campus field rules and the campus audit allowlist (ADR-027). */
final class CampusRules {

    static final String CAMPUS_STATE_CONFLICT = "CAMPUS_STATE_CONFLICT";

    /** A campus address is an institution's address, not personal data, so it is audited with values. */
    static final AuditFields AUDIT_FIELDS = new AuditFields(
            Set.of("code", "name", "isDefault", "status", "address.line1", "address.line2", "address.city",
                    "address.district", "address.state", "address.pinCode", "address.mapUrl"),
            Set.of());

    private CampusRules() {
    }

    static Optional<String> code(FieldErrors errors, String value) {
        return SchoolConfigRules.matches(errors, "code", value, SchoolConfigRules.CAMPUS_CODE,
                "must be 2 to 20 characters: A-Z, 0-9 and '-', not starting with '-'");
    }

    static Optional<String> name(FieldErrors errors, String value) {
        return SchoolConfigRules.name(errors, "name", value, 1, 160);
    }

    /** Validates one address field by its JSON name; the field path is {@code address.<name>}. */
    static Optional<String> addressField(FieldErrors errors, String name, String value) {
        String field = "address." + name;
        return switch (name) {
            case "line1", "line2" -> SchoolConfigRules.freeText(errors, field, value, 200);
            case "city", "district" -> SchoolConfigRules.freeText(errors, field, value, 100);
            case "state" -> state(errors, field, value);
            case "pinCode" -> SchoolConfigRules.matches(errors, field, value, SchoolConfigRules.PIN_CODE,
                    "must be a six-digit PIN code");
            case "mapUrl" -> SchoolConfigRules.url(errors, field, value, true, 500);
            default -> throw new IllegalArgumentException("Unknown address field");
        };
    }

    /** A current ISO 3166-2:IN state or union territory code without the IN- prefix ({@link IndianState}). */
    static Optional<String> state(FieldErrors errors, String field, String value) {
        if (!IndianState.isValid(value)) {
            errors.add(field, "must be a current ISO 3166-2:IN state or union territory code without the IN- prefix,"
                    + " for example KA");
            return Optional.empty();
        }
        return Optional.of(value);
    }

    static Map<String, Object> snapshot(Campus c) {
        Map<String, Object> m = new HashMap<>();
        m.put("code", c.code());
        m.put("name", c.name());
        m.put("isDefault", c.isDefault());
        m.put("status", c.status().name());
        PostalAddress a = c.address();
        m.put("address.line1", a.line1());
        m.put("address.line2", a.line2());
        m.put("address.city", a.city());
        m.put("address.district", a.district());
        m.put("address.state", a.state());
        m.put("address.pinCode", a.pinCode());
        m.put("address.mapUrl", a.mapUrl());
        return m;
    }
}
