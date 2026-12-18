package com.acme.schoolplatform.keycloak.smsotp;

import jakarta.ws.rs.core.Response;
import java.util.Collection;
import java.util.List;
import org.keycloak.models.KeycloakSession;
import org.keycloak.models.RealmModel;
import org.keycloak.models.UserModel;
import org.keycloak.userprofile.UserProfileAttributeValidationContext;
import org.keycloak.validate.SimpleValidator;
import org.keycloak.validate.ValidationContext;
import org.keycloak.validate.ValidationError;
import org.keycloak.validate.ValidatorConfig;

/**
 * User-profile validator {@code up-unique-phone-number} (S8-05): refuses a {@code phone_number}
 * that another account in the realm already holds, on every write through the user profile (admin
 * console, admin API, future integrations). Sign-in still fails closed on duplicates as a second
 * line of defence ({@link PhoneAccounts}).
 */
public class UniquePhoneNumberValidator implements SimpleValidator {

    public static final String ID = "up-unique-phone-number";
    public static final String MESSAGE = "phoneNumberInUse";

    @Override
    public String getId() {
        return ID;
    }

    @Override
    public ValidationContext validate(Object input, String inputHint, ValidationContext context,
            ValidatorConfig config) {
        List<String> values = values(input);
        if (values.isEmpty()) {
            return context;
        }
        KeycloakSession session = context.getSession();
        RealmModel realm = session.getContext().getRealm();
        UserModel current = UserProfileAttributeValidationContext.from(context).getAttributeContext().getUser();
        for (String value : values) {
            if (value == null || value.isBlank()) {
                continue;
            }
            boolean taken = session.users()
                    .searchForUserByUserAttributeStream(realm, PhoneAccounts.PHONE_ATTRIBUTE, value)
                    .filter(u -> u.getAttributeStream(PhoneAccounts.PHONE_ATTRIBUTE).anyMatch(value::equals))
                    .anyMatch(u -> current == null || !u.getId().equals(current.getId()));
            if (taken) {
                context.addError(new ValidationError(ID, inputHint, MESSAGE).setStatusCode(Response.Status.CONFLICT));
                return context;
            }
        }
        return context;
    }

    private static List<String> values(Object input) {
        if (input instanceof Collection<?> collection) {
            return collection.stream().map(v -> v == null ? null : v.toString()).toList();
        }
        return input == null ? List.of() : List.of(input.toString());
    }
}
