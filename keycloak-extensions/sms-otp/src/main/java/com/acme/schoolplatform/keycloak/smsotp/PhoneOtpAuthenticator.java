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
    static final String NOTE_POW = "sp-otp.pow";

    private static final Logger LOG = Logger.getLogger(PhoneOtpAuthenticator.class);
    private static final Pattern OTP_INPUT = Pattern.compile("^[0-9]{6}$");

    private final OtpHasher hasher;
    private final SecureRandom random;
    private final boolean devSender;

    /**
     * {@code devSender}: the dev {@code log} sender is the selected provider, so codes may go to
     * the synthetic dev range (S8-07).
     */
    PhoneOtpAuthenticator(OtpHasher hasher, SecureRandom random, boolean devSender) {
        this.hasher = hasher;
        this.random = random;
        this.devSender = devSender;
    }

    @Override
    public void authenticate(AuthenticationFlowContext context) {
        OtpPolicy policy = policy(context);
        if (context.getAuthenticationSession().getAuthNote(NOTE_PHONE) != null) {
            context.challenge(codePage(context, policy, false).createForm(CODE_FORM));
        } else {
            context.challenge(phonePage(context, policy, false).createForm(PHONE_FORM));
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
                context.challenge(phonePage(context, policy, false).createForm(PHONE_FORM));
            } else if (phone == null && form.containsKey("phone")) {
                submitPhone(context, policy, form);
            } else if (phone != null && form.containsKey("resend")) {
                if (!challengePassed(context, policy, form)) {
                    context.challenge(codePage(context, policy, true).createForm(CODE_FORM));
                    return;
                }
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

    private void submitPhone(AuthenticationFlowContext context, OtpPolicy policy, MultivaluedMap<String, String> form) {
        String input = form.getFirst("phone");
        String shown = input == null ? "" : input.strip();
        var phone = PhoneNumbers.normalise(input);
        if (phone.isEmpty()) {
            context.challenge(phonePage(context, policy, false)
                    .setAttribute("phoneValue", shown)
                    .addError(new FormMessage("phone", "phoneOtpInvalidNumber"))
                    .createForm(PHONE_FORM));
            return;
        }
        if (!challengePassed(context, policy, form)) {
            // ADR-026: the same page again with a fresh challenge that the browser solves and submits.
            context.challenge(phonePage(context, policy, true).setAttribute("phoneValue", shown).createForm(PHONE_FORM));
            return;
        }
        context.getAuthenticationSession().setAuthNote(NOTE_PHONE, phone.get());
        send(context, policy, phone.get());
    }

    /**
     * True when no challenge is required right now, or when the form carries a solution for the
     * challenge this auth session was given. A challenge is single use either way.
     */
    private boolean challengePassed(AuthenticationFlowContext context, OtpPolicy policy,
            MultivaluedMap<String, String> form) {
        AuthenticationSessionModel auth = context.getAuthenticationSession();
        String challenge = auth.getAuthNote(NOTE_POW);
        auth.removeAuthNote(NOTE_POW);
        if (!challengeRequired(context, policy)) {
            return true;
        }
        return ProofOfWork.verify(challenge, form.getFirst("pow"), policy.powBits());
    }

    private boolean challengeRequired(AuthenticationFlowContext context, OtpPolicy policy) {
        return limiter(context, policy).challengeRequired(context.getConnection().getRemoteAddr(),
                context.getRealm().getId(), Time.currentTime());
    }

    /** Adds a fresh challenge to the page when one is required (ADR-026); {@code autoSubmit} after a refusal. */
    private LoginFormsProvider withChallenge(AuthenticationFlowContext context, OtpPolicy policy,
            LoginFormsProvider form, boolean autoSubmit) {
        AuthenticationSessionModel auth = context.getAuthenticationSession();
        if (!challengeRequired(context, policy)) {
            auth.removeAuthNote(NOTE_POW);
            return form;
        }
        String challenge = ProofOfWork.newChallenge(random);
        auth.setAuthNote(NOTE_POW, challenge);
        return form.setAttribute("powChallenge", challenge)
                .setAttribute("powBits", policy.powBits())
                .setAttribute("powAutoSubmit", autoSubmit);
    }

    private LoginFormsProvider phonePage(AuthenticationFlowContext context, OtpPolicy policy, boolean autoSubmit) {
        return withChallenge(context, policy, context.form(), autoSubmit);
    }

    /** Same page and text for every well-formed number, whether or not a code went out. */
    private void send(AuthenticationFlowContext context, OtpPolicy policy, String phone) {
        AuthenticationSessionModel auth = context.getAuthenticationSession();
        long now = Time.currentTime();
        auth.setAuthNote(NOTE_LAST_SEND, Long.toString(now));
        boolean sent = false;
        OtpLimiter.SendDecision decision;
        if (PhoneNumbers.isReservedDev(phone) && !devSender) {
            // S8-07: the synthetic dev numbers may belong to real people; never text them for real.
            LOG.warnf("phone-otp: the number %s is in the reserved dev range; no SMS is sent outside the dev sender",
                    PhoneNumbers.lastTwo(phone));
            decision = null;
        } else {
            decision = limiter(context, policy)
                    .reserveSend(phone, context.getConnection().getRemoteAddr(), context.getRealm().getId(), now);
        }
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
        } else if (decision != null) {
            LOG.debugf("phone-otp: send to the number %s refused (%s)", PhoneNumbers.lastTwo(phone), decision);
        }
        auth.setAuthNote(NOTE_BLOCKED, Boolean.toString(!sent));
        context.challenge(codePage(context, policy, false).createForm(CODE_FORM));
    }

    private void verify(AuthenticationFlowContext context, OtpPolicy policy, String phone, String input) {
        AuthenticationSessionModel auth = context.getAuthenticationSession();
        String code = input == null ? "" : input.strip();
        if (!OTP_INPUT.matcher(code).matches()) {
            codeError(context, policy, "phoneOtpCodeFormat");
            return;
        }
        OtpLimiter limiter = limiter(context, policy);
        if (limiter.isBlocked(phone)) {
            // S8-03: a blocked number takes no more guesses, also for codes issued before the block.
            clearOtp(auth);
            codeError(context, policy, "phoneOtpTooManyTries");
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
            context.challenge(phonePage(context, policy, false).setError("phoneOtpExpired").createForm(PHONE_FORM));
            return;
        }
        signIn(context, limiter, phone);
    }

    private void signIn(AuthenticationFlowContext context, OtpLimiter limiter, String phone) {
        PhoneAccounts.Result result = PhoneAccounts.resolve(context.getSession(), context.getRealm(), limiter, phone);
        if (result.status() != PhoneAccounts.Status.OK) {
            String message = result.status() == PhoneAccounts.Status.BUSY ? "phoneOtpTryLater" : "phoneOtpSignInFailed";
            context.challenge(phonePage(context, policy(context), false).setError(message).createForm(PHONE_FORM));
            return;
        }
        UserModel user = result.user();
        context.setUser(user);
        context.success();
    }

    private void codeError(AuthenticationFlowContext context, OtpPolicy policy, String messageKey) {
        context.challenge(codePage(context, policy, false)
                .addError(new FormMessage("otp", messageKey))
                .createForm(CODE_FORM));
    }

    private LoginFormsProvider codePage(AuthenticationFlowContext context, OtpPolicy policy, boolean autoSubmit) {
        AuthenticationSessionModel auth = context.getAuthenticationSession();
        String phone = auth.getAuthNote(NOTE_PHONE);
        long lastSend = parseLong(auth.getAuthNote(NOTE_LAST_SEND));
        long wait = lastSend < 0 ? 0 : Math.max(0, policy.resendIntervalSeconds() - (Time.currentTime() - lastSend));
        boolean blocked = Boolean.parseBoolean(auth.getAuthNote(NOTE_BLOCKED));
        LoginFormsProvider form = withChallenge(context, policy, context.form(), autoSubmit)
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
        auth.removeAuthNote(NOTE_POW);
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
