package com.acme.schoolplatform.integration.persistence;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.acme.schoolplatform.identity.domain.RoleCode;
import com.acme.schoolplatform.identity.domain.RolePermissions;
import com.acme.schoolplatform.shared.auth.Permission;
import com.acme.schoolplatform.shared.auth.PlatformAccess;
import com.acme.schoolplatform.shared.auth.PlatformAccessResolver;
import com.acme.schoolplatform.shared.auth.PlatformPermission;
import com.acme.schoolplatform.shared.auth.SchoolAccess;
import com.acme.schoolplatform.shared.auth.SchoolAccessResolver;
import io.quarkus.test.junit.QuarkusTest;
import jakarta.inject.Inject;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.EnumSet;
import java.util.List;
import java.util.Optional;
import java.util.concurrent.atomic.AtomicLong;
import javax.sql.DataSource;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/**
 * M1-03: {@link SchoolAccessResolver} and {@link PlatformAccessResolver} against Dev Services MySQL.
 * The resolver reads in its own transaction, so fixtures are committed (autocommit) with random ids
 * and deleted again after each test. Synthetic data only.
 */
@QuarkusTest
class SchoolAccessResolverTest {

    @Inject
    SchoolAccessResolver resolver;

    @Inject
    PlatformAccessResolver platformResolver;

    @Inject
    DataSource dataSource;

    private Connection connection;
    private SqlFixtures db;
    private static final AtomicLong SEQ = new AtomicLong();

    private final List<String> schools = new ArrayList<>();
    private final List<String> users = new ArrayList<>();

    @BeforeEach
    void open() throws SQLException {
        connection = dataSource.getConnection();
        connection.setAutoCommit(true);
        db = new SqlFixtures(connection);
    }

    @AfterEach
    void cleanUp() throws SQLException {
        try {
            for (String school : schools) {
                db.update("DELETE FROM membership_roles WHERE school_id = ?", school);
                db.update("DELETE FROM school_memberships WHERE school_id = ?", school);
            }
            for (String user : users) {
                db.update("DELETE FROM platform_admins WHERE user_id = ?", user);
                db.update("DELETE FROM users WHERE id = ?", user);
            }
            for (String school : schools) {
                db.update("DELETE FROM schools WHERE id = ?", school);
            }
        } finally {
            connection.close();
        }
    }

    private String school(String status) throws SQLException {
        String id = db.newSchool("T-RSA-" + SEQ.incrementAndGet() + "-" + System.nanoTime(), status);
        schools.add(id);
        return id;
    }

    private String user() throws SQLException {
        String id = db.newUser("resolver-" + System.nanoTime() + "-" + SEQ.incrementAndGet());
        users.add(id);
        return id;
    }

    private String member(String schoolId, String userId, String status, String... roles) throws SQLException {
        String id = db.newMembership(schoolId, userId, status);
        for (String role : roles) {
            db.role(schoolId, id, role);
        }
        return id;
    }

    @Test
    void teacherAndParentRolesAreUnited() throws SQLException {
        String school = school("ACTIVE");
        String user = user();
        String membership = member(school, user, "ACTIVE", "TEACHER", "PARENT");

        SchoolAccess access = resolver.resolve(user, school).orElseThrow();

        assertEquals(Long.valueOf(school), access.schoolId());
        assertEquals(Long.valueOf(membership), access.membershipId());
        assertEquals(Long.valueOf(user), access.userId());
        assertEquals(RolePermissions.union(List.of(RoleCode.TEACHER, RoleCode.PARENT)), access.permissions());
        assertTrue(access.has(Permission.ATTENDANCE_MARK_ASSIGNED));
        assertTrue(access.has(Permission.LINKED_CHILD_READ));
        assertFalse(access.has(Permission.STUDENT_READ_ALL));
    }

    @Test
    void nonTeachingStaffIsAcceptedEndToEnd() throws SQLException {
        String school = school("ACTIVE");
        String user = user();
        member(school, user, "ACTIVE", "NON_TEACHING_STAFF");

        SchoolAccess access = resolver.resolve(user, school).orElseThrow();

        assertEquals(EnumSet.of(Permission.SCHOOL_PROFILE_READ, Permission.NOTIFICATION_READ_OWN),
                access.permissions());
    }

    @ParameterizedTest
    @ValueSource(strings = {"SUSPENDED", "REMOVED"})
    void inactiveMembershipHasNoAccess(String status) throws SQLException {
        String school = school("ACTIVE");
        String user = user();
        member(school, user, status, "SCHOOL_ADMIN");

        assertTrue(resolver.resolve(user, school).isEmpty());
    }

    @ParameterizedTest
    @ValueSource(strings = {"SUSPENDED", "CLOSED"})
    void inactiveSchoolGivesNoAccess(String status) throws SQLException {
        String school = school(status);
        String user = user();
        member(school, user, "ACTIVE", "PRINCIPAL");

        assertTrue(resolver.resolve(user, school).isEmpty());
    }

    @Test
    void memberOfOneSchoolHasNoAccessToAnother() throws SQLException {
        String schoolA = school("ACTIVE");
        String schoolB = school("ACTIVE");
        String user = user();
        member(schoolA, user, "ACTIVE", "SCHOOL_ADMIN");
        member(schoolB, user(), "ACTIVE", "SCHOOL_ADMIN");

        assertTrue(resolver.resolve(user, schoolA).isPresent());
        assertTrue(resolver.resolve(user, schoolB).isEmpty(), "cross-school access");
    }

    @Test
    void unknownSchoolLooksTheSameAsNotAMember() throws SQLException {
        String school = school("ACTIVE");
        String user = user();
        member(school, user(), "ACTIVE", "TEACHER");

        Optional<SchoolAccess> unknownSchool = resolver.resolve(user, "9007199254740991");
        Optional<SchoolAccess> notAMember = resolver.resolve(user, school);
        assertEquals(Optional.empty(), unknownSchool);
        assertEquals(unknownSchool, notAMember);
    }

    @Test
    void malformedIdsGiveNoAccess() throws SQLException {
        String school = school("ACTIVE");
        String user = user();
        member(school, user, "ACTIVE", "TEACHER");

        for (String bad : new String[] {null, "", "   ", "not-a-number", "0" + school, "-" + school, "+" + school,
                school + " ", " " + school, school + ".0", "9007199254740992", "' OR '1'='1"}) {
            assertTrue(resolver.resolve(user, bad).isEmpty(), "schoolId " + bad);
            assertTrue(resolver.resolve(bad, school).isEmpty(), "userId " + bad);
        }
        assertTrue(resolver.resolve(user, school).isPresent(), "fixture sanity");
    }

    @Test
    void membershipWithoutRolesHasNoAccess() throws SQLException {
        String school = school("ACTIVE");
        String user = user();
        member(school, user, "ACTIVE");

        assertTrue(resolver.resolve(user, school).isEmpty());
    }

    @Test
    void statusAndRoleChangesTakeEffectOnTheNextCall() throws SQLException {
        String school = school("ACTIVE");
        String user = user();
        String membership = member(school, user, "ACTIVE", "TEACHER");
        assertTrue(resolver.resolve(user, school).isPresent());

        db.update("UPDATE school_memberships SET status = 'SUSPENDED' WHERE id = ?", membership);
        assertTrue(resolver.resolve(user, school).isEmpty(), "membership suspension not seen");

        db.update("UPDATE school_memberships SET status = 'ACTIVE' WHERE id = ?", membership);
        db.role(school, membership, "SCHOOL_ADMIN");
        assertTrue(resolver.resolve(user, school).orElseThrow().has(Permission.STUDENT_READ_ALL));

        db.update("UPDATE schools SET status = 'SUSPENDED' WHERE id = ?", school);
        assertTrue(resolver.resolve(user, school).isEmpty(), "school suspension not seen");
    }

    @Test
    void platformAdminWithoutMembershipHasPlatformButNoSchoolAccess() throws SQLException {
        String school = school("ACTIVE");
        String admin = user();
        db.update("INSERT INTO platform_admins (user_id) VALUES (?)", admin);

        assertTrue(resolver.resolve(admin, school).isEmpty());
        PlatformAccess platform = platformResolver.resolve(admin).orElseThrow();
        assertEquals(EnumSet.allOf(PlatformPermission.class), platform.permissions());
    }

    @Test
    void platformAdminNeverGetsSchoolAccessEvenWithAMembership() throws SQLException {
        // Q-ROLE-2: the database does not prevent this row combination; the resolver must.
        String school = school("ACTIVE");
        String admin = user();
        db.update("INSERT INTO platform_admins (user_id) VALUES (?)", admin);
        member(school, admin, "ACTIVE", "PRINCIPAL");

        assertTrue(resolver.resolve(admin, school).isEmpty());
    }

    @Test
    void ordinaryUsersAndMalformedIdsAreNotPlatformAdmins() throws SQLException {
        String school = school("ACTIVE");
        String user = user();
        member(school, user, "ACTIVE", "PRINCIPAL");

        assertTrue(platformResolver.resolve(user).isEmpty());
        assertTrue(platformResolver.resolve(null).isEmpty());
        assertTrue(platformResolver.resolve("not-a-number").isEmpty());
    }
}
