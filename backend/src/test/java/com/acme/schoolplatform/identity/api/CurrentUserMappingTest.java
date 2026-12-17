package com.acme.schoolplatform.identity.api;

import static com.acme.schoolplatform.testsupport.UnauthenticatedResponses.assertUnauthenticated;
import static io.restassured.RestAssured.given;
import static org.hamcrest.Matchers.equalTo;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.acme.schoolplatform.testsupport.MutableClock;
import com.acme.schoolplatform.testsupport.PrincipalTestResource;
import com.acme.schoolplatform.testsupport.TestTokens;
import com.acme.schoolplatform.testsupport.UserRows;
import io.quarkus.test.common.http.TestHTTPResource;
import io.quarkus.test.junit.QuarkusMock;
import io.quarkus.test.junit.QuarkusTest;
import io.restassured.response.ExtractableResponse;
import io.restassured.response.Response;
import jakarta.inject.Inject;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Clock;
import java.time.Duration;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import javax.sql.DataSource;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/**
 * M1-02 end to end: every /api resource maps the token's (iss, sub) to exactly one global user,
 * provisioning it on first login, and rejects unusable subjects and inactive accounts.
 */
@QuarkusTest
class CurrentUserMappingTest {

    private static final String PATH = PrincipalTestResource.PATH;

    @Inject
    DataSource dataSource;

    @TestHTTPResource(PrincipalTestResource.PATH)
    URI principalUri;

    private UserRows rows;

    @BeforeEach
    void setUp() {
        rows = new UserRows(dataSource);
    }

    private static ExtractableResponse<Response> call(String token) {
        return given().header("Authorization", "Bearer " + token).when().get(PATH).then().extract();
    }

    // --- 1. first login provisions exactly one ACTIVE user; later logins reuse it ----------------

    @Test
    void firstLoginProvisionsOneActiveUserAndSecondLoginReusesIt() throws Exception {
        String subject = UserRows.uniqueSubject("first-login");
        String token = TestTokens.withSubject(subject);

        ExtractableResponse<Response> first = call(token);
        assertEquals(200, first.statusCode());
        String userId = first.asString();

        UserRows.Row row = rows.bySubject(subject).orElseThrow();
        assertEquals(userId, row.id());
        assertEquals("ACTIVE", row.status());
        assertEquals(TestTokens.ISSUER, row.issuer());
        assertNull(row.displayName(), "display_name is never copied from name/preferred_username");
        assertNotNull(row.lastLoginAt());
        assertEquals(0, row.version());

        ExtractableResponse<Response> second = call(TestTokens.withSubject(subject));
        assertEquals(200, second.statusCode());
        assertEquals(userId, second.asString());
        assertEquals(1, rows.countBySubject(subject));
    }

    @Test
    void existingUserIsResolvedNotDuplicated() throws Exception {
        String subject = UserRows.uniqueSubject("existing");
        String id = rows.insert(subject, "ACTIVE", null);

        assertEquals(id, call(TestTokens.withSubject(subject)).asString());
        assertEquals(1, rows.countBySubject(subject));
        assertNotNull(rows.byId(id).orElseThrow().lastLoginAt(), "first recorded login sets last_login_at");
    }

    // --- 2. subjects are case-sensitive and issuer-scoped --------------------------------------

    @Test
    void caseDifferingSubjectsAreDistinctUsers() throws Exception {
        String lower = UserRows.uniqueSubject("case-subject");
        String upper = lower.toUpperCase();

        String lowerId = call(TestTokens.withSubject(lower)).asString();
        String upperId = call(TestTokens.withSubject(upper)).asString();

        assertNotEquals(lowerId, upperId);
        assertEquals(1, rows.countBySubject(lower));
        assertEquals(1, rows.countBySubject(upper));
    }

    @Test
    void sameSubjectUnderAnotherIssuerIsADifferentUser() throws Exception {
        // The OIDC layer pins one issuer, so the other issuer's user exists only as a fixture row.
        String subject = UserRows.uniqueSubject("cross-issuer");
        String foreignId = rows.insert("https://other-issuer.example.test/realms/school-platform", subject,
                "ACTIVE", null);

        String resolved = call(TestTokens.withSubject(subject)).asString();

        assertNotEquals(foreignId, resolved);
        assertEquals(1, rows.countBySubject(subject), "a separate user for the pinned issuer");
    }

    // --- 3. unusable subjects: the generic OIDC 401, and no row ---------------------------------

    @Test
    void unusableSubjectsGetTheGenericUnauthorizedResponseAndNoRow() throws Exception {
        String expired = TestTokens.expired(UserRows.uniqueSubject("expired"));
        ExtractableResponse<Response> reference = call(expired);
        assertUnauthenticated(reference, expired);

        long before = rows.countAll();
        List<String> tokens = new ArrayList<>();
        tokens.add(TestTokens.withoutSubject());
        tokens.add(TestTokens.withSubject(""));
        tokens.add(TestTokens.withNumericSubject(1234567));
        String base = UserRows.uniqueSubject("bad");
        for (String subject : List.of(" " + base, base + " ", base + "\t", base + "\n", base + "é",
                base + "\u007f", "x".repeat(256))) {
            tokens.add(TestTokens.withSubject(subject));
        }

        for (String token : tokens) {
            ExtractableResponse<Response> response = call(token);
            assertUnauthenticated(response, token);
            assertEquals(reference.header("WWW-Authenticate"), response.header("WWW-Authenticate"));
            assertEquals(reference.asString(), response.asString(), "no body revealing the reason");
            assertEquals(reference.contentType(), response.contentType());
        }
        assertEquals(before, rows.countAll(), "no user row for any rejected subject");
        assertEquals(0, rows.countBySubject(base));
    }

    @Test
    void subjectOfExactly255CharactersIsAccepted() throws Exception {
        String prefix = UserRows.uniqueSubject("max");
        String subject = prefix + "x".repeat(255 - prefix.length());
        assertEquals(255, subject.length());

        assertEquals(200, call(TestTokens.withSubject(subject)).statusCode());
        assertEquals(1, rows.countBySubject(subject));
    }

    @Test
    void trailingSpaceNeverResolvesToThePaddedEqualSubject() throws Exception {
        // users.oidc_subject is ascii_bin (PAD SPACE): 'abc ' = 'abc' in SQL comparisons.
        String subject = UserRows.uniqueSubject("pad");
        String existingId = rows.insert(subject, "ACTIVE", null);

        String token = TestTokens.withSubject(subject + " ");
        ExtractableResponse<Response> response = call(token);

        assertUnauthenticated(response, token);
        assertTrue(!response.asString().contains(existingId));
        assertNull(rows.byId(existingId).orElseThrow().lastLoginAt(), "the existing user was not resolved");
    }

    // --- 4. inactive accounts -------------------------------------------------------------------

    @Test
    void lockedUserGetsAccountInactiveProblemAndLastLoginIsUnchanged() throws Exception {
        assertInactive("LOCKED");
    }

    @Test
    void disabledUserGetsTheSameAccountInactiveProblem() throws Exception {
        assertInactive("DISABLED");
    }

    private void assertInactive(String status) throws Exception {
        String subject = UserRows.uniqueSubject("inactive");
        Instant lastLogin = Instant.parse("2026-01-01T08:00:00.123456Z");
        String id = rows.insert(subject, status, lastLogin);

        given().header("Authorization", "Bearer " + TestTokens.withSubject(subject))
                .when().get(PATH)
                .then()
                .statusCode(403)
                .contentType("application/problem+json")
                .body("status", equalTo(403))
                .body("code", equalTo("ACCOUNT_INACTIVE"))
                .body("title", equalTo("Forbidden"))
                .body("type", equalTo("about:blank"));

        UserRows.Row row = rows.byId(id).orElseThrow();
        assertEquals(lastLogin, row.lastLoginAt());
        assertEquals(status, row.status());
        assertEquals(1, rows.countBySubject(subject));
    }

    @Test
    void unlockTakesEffectOnTheNextRequestWithTheSameToken() throws Exception {
        String subject = UserRows.uniqueSubject("unlock");
        String id = rows.insert(subject, "LOCKED", null);
        String token = TestTokens.withSubject(subject);

        assertEquals(403, call(token).statusCode());
        rows.setStatus(id, "ACTIVE");
        ExtractableResponse<Response> afterUnlock = call(token);
        assertEquals(200, afterUnlock.statusCode());
        assertEquals(id, afterUnlock.asString());

        rows.setStatus(id, "DISABLED");
        assertEquals(403, call(token).statusCode(), "no cross-request status cache");
    }

    // --- 5. last_login_at throttling ------------------------------------------------------------

    @Test
    void lastLoginIsWrittenAtMostEveryFifteenMinutesWithoutBumpingVersion() throws Exception {
        Instant start = Instant.now().truncatedTo(ChronoUnit.MICROS);
        MutableClock clock = new MutableClock(start);
        QuarkusMock.installMockForType(clock, Clock.class);
        String subject = UserRows.uniqueSubject("throttle");
        String token = TestTokens.withSubject(subject);

        String id = call(token).asString();
        UserRows.Row provisioned = rows.byId(id).orElseThrow();
        assertEquals(start, provisioned.lastLoginAt());

        clock.advance(Duration.ofMinutes(14));
        assertEquals(200, call(token).statusCode());
        UserRows.Row at14 = rows.byId(id).orElseThrow();
        assertEquals(start, at14.lastLoginAt(), "no write within 15 minutes");

        clock.advance(Duration.ofMinutes(2));
        assertEquals(200, call(token).statusCode());
        UserRows.Row at16 = rows.byId(id).orElseThrow();
        assertEquals(start.plus(Duration.ofMinutes(16)), at16.lastLoginAt());
        assertEquals(provisioned.version(), at16.version(), "version is not bumped");
        assertEquals(provisioned.updatedAt(), at16.updatedAt(), "a login is not a record change");
        assertEquals("ACTIVE", at16.status());
    }

    // --- 6. concurrent first logins -------------------------------------------------------------

    @Test
    void concurrentFirstLoginsCreateExactlyOneUser() throws Exception {
        int parallel = 10;
        String subject = UserRows.uniqueSubject("concurrent");
        String token = TestTokens.withSubject(subject);
        HttpClient client = HttpClient.newHttpClient();
        HttpRequest request = HttpRequest.newBuilder(principalUri)
                .header("Authorization", "Bearer " + token).GET().build();
        CountDownLatch ready = new CountDownLatch(parallel);
        CountDownLatch go = new CountDownLatch(1);
        ExecutorService pool = Executors.newFixedThreadPool(parallel);
        try {
            List<Future<HttpResponse<String>>> futures = new ArrayList<>();
            for (int i = 0; i < parallel; i++) {
                futures.add(pool.submit(() -> {
                    ready.countDown();
                    go.await();
                    return client.send(request, HttpResponse.BodyHandlers.ofString());
                }));
            }
            assertTrue(ready.await(10, TimeUnit.SECONDS));
            go.countDown();
            Set<String> ids = new HashSet<>();
            for (Future<HttpResponse<String>> future : futures) {
                HttpResponse<String> response = future.get(60, TimeUnit.SECONDS);
                assertEquals(200, response.statusCode(), "no 500 on a concurrent first login");
                ids.add(response.body());
            }
            assertEquals(1, ids.size(), "every request resolved to the same user");
            assertEquals(1, rows.countBySubject(subject));
            assertEquals(ids.iterator().next(), rows.bySubject(subject).orElseThrow().id());
        } finally {
            pool.shutdownNow();
        }
    }

    // --- 9. the filter is limited to /api -------------------------------------------------------

    @Test
    void operationalEndpointsAreNotSubjectToUserMapping() throws Exception {
        long before = rows.countAll();
        // A token with an unusable subject would be rejected on /api; /q/health ignores it.
        given().header("Authorization", "Bearer " + TestTokens.withSubject("bad subject"))
                .when().get("/q/health").then().statusCode(200);
        String subject = UserRows.uniqueSubject("health");
        given().header("Authorization", "Bearer " + TestTokens.withSubject(subject))
                .when().get("/q/health").then().statusCode(200);
        assertEquals(0, rows.countBySubject(subject), "no provisioning outside /api");
        assertEquals(before, rows.countAll());
    }

    @Test
    void unauthenticatedApiRequestIsStillRejectedByTheDenyByDefaultPolicy() throws Exception {
        assertUnauthenticated(given().when().get(PATH).then().extract(), null);
    }
}
