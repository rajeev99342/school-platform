package com.acme.schoolplatform.integration.persistence;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.acme.schoolplatform.identity.domain.CurrentUserReadRepository;
import com.acme.schoolplatform.identity.domain.MembershipSummary;
import com.acme.schoolplatform.testsupport.TenantRows;
import com.acme.schoolplatform.testsupport.TenantRows.TestUser;
import io.quarkus.narayana.jta.QuarkusTransaction;
import io.quarkus.test.junit.QuarkusTest;
import jakarta.inject.Inject;
import java.sql.SQLException;
import java.util.List;
import java.util.Optional;
import java.util.function.Supplier;
import javax.sql.DataSource;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/**
 * M1-05: the production GET /me read ({@code PanacheCurrentUserReadRepository}) against the V1
 * schema: the caller's ACTIVE memberships of ACTIVE schools with raw role codes, sorted by school
 * name then id, never for a platform admin. Committed fixtures with generated ids, removed after
 * each test. Synthetic data only.
 */
@QuarkusTest
class MeMembershipQueryTest {

    @Inject
    CurrentUserReadRepository reads;

    @Inject
    DataSource dataSource;

    private TenantRows db;

    @BeforeEach
    void setUp() {
        db = new TenantRows(dataSource);
    }

    @AfterEach
    void tearDown() throws SQLException {
        db.cleanUp();
    }

    private static <T> T inTx(Supplier<T> read) {
        return QuarkusTransaction.requiringNew().call(read::get);
    }

    private List<MembershipSummary> memberships(TestUser user) {
        return inTx(() -> reads.activeMemberships(Long.valueOf(user.id())));
    }

    @Test
    void returnsActiveMembershipsOfActiveSchoolsSortedWithRawRoleCodes() throws SQLException {
        String zeta = db.school("ACTIVE", "Zeta Me School");
        String alpha1 = db.school("ACTIVE", "Alpha Me School");
        String alpha2 = db.school("ACTIVE", "Alpha Me School");
        String suspendedSchool = db.school("SUSPENDED", "Beta Me School");
        String closedSchool = db.school("CLOSED", "Beta Me School");
        TestUser user = db.user("ACTIVE");
        String mZeta = db.membership(zeta, user.id(), "ACTIVE", "TEACHER", "PARENT");
        String mAlpha2 = db.membership(alpha2, user.id(), "ACTIVE", "STUDENT");
        String mAlpha1 = db.membership(alpha1, user.id(), "ACTIVE");
        db.membership(suspendedSchool, user.id(), "ACTIVE", "SCHOOL_ADMIN");
        db.membership(closedSchool, user.id(), "ACTIVE", "SCHOOL_ADMIN");
        String other = db.school("ACTIVE", "Alpha Me School");
        db.membership(other, user.id(), "SUSPENDED", "TEACHER");
        String removed = db.school("ACTIVE", "Alpha Me School");
        db.membership(removed, user.id(), "REMOVED", "TEACHER");
        db.membership(zeta, db.user("ACTIVE").id(), "ACTIVE", "PRINCIPAL");

        assertEquals(List.of(
                new MembershipSummary(Long.valueOf(alpha1), Long.valueOf(mAlpha1), "Alpha Me School", List.of()),
                new MembershipSummary(Long.valueOf(alpha2), Long.valueOf(mAlpha2), "Alpha Me School",
                        List.of("STUDENT")),
                new MembershipSummary(Long.valueOf(zeta), Long.valueOf(mZeta), "Zeta Me School",
                        List.of("PARENT", "TEACHER"))),
                memberships(user));
    }

    @Test
    void userWithoutMembershipsGetsAnEmptyList() throws SQLException {
        assertEquals(List.of(), memberships(db.user("ACTIVE")));
        assertEquals(List.of(), inTx(() -> reads.activeMemberships(9_007_199_254_740_991L)));
    }

    @Test
    void platformAdminGetsNoMembershipsButTheStrayRowIsDetectable() throws SQLException {
        String school = db.school("ACTIVE");
        TestUser admin = db.user("ACTIVE");
        db.membership(school, admin.id(), "ACTIVE", "PRINCIPAL");
        assertTrue(inTx(() -> reads.hasActiveMembershipRow(Long.valueOf(admin.id()))));
        assertEquals(1, memberships(admin).size(), "fixture sanity before the admin row");

        db.platformAdmin(admin.id());

        assertEquals(List.of(), memberships(admin));
        assertTrue(inTx(() -> reads.hasActiveMembershipRow(Long.valueOf(admin.id()))));
    }

    @Test
    void activeMembershipRowIgnoresInactiveMemberships() throws SQLException {
        String school = db.school("ACTIVE");
        TestUser user = db.user("ACTIVE");
        db.membership(school, user.id(), "SUSPENDED", "TEACHER");
        assertFalse(inTx(() -> reads.hasActiveMembershipRow(Long.valueOf(user.id()))));
    }

    @Test
    void displayNameIsReadFromUsersOnly() throws SQLException {
        TestUser user = db.user("ACTIVE");
        Long id = Long.valueOf(user.id());
        assertEquals(Optional.empty(), inTx(() -> reads.displayName(id)));

        db.update("UPDATE users SET display_name = ? WHERE id = ?", "Synthetic Display Name", user.id());
        assertEquals(Optional.of("Synthetic Display Name"), inTx(() -> reads.displayName(id)));
        assertEquals(Optional.empty(), inTx(() -> reads.displayName(9_007_199_254_740_991L)));
    }
}
