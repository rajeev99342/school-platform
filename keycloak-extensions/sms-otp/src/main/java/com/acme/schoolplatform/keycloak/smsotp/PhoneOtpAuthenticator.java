package com.acme.schoolplatform.keycloak.smsotp;

import jakarta.ws.rs.core.MultivaluedMap;
import java.security.SecureRandom;
import java.util.UUID;
import java.util.regex.Pattern;
import org.jboss.logging.Logger;
import org.keycloak.authentication.AuthenticationFlowContext;
import org.keycloak.authentication.Authenticator;
import org.keycloak.common.util.Time;
import org.keycloak.forms.login.LoginFormsProvider;
import org.keycloak.models.AuthenticatorConfigModel;
import org.keycloak.models.KeycloakSession;
import org.keycloak.models.RealmModel;
import org.keycloak.models.UserModel;
import org.keycloak.models.utils.FormMessage;
import org.keycloak.sessions.AuthenticationSessionModel;

/**
 * Phone number + SMS OTP sign-in (ADR-025). One authenticator shows both pages, phone then code,
 * and keeps its state in auth-session notes. No user is looked up before the code is verified,
 * and every well-formed number gets the same pages and texts. Wrong codes never reach Keycloak's
 * brute-force detector (no user and no attempted username is ever set before verification); the
 * {@link OtpLimiter} counters are the control.
 */
public class PhoneOtpAuthenticator implements Authenticator {

    static final String PHONE_FORM = "phone-otp-phone.ftl";
    static final String CODE_FORM = "phone-otp-code.ftl";

    // Auth-session notes. The OTP itself is never stored: only its HMAC, issue time and tries.
    static final String NOTE_PHONE = "sp-otp.phone";
    static final String NOTE_HASH = "sp-otp.hash";
    static final String NOTE_ISSUED = "sp-otp.issued";
    static final String NOTE_ID = "sp-otp.id";
    static final String NOTE_ATTEMPTS = "sp-otp.attempts";
    static final String NOTE_LAST_SEND = "sp-otp.last-send";
    static final String NOTE_BLOCKED = "sp-otp.blocked";

    private static final Logger LOG = Logger.getLogger(PhoneOtpAuthenticator.class);
    private static final Pattern OTP_INPUT = Pattern.compile("^[0-9]{6}$");

    private final OtpHasher hasher;
    private final SecureRandom random;

    PhoneOtpAuthenticator(OtpHasher hasher, SecureRandom random) {
        this.hasher = hasher;
        this.random = random;
    }

    @Override
    public void authenticate(AuthenticationFlowContext context) {
        if (context.getAuthenticationSession().getAuthNote(NOTE_PHONE) != null) {
            context.challenge(codePage(context, policy(context)).createForm(CODE_FORM));
        } else {
            context.challenge(context.form().createForm(PHONE_FORM));
        }
    }

    @Override
    public void action(AuthenticationFlowContext context) {
        MultivaluedMap<String, String> form = context.getHttpRequest().getDecodedFormParameters();
        AuthenticationSessionModel auth = context.getAuthenticationSession();
        try {
            OtpPolicy policy = policy(context);
            String phone = auth.getAuthNote(NOTE_PHONE);
            if (form.containsKey("change")) {
                clearAll(auth);
                context.challenge(context.form().createForm(PHONE_FORM));
            } else if (phone == null && form.containsKey("phone")) {
                submitPhone(context, policy, form.getFirst("phone"));
            } else if (phone != null && form.containsKey("resend")) {
                send(context, policy, phone);
            } else if (phone != null && form.containsKey("otp")) {
                verify(context, policy, phone, form.getFirst("otp"));
            } else {
                authenticate(context);
            }
        } catch (IllegalStateException e) {
            LOG.errorf("phone-otp: sign-in failed closed: %s", e.getMessage());
            clearAll(auth);
            context.challenge(context.form().setError("phoneOtpTryLater").createForm(PHONE_FORM));
        }
    }

    private void submitPhone(AuthenticationFlowContext context, OtpPolicy policy, String input) {
        var phone = PhoneNumbers.normalise(input);
        if (phone.isEmpty()) {
            context.challenge(context.form()
                    .setAttribute("phoneValue", input == null ? "" : input.strip())
                    .addError(new FormMessage("phone", "phoneOtpInvalidNumber"))
                    .createForm(PHONE_FORM));
            return;
        }
        context.getAuthenticationSession().setAuthNote(NOTE_PHONE, phone.get());
        send(context, policy, phone.get());
    }

    /** Same page and text for every well-formed number, whether or not a code went out. */
    private void send(AuthenticationFlowContext context, OtpPolicy policy, String phone) {
        AuthenticationSessionModel auth = context.getAuthenticationSession();
        long now = Time.currentTime();
        auth.setAuthNote(NOTE_LAST_SEND, Long.toString(now));
        OtpLimiter.SendDecision decision = limiter(context, policy)
                .reserveSend(phone, context.getConnection().getRemoteAddr(), context.getRealm().getId(), now);
        boolean sent = false;
        if (decision == OtpLimiter.SendDecision.ALLOWED) {
            String otp = String.format("%06d", random.nextInt(1_000_000));
            try {
                context.getSession().getProvider(SmsSender.class).send(phone, smsText(otp, policy));
                clearOtp(auth);
                auth.setAuthNote(NOTE_HASH, hasher.otpHash(authSessionId(auth), phone, otp));
                auth.setAuthNote(NOTE_ISSUED, Long.toString(now));
                auth.setAuthNote(NOTE_ID, UUID.randomUUID().toString());
                auth.setAuthNote(NOTE_ATTEMPTS, "0");
                sent = true;
            } catch (SmsSendException | RuntimeException e) {
                LOG.errorf("phone-otp: SMS to the number %s was not accepted: %s", PhoneNumbers.lastTwo(phone),
                        e.getClass().getSimpleName());
            }
        } else {
            LOG.debugf("phone-otp: send to the number %s refused (%s)", PhoneNumbers.lastTwo(phone), decision);
        }
        auth.setAuthNote(NOTE_BLOCKED, Boolean.toString(!sent));
        context.challenge(codePage(context, policy).createForm(CODE_FORM));
    }

    private void verify(AuthenticationFlowContext context, OtpPolicy policy, String phone, String input) {
        AuthenticationSessionModel auth = context.getAuthenticationSession();
        String code = input == null ? "" : input.strip();
        if (!OTP_INPUT.matcher(code).matches()) {
            codeError(context, policy, "phoneOtpCodeFormat");
            return;
        }
        String hash = auth.getAuthNote(NOTE_HASH);
        String otpId = auth.getAuthNote(NOTE_ID);
        long issued = parseLong(auth.getAuthNote(NOTE_ISSUED));
        long now = Time.currentTime();
        if (hash == null || otpId == null || issued < 0 || now - issued >= policy.otpTtlSeconds()) {
            clearOtp(auth);
            codeError(context, policy, "phoneOtpExpired");
            return;
        }
        OtpLimiter limiter = limiter(context, policy);
        // Record the attempt before comparing: the try and the per-number failure.
        int attempt = limiter.claimAttempt(otpId);
        if (attempt == 0) {
            clearOtp(auth);
            codeError(context, policy, "phoneOtpTooManyTries");
            return;
        }
        auth.setAuthNote(NOTE_ATTEMPTS, Integer.toString(attempt));
        OtpLimiter.Failure failure = limiter.recordFailure(phone, now);
        boolean correct = OtpHasher.matches(hash, hasher.otpHash(authSessionId(auth), phone, code));
        if (!correct) {
            if (failure.blockedNow()) {
                LOG.warnf("phone-otp: too many wrong codes for the number %s; sends blocked for %d s",
                        PhoneNumbers.lastTwo(phone), policy.phoneBlockSeconds());
            }
            if (attempt >= policy.otpMaxAttempts() || failure.blockedNow()) {
                clearOtp(auth);
                codeError(context, policy, "phoneOtpTooManyTries");
            } else {
                codeError(context, policy, "phoneOtpWrongCode");
            }
            return;
        }
        limiter.forgive(failure);
        boolean firstUse = limiter.claimUse(otpId);
        clearAll(auth);
        if (!firstUse) {
            context.challenge(context.form().setError("phoneOtpExpired").createForm(PHONE_FORM));
            return;
        }
        signIn(context, limiter, phone);
    }

    private void signIn(AuthenticationFlowContext context, OtpLimiter limiter, String phone) {
        PhoneAccounts.Result result = PhoneAccounts.resolve(context.getSession(), context.getRealm(), limiter, phone);
        if (result.status() != PhoneAccounts.Status.OK) {
            String message = result.status() == PhoneAccounts.Status.BUSY ? "phoneOtpTryLater" : "phoneOtpSignInFailed";
            context.challenge(context.form().setError(message).createForm(PHONE_FORM));
            return;
        }
        UserModel user = result.user();
        context.setUser(user);
        context.success();
    }

    private void codeError(AuthenticationFlowContext context, OtpPolicy policy, String messageKey) {
        context.challenge(codePage(context, policy)
                .addError(new FormMessage("otp", messageKey))
                .createForm(CODE_FORM));
    }

    private LoginFormsProvider codePage(AuthenticationFlowContext context, OtpPolicy policy) {
        AuthenticationSessionModel auth = context.getAuthenticationSession();
        String phone = auth.getAuthNote(NOTE_PHONE);
        long lastSend = parseLong(auth.getAuthNote(NOTE_LAST_SEND));
        long wait = lastSend < 0 ? 0 : Math.max(0, policy.resendIntervalSeconds() - (Time.currentTime() - lastSend));
        boolean blocked = Boolean.parseBoolean(auth.getAuthNote(NOTE_BLOCKED));
        LoginFormsProvider form = context.form()
                .setAttribute("maskedPhone", PhoneNumbers.mask(phone))
                .setAttribute("resendWaitSeconds", wait)
                .setAttribute("resendIntervalSeconds", policy.resendIntervalSeconds());
        return blocked
                ? form.setInfo("phoneOtpTryLater")
                : form.setInfo("phoneOtpSent", Math.max(1, policy.otpTtlSeconds() / 60));
    }

    private OtpLimiter limiter(AuthenticationFlowContext context, OtpPolicy policy) {
        return new OtpLimiter(context.getSession().singleUseObjects(), hasher, policy);
    }

    private static OtpPolicy policy(AuthenticationFlowContext context) {
        AuthenticatorConfigModel config = context.getAuthenticatorConfig();
        return OtpPolicy.from(config == null ? null : config.getConfig());
    }

    static String smsText(String otp, OtpPolicy policy) {
        return otp + " is your School Platform sign-in code. It expires in "
                + Math.max(1, policy.otpTtlSeconds() / 60) + " minutes. Do not share it with anyone.";
    }

    private static String authSessionId(AuthenticationSessionModel auth) {
        return auth.getParentSession().getId() + "." + auth.getTabId();
    }

    private static void clearOtp(AuthenticationSessionModel auth) {
        auth.removeAuthNote(NOTE_HASH);
        auth.removeAuthNote(NOTE_ISSUED);
        auth.removeAuthNote(NOTE_ID);
        auth.removeAuthNote(NOTE_ATTEMPTS);
    }

    private static void clearAll(AuthenticationSessionModel auth) {
        clearOtp(auth);
        auth.removeAuthNote(NOTE_PHONE);
        auth.removeAuthNote(NOTE_LAST_SEND);
        auth.removeAuthNote(NOTE_BLOCKED);
    }

    private static long parseLong(String value) {
        if (value == null) {
            return -1;
        }
        try {
            return Long.parseLong(value);
        } catch (NumberFormatException e) {
            return -1;
        }
    }

    @Override
    public boolean requiresUser() {
        return false;
    }

    @Override
    public boolean configuredFor(KeycloakSession session, RealmModel realm, UserModel user) {
        return true;
    }

    @Override
    public void setRequiredActions(KeycloakSession session, RealmModel realm, UserModel user) {
    }

    @Override
    public void close() {
    }
}
