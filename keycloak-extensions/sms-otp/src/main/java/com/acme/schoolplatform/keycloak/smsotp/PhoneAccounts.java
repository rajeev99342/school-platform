package com.acme.schoolplatform.keycloak.smsotp;

import java.util.List;
import java.util.UUID;
import org.jboss.logging.Logger;
import org.keycloak.models.KeycloakSession;
import org.keycloak.models.RealmModel;
import org.keycloak.models.UserModel;

/**
 * Finds or creates the account for a verified number (ADR-025, owner decision Q-OTP-3). Only
 * ever called after the OTP was verified.
 */
final class PhoneAccounts {

    static final String PHONE_ATTRIBUTE = "phone_number";
    private static final Logger LOG = Logger.getLogger(PhoneAccounts.class);

    /** The outcome; {@code user} is set only for {@link Status#OK}. */
    record Result(Status status, UserModel user) {
    }

    enum Status { OK, DUPLICATE, DISABLED, BUSY }

    private PhoneAccounts() {
    }

    static Result resolve(KeycloakSession session, RealmModel realm, OtpLimiter limiter, String phone) {
        List<UserModel> found = find(session, realm, phone);
        if (found.isEmpty()) {
            if (!limiter.claimCreation(phone)) {
                // Another request is creating this account; use it if it is visible already.
                found = find(session, realm, phone);
                if (found.isEmpty()) {
                    return new Result(Status.BUSY, null);
                }
            } else {
                return create(session, realm, phone);
            }
        }
        if (found.size() > 1) {
            LOG.warnf("phone-otp: %d accounts share the number %s; sign-in refused (fix duplicates, see runbook)",
                    found.size(), PhoneNumbers.lastTwo(phone));
            return new Result(Status.DUPLICATE, null);
        }
        return check(found.getFirst(), phone);
    }

    private static Result create(KeycloakSession session, RealmModel realm, String phone) {
        // A bare account: random username, the number, enabled; no email, name, password or school data.
        UserModel user = session.users().addUser(realm, "u-" + UUID.randomUUID());
        user.setEnabled(true);
        user.setSingleAttribute(PHONE_ATTRIBUTE, phone);
        List<UserModel> after = find(session, realm, phone);
        if (after.size() != 1) {
            session.users().removeUser(realm, user);
            LOG.warnf("phone-otp: another account with the number %s appeared during creation; sign-in refused",
                    PhoneNumbers.lastTwo(phone));
            return new Result(Status.DUPLICATE, null);
        }
        LOG.infof("phone-otp: created bare account %s for the number %s", user.getId(), PhoneNumbers.lastTwo(phone));
        return new Result(Status.OK, user);
    }

    private static Result check(UserModel user, String phone) {
        if (!user.isEnabled() || user.getServiceAccountClientLink() != null) {
            LOG.infof("phone-otp: sign-in refused for the disabled account with the number %s",
                    PhoneNumbers.lastTwo(phone));
            return new Result(Status.DISABLED, null);
        }
        return new Result(Status.OK, user);
    }

    private static List<UserModel> find(KeycloakSession session, RealmModel realm, String phone) {
        return session.users().searchForUserByUserAttributeStream(realm, PHONE_ATTRIBUTE, phone)
                .filter(u -> u.getAttributeStream(PHONE_ATTRIBUTE).anyMatch(phone::equals))
                .limit(3)
                .toList();
    }
}
