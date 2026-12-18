package com.acme.schoolplatform.keycloak.smsotp;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import dasniko.testcontainers.keycloak.KeycloakContainer;
import java.io.File;
import java.net.URI;
import java.net.URLEncoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.time.Duration;
import java.util.Base64;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Collectors;
import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Test;
import org.keycloak.admin.client.Keycloak;
import org.keycloak.admin.client.resource.RealmResource;
import org.keycloak.representations.idm.UserRepresentation;

/**
 * Drives the real phone-otp flow over HTTP against Keycloak 26.8.1 with the built provider JAR
 * and the committed realm (ADR-025). The OTP is read from the dev {@code log} sender's line in the
 * container log. Each test uses its own numbers, so the per-number limits do not interfere.
 */
class PhoneOtpFlowIT {

    private static final String REALM = "school-platform";
    private static final String CLIENT = "school-platform-app";
    private static final String REDIRECT = "http://localhost:3000/auth/callback";
    private static final Pattern FORM_ACTION = Pattern.compile("<form id=\"(kc-[a-z-]+-form)\"[^>]*action=\"([^\"]+)\"");
    private static final Pattern POW = Pattern.compile("<input type=\"hidden\" name=\"pow\" id=\"[^\"]+\" value=\"\"\\s+"
            + "data-form=\"(kc-[a-z-]+-form)\"\\s+data-challenge=\"([0-9a-f]+)\"\\s+data-bits=\"(\\d+)\"\\s+"
            + "data-auto=\"(true|false)\"");
    private static final Pattern DEV_USER_SUB = Pattern.compile("^6f1c2a7e-0000-4000-8000-00000000000[1-6]$");

    private static KeycloakContainer keycloak;
    private static Keycloak admin;

    @BeforeAll
    static void start() {
        keycloak = new KeycloakContainer(System.getProperty("keycloak.image", "quay.io/keycloak/keycloak:26.8.1"))
                .withRealmImportFile("/realm-school-platform.json")
                .withProviderLibsFrom(List.of(new File(System.getProperty("provider.jar"))))
                .withEnv("KC_SPI_SMS_SENDER__PROVIDER", "log")
                .withEnv("KC_SPI_SMS_SENDER__LOG__ENABLED", "true")
                .withEnv("KC_SPI_AUTHENTICATOR__PHONE_OTP__HMAC_KEY", "it_only_" + "0123456789abcdef".repeat(3))
                .withStartupTimeout(Duration.ofMinutes(4));
        keycloak.start();
        admin = keycloak.getKeycloakAdminClient();
    }

    @AfterAll
    static void stop() {
        if (admin != null) {
            admin.close();
        }
        if (keycloak != null) {
            keycloak.stop();
        }
    }

    @Test
    void devUserSignsInWithPhoneAndOtpAndGetsTokens() throws Exception {
        Browser browser = new Browser();
        Page phonePage = browser.start();
        assertTrue(phonePage.body().contains("name=\"phone\""), "phone page expected");
        assertFalse(phonePage.body().contains("type=\"password\""), "no password field may be shown");
        assertFalse(phonePage.body().contains("name=\"username\""), "no username field may be shown");

        Page codePage = browser.submit(phonePage, Map.of("phone", "99999 00003"));
        assertTrue(codePage.body().contains("+91 99xxxxxx03"), "masked number expected on the code page");
        Map<String, Object> claims = browser.finish(browser.submit(codePage, Map.of("otp", otpFor("+919999900003"))));
        assertEquals("6f1c2a7e-0000-4000-8000-000000000003", claims.get("sub"));
    }

    @Test
    void unknownNumberGetsTheSamePagesAndABareAccount() throws Exception {
        Browser known = new Browser();
        Page knownCode = known.submit(known.start(), Map.of("phone", "+919999900004"));
        Browser unknown = new Browser();
        Page unknownCode = unknown.submit(unknown.start(), Map.of("phone", "9876500011"));
        assertEquals(normalise(knownCode.body()), normalise(unknownCode.body()),
                "known and unknown numbers must get the same code page");

        Map<String, Object> claims = unknown.finish(unknown.submit(unknownCode, Map.of("otp", otpFor("+919876500011"))));
        String sub = (String) claims.get("sub");
        assertFalse(DEV_USER_SUB.matcher(sub).matches(), "a new account is expected");
        UserRepresentation user = realm().users().get(sub).toRepresentation();
        assertEquals(List.of("+919876500011"), user.getAttributes().get("phone_number"));
        assertTrue(user.getUsername().startsWith("u-"));
        assertEquals(null, user.getEmail());
        assertTrue(realm().users().get(sub).credentials().isEmpty(), "a bare account has no credentials");

        // Exactly one account holds the number. (Signing in to an existing account is covered by the
        // dev-user test; a second sign-in here would hit the 30 s resend limit.)
        assertEquals(1, realm().users().searchByAttributes("phone_number:+919876500011").size());
    }

    @Test
    void invalidNumberIsRejectedWithoutSending() throws Exception {
        Browser browser = new Browser();
        Page page = browser.submit(browser.start(), Map.of("phone", "12345"));
        assertTrue(page.body().contains("Enter a valid 10-digit Indian mobile number."));
        assertEquals("kc-phone-form", page.formId());
    }

    @Test
    void threeWrongCodesDeleteTheOtp() throws Exception {
        Browser browser = new Browser();
        Page page = browser.submit(browser.start(), Map.of("phone", "9876500021"));
        String otp = otpFor("+919876500021");
        String wrong = otp.equals("000000") ? "111111" : "000000";
        page = browser.submit(page, Map.of("otp", wrong));
        assertTrue(page.body().contains("That code is not correct."));
        page = browser.submit(page, Map.of("otp", wrong));
        page = browser.submit(page, Map.of("otp", wrong));
        assertTrue(page.body().contains("Too many wrong codes."));
        page = browser.submit(page, Map.of("otp", otp));
        assertTrue(page.body().contains("This code has expired or was already used."),
                "the right code must not work after three wrong tries");
    }

    @Test
    void resendWithinThirtySecondsIsRefusedWithTheGenericText() throws Exception {
        Browser browser = new Browser();
        Page page = browser.submit(browser.start(), Map.of("phone", "9876500031"));
        otpFor("+919876500031");
        long sends = sendsTo("+919876500031");
        page = browser.submit(page, Map.of("resend", "1"), "kc-resend-form");
        assertTrue(page.body().contains("We cannot send a code to this number right now."));
        assertEquals(sends, sendsTo("+919876500031"), "no second SMS within the resend interval");
    }

    @Test
    void disabledAccountCannotSignIn() throws Exception {
        String id = createUser("it.disabled", "+919876500041", false);
        Browser browser = new Browser();
        Page page = browser.submit(browser.start(), Map.of("phone", "9876500041"));
        page = browser.submit(page, Map.of("otp", otpFor("+919876500041")));
        assertTrue(page.body().contains("We could not sign you in with this number."));
        assertEquals(null, page.location());
        realm().users().get(id).remove();
    }

    @Test
    void aSecondAccountWithTheSameNumberIsRefusedOnWrite() {
        String first = createUser("it.dup.one", "+919876500051", true);
        UserRepresentation second = new UserRepresentation();
        second.setUsername("it.dup.two");
        second.setEnabled(true);
        second.setAttributes(Map.of("phone_number", List.of("+919876500051")));
        try (var response = realm().users().create(second)) {
            String body = response.readEntity(String.class);
            assertEquals(400, response.getStatus(), body);
            assertTrue(body.contains("phoneNumberInUse"), "the unique phone validator must refuse it (S8-05): " + body);
        }
        String other = createUser("it.dup.three", "+919876500052", true);
        UserRepresentation update = realm().users().get(other).toRepresentation();
        update.setAttributes(Map.of("phone_number", List.of("+919876500051")));
        jakarta.ws.rs.WebApplicationException refused = org.junit.jupiter.api.Assertions.assertThrows(
                jakarta.ws.rs.WebApplicationException.class, () -> realm().users().get(other).update(update));
        assertEquals(400, refused.getResponse().getStatus());
        assertTrue(refused.getResponse().readEntity(String.class).contains("phoneNumberInUse"));
        assertEquals(1, realm().users().searchByAttributes("phone_number:+919876500051").size());
        realm().users().get(first).remove();
        realm().users().get(other).remove();
    }

    @Test
    void passwordGrantsAreDeniedEvenWhenAnAdminSetsAPassword() throws Exception {
        String id = createUser("it.password", "+919876500061", true);
        org.keycloak.representations.idm.CredentialRepresentation password =
                new org.keycloak.representations.idm.CredentialRepresentation();
        password.setType("password");
        password.setValue("It-only-Passw0rd!");
        password.setTemporary(false);
        realm().users().get(id).resetPassword(password);
        for (String client : List.of("admin-cli", CLIENT)) {
            HttpResponse<String> response = HttpClient.newHttpClient().send(
                    HttpRequest.newBuilder(URI.create(keycloak.getTokenEndpoint(REALM)))
                            .header("Content-Type", "application/x-www-form-urlencoded")
                            .POST(HttpRequest.BodyPublishers.ofString(form(Map.of("grant_type", "password",
                                    "client_id", client, "username", "it.password",
                                    "password", "It-only-Passw0rd!"))))
                            .build(),
                    HttpResponse.BodyHandlers.ofString());
            assertNotEquals(200, response.statusCode(), client + ": " + response.body());
            assertFalse(response.body().contains("access_token"), client + " must not issue tokens (S8-04)");
        }
        realm().users().get(id).remove();
    }

    @Test
    void sendsNeedASolvedChallengeOnceTheIpPassesItsThreshold() throws Exception {
        // Each send uses a fresh number; the per-IP challenge threshold is 10 per hour (ADR-026).
        Page challenged = null;
        String phone = null;
        Browser browser = null;
        for (int i = 0; i < 15 && challenged == null; i++) {
            browser = new Browser();
            phone = String.format("+9198765%05d", 70 + i);
            Page page = browser.submitRaw(browser.start(), Map.of("phone", phone));
            if (page.challenge("kc-phone-form") != null && page.challenge("kc-phone-form").auto()) {
                challenged = page;
            }
        }
        assertNotNull(challenged, "the phone page must carry a challenge after the IP threshold");
        assertEquals(0, sendsTo(phone), "no SMS without a solved challenge");
        Page wrong = browser.submitRaw(challenged, Map.of("phone", phone, "pow", "0"));
        assertEquals("kc-phone-form", wrong.formId(), "a wrong solution is refused");
        assertEquals(0, sendsTo(phone));
        Page code = browser.submit(wrong, Map.of("phone", phone));
        assertTrue(code.body().contains("name=\"otp\""), "the solved challenge lets the send through");
        otpFor(phone);
    }

    // --- helpers ---------------------------------------------------------------------------

    private static RealmResource realm() {
        return admin.realm(REALM);
    }

    private static String createUser(String username, String phone, boolean enabled) {
        UserRepresentation user = new UserRepresentation();
        user.setUsername(username);
        user.setEnabled(enabled);
        user.setAttributes(Map.of("phone_number", List.of(phone)));
        try (var response = realm().users().create(user)) {
            assertEquals(201, response.getStatus(), "admin user creation");
            String path = response.getLocation().getPath();
            return path.substring(path.lastIndexOf('/') + 1);
        }
    }

    private static long sendsTo(String phone) {
        return keycloak.getLogs().lines().filter(l -> l.contains("[DEV SMS] to=" + phone + " ")).count();
    }

    /** The newest OTP the dev sender logged for this number. */
    private static String otpFor(String phone) throws InterruptedException {
        Pattern line = Pattern.compile("\\[DEV SMS] to=" + Pattern.quote(phone) + " text=(\\d{6}) ");
        for (int i = 0; i < 50; i++) {
            String last = null;
            Matcher m = line.matcher(keycloak.getLogs());
            while (m.find()) {
                last = m.group(1);
            }
            if (last != null) {
                return last;
            }
            Thread.sleep(100);
        }
        throw new AssertionError("no OTP logged for " + phone);
    }

    /** Removes the parts that differ per session (ids, state, masked number) before pages are compared. */
    private static String normalise(String html) {
        return html.replaceAll("tab_id=[\\w-]+", "tab_id=")
                .replaceAll("client_data=[\\w-]+", "client_data=")
                .replaceAll("action=\"[^\"]*\"", "action=\"\"")
                .replaceAll("href=\"[^\"]*\"", "href=\"\"")
                .replaceAll("\\+91 \\d{2}x{6}\\d{2}", "+91 MASKED")
                .replaceAll("data-wait=\"\\d+\"", "data-wait=\"\"")
                .replaceAll("\\(\\d+ s\\)", "( s)")
                // The challenge block depends on the IP's counters, not on the number (ADR-026).
                .replaceAll("(?s)<input type=\"hidden\" name=\"pow\".*?</noscript>\\s*<script>.*?</script>", "");
    }

    record Challenge(String value, int bits, boolean auto) {
    }

    record Page(String body, String formId, Map<String, String> actions, String location,
            Map<String, Challenge> challenges) {
        Challenge challenge(String form) {
            return challenges.get(form);
        }
    }

    /**
     * A minimal browser: own cookies, no automatic redirects, Authorization Code + PKCE. Keycloak
     * marks its cookies Secure; browsers still send them to http://localhost, but Java's
     * CookieManager does not, so this keeps a plain name=value jar.
     */
    private static final class Browser {
        private final Map<String, String> cookies = new LinkedHashMap<>();
        private final HttpClient http = HttpClient.newBuilder()
                .followRedirects(HttpClient.Redirect.NEVER)
                .connectTimeout(Duration.ofSeconds(10))
                .build();
        private final String verifier = randomUrlSafe(48);

        Page start() throws Exception {
            String challenge = Base64.getUrlEncoder().withoutPadding().encodeToString(
                    MessageDigest.getInstance("SHA-256").digest(verifier.getBytes(StandardCharsets.US_ASCII)));
            String url = keycloak.getAuthorizationEndpoint(REALM) + "?" + form(Map.of(
                    "client_id", CLIENT, "redirect_uri", REDIRECT, "response_type", "code", "scope", "openid",
                    "state", randomUrlSafe(16), "code_challenge", challenge, "code_challenge_method", "S256"));
            return page(send(HttpRequest.newBuilder(URI.create(url)).GET()));
        }

        Page submit(Page from, Map<String, String> fields) throws Exception {
            return submit(from, fields, from.formId());
        }

        /** Submits like a browser with JavaScript: solves the form's challenge, and once more if refused. */
        Page submit(Page from, Map<String, String> fields, String formId) throws Exception {
            Page page = submitRaw(from, solved(from, fields, formId), formId);
            Challenge refused = page.challenge(formId);
            if (refused != null && refused.auto()) {
                page = submitRaw(page, solved(page, fields, formId), formId);
            }
            return page;
        }

        private static Map<String, String> solved(Page page, Map<String, String> fields, String formId) {
            Challenge challenge = page.challenge(formId);
            if (challenge == null) {
                return fields;
            }
            Map<String, String> withPow = new LinkedHashMap<>(fields);
            withPow.put("pow", ProofOfWork.solve(challenge.value(), challenge.bits()));
            return withPow;
        }

        Page submitRaw(Page from, Map<String, String> fields) throws Exception {
            return submitRaw(from, fields, from.formId());
        }

        Page submitRaw(Page from, Map<String, String> fields, String formId) throws Exception {
            String action = from.actions().get(formId);
            assertNotNull(action, "form " + formId + " not on the page");
            return page(send(HttpRequest.newBuilder(URI.create(action))
                    .header("Content-Type", "application/x-www-form-urlencoded")
                    .POST(HttpRequest.BodyPublishers.ofString(form(fields)))));
        }

        private HttpResponse<String> send(HttpRequest.Builder request) throws Exception {
            if (!cookies.isEmpty()) {
                request.header("Cookie", cookies.entrySet().stream()
                        .map(e -> e.getKey() + "=" + e.getValue()).collect(Collectors.joining("; ")));
            }
            HttpResponse<String> response = http.send(request.build(), HttpResponse.BodyHandlers.ofString());
            for (String header : response.headers().allValues("Set-Cookie")) {
                String[] pair = header.split(";", 2)[0].split("=", 2);
                if (pair.length == 2) {
                    if (pair[1].isEmpty() || header.toLowerCase().contains("max-age=0")) {
                        cookies.remove(pair[0].strip());
                    } else {
                        cookies.put(pair[0].strip(), pair[1]);
                    }
                }
            }
            return response;
        }

        /** Expects a redirect to the app with a code, exchanges it and returns the ID token claims. */
        Map<String, Object> finish(Page page) throws Exception {
            assertNotNull(page.location(), "expected a redirect to the app, got a page: " + page.formId());
            assertTrue(page.location().startsWith(REDIRECT + "?"), "redirect to the app expected: " + page.location());
            String code = query(URI.create(page.location())).get("code");
            assertNotNull(code, "authorization code expected");
            HttpRequest request = HttpRequest.newBuilder(URI.create(keycloak.getTokenEndpoint(REALM)))
                    .header("Content-Type", "application/x-www-form-urlencoded")
                    .POST(HttpRequest.BodyPublishers.ofString(form(Map.of(
                            "grant_type", "authorization_code", "client_id", CLIENT, "code", code,
                            "redirect_uri", REDIRECT, "code_verifier", verifier))))
                    .build();
            HttpResponse<String> response = http.send(request, HttpResponse.BodyHandlers.ofString());
            assertEquals(200, response.statusCode(), response.body());
            Matcher idToken = Pattern.compile("\"id_token\"\\s*:\\s*\"([^\"]+)\"").matcher(response.body());
            assertTrue(idToken.find(), "id_token expected");
            String payload = new String(Base64.getUrlDecoder().decode(idToken.group(1).split("\\.")[1]),
                    StandardCharsets.UTF_8);
            Matcher sub = Pattern.compile("\"sub\"\\s*:\\s*\"([^\"]+)\"").matcher(payload);
            assertTrue(sub.find(), "sub claim expected");
            assertNotEquals("", sub.group(1));
            return Map.of("sub", sub.group(1));
        }

        private Page page(HttpResponse<String> response) {
            if (response.statusCode() == 302 || response.statusCode() == 303) {
                return new Page("", null, Map.of(), response.headers().firstValue("Location").orElseThrow(), Map.of());
            }
            assertEquals(200, response.statusCode(), "unexpected status, body: " + response.body());
            Map<String, String> actions = new LinkedHashMap<>();
            Matcher m = FORM_ACTION.matcher(response.body());
            while (m.find()) {
                actions.put(m.group(1), m.group(2).replace("&amp;", "&"));
            }
            String first = actions.isEmpty() ? null : actions.keySet().iterator().next();
            Map<String, Challenge> challenges = new LinkedHashMap<>();
            Matcher pow = POW.matcher(response.body());
            while (pow.find()) {
                challenges.put(pow.group(1), new Challenge(pow.group(2), Integer.parseInt(pow.group(3)),
                        Boolean.parseBoolean(pow.group(4))));
            }
            return new Page(response.body(), first, actions, null, challenges);
        }
    }

    private static Map<String, String> query(URI uri) {
        return java.util.Arrays.stream(uri.getRawQuery().split("&"))
                .map(p -> p.split("=", 2))
                .collect(Collectors.toMap(p -> p[0], p -> java.net.URLDecoder.decode(p[1], StandardCharsets.UTF_8)));
    }

    private static String form(Map<String, String> fields) {
        return fields.entrySet().stream()
                .map(e -> URLEncoder.encode(e.getKey(), StandardCharsets.UTF_8) + "="
                        + URLEncoder.encode(e.getValue(), StandardCharsets.UTF_8))
                .collect(Collectors.joining("&"));
    }

    private static String randomUrlSafe(int bytes) {
        byte[] buffer = new byte[bytes];
        new SecureRandom().nextBytes(buffer);
        return Base64.getUrlEncoder().withoutPadding().encodeToString(buffer);
    }
}
