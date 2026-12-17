package com.acme.schoolplatform.integration.persistence;

import static com.acme.schoolplatform.integration.persistence.SqlFixtures.CHECK_VIOLATION;
import static com.acme.schoolplatform.integration.persistence.SqlFixtures.DUPLICATE_KEY;
import static com.acme.schoolplatform.integration.persistence.SqlFixtures.FOREIGN_KEY_VIOLATION;
import static com.acme.schoolplatform.integration.persistence.SqlFixtures.ISSUER;
import static org.junit.jupiter.api.Assertions.assertEquals;

import io.quarkus.test.junit.QuarkusTest;
import jakarta.inject.Inject;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import javax.sql.DataSource;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** M1-07/M1-03: V1-V3 constraints enforce identity uniqueness, tenant-consistent FKs and status/role code lists. */
@QuarkusTest
class IdentitySchemaConstraintsTest {

    private static final String SCHOOL_A = "1000001000001";
    private static final String SCHOOL_B = "1000001000002";
    private static final String USER_1 = "1000002000001";
    private static final String USER_2 = "1000002000002";
    private static final String MEMBER_1A = "1000003000001";
    private static final String MEMBER_2B = "1000003000002";
    private static final String UNKNOWN = "1000006000999";
    private static final String AUDIT_INSERT =
            "INSERT INTO audit_events (id, school_id, actor_user_id, acting_for_type, acting_for_id,"
            + " action_code, outcome, entity_type) VALUES (?, ?, ?, ?, ?, 'TEST_ACTION', ?, 'TEST')";

    @Inject
    DataSource dataSource;

    private Connection connection;
    private SqlFixtures db;

    @BeforeEach
    void openTransaction() throws SQLException {
        connection = dataSource.getConnection();
        connection.setAutoCommit(false);
        db = new SqlFixtures(connection);
        db.school(SCHOOL_A, "T-CONSTRAINTS-A", "ACTIVE");
        db.school(SCHOOL_B, "T-CONSTRAINTS-B", "ACTIVE");
        db.user(USER_1, "subject-1");
        db.user(USER_2, "subject-2");
        db.membership(MEMBER_1A, SCHOOL_A, USER_1, "ACTIVE");
        db.membership(MEMBER_2B, SCHOOL_B, USER_2, "ACTIVE");
    }

    @AfterEach
    void rollback() throws SQLException {
        connection.rollback();
        connection.close();
    }

    // --- users -------------------------------------------------------------------------------

    @Test
    void duplicateIssuerAndSubjectIsRejected() {
        db.assertSqlError(DUPLICATE_KEY, "INSERT INTO users (id, oidc_issuer, oidc_subject) VALUES (?, ?, ?)",
                UNKNOWN, ISSUER, "subject-1");
    }

    @Test
    void subjectsDifferingOnlyInCaseAreDistinctIdentities() throws SQLException {
        assertEquals(1, db.update("INSERT INTO users (id, oidc_issuer, oidc_subject) VALUES (?, ?, ?)",
                UNKNOWN, ISSUER, "SUBJECT-1"));
    }

    @Test
    void sameSubjectFromAnotherIssuerIsADistinctIdentity() throws SQLException {
        assertEquals(1, db.update("INSERT INTO users (id, oidc_issuer, oidc_subject) VALUES (?, ?, ?)",
                UNKNOWN, "https://other-issuer.example.test/realms/x", "subject-1"));
    }

    @Test
    void invitedUserStatusIsRejected() {
        db.assertSqlError(CHECK_VIOLATION,
                "INSERT INTO users (id, oidc_issuer, oidc_subject, status) VALUES (?, ?, ?, 'INVITED')",
                UNKNOWN, ISSUER, "subject-invited");
    }

    @Test
    void usersTableHasNoEmailOrPhoneColumns() throws SQLException {
        try (PreparedStatement statement = connection.prepareStatement(
                "SELECT COUNT(*) FROM information_schema.columns WHERE table_schema = DATABASE()"
                + " AND table_name = 'users' AND (column_name LIKE '%email%' OR column_name LIKE '%phone%')");
                ResultSet rs = statement.executeQuery()) {
            rs.next();
            assertEquals(0, rs.getInt(1));
        }
    }

    // --- schools -----------------------------------------------------------------------------

    @Test
    void schoolCodeIsUniqueCaseInsensitively() {
        db.assertSqlError(DUPLICATE_KEY, "INSERT INTO schools (id, code, name) VALUES (?, ?, 'Dup')",
                UNKNOWN, "t-constraints-a");
    }

    @Test
    void unknownSchoolStatusIsRejected() {
        db.assertSqlError(CHECK_VIOLATION, "INSERT INTO schools (id, code, name, status) VALUES (?, ?, 'X', 'DELETED')",
                UNKNOWN, "T-BAD-STATUS");
    }

    // --- memberships and roles ---------------------------------------------------------------

    @Test
    void duplicateMembershipIsRejected() {
        db.assertSqlError(DUPLICATE_KEY,
                "INSERT INTO school_memberships (id, school_id, user_id) VALUES (?, ?, ?)", UNKNOWN, SCHOOL_A, USER_1);
    }

    @Test
    void membershipForUnknownUserIsRejected() {
        db.assertSqlError(FOREIGN_KEY_VIOLATION,
                "INSERT INTO school_memberships (id, school_id, user_id) VALUES (?, ?, ?)", UNKNOWN, SCHOOL_A, UNKNOWN);
    }

    @Test
    void invitedMembershipStatusIsRejected() {
        db.assertSqlError(CHECK_VIOLATION,
                "INSERT INTO school_memberships (id, school_id, user_id, status) VALUES (?, ?, ?, 'INVITED')",
                UNKNOWN, SCHOOL_A, USER_2);
    }

    @Test
    void roleForMembershipOfAnotherSchoolIsRejected() {
        db.assertSqlError(FOREIGN_KEY_VIOLATION,
                "INSERT INTO membership_roles (school_id, membership_id, role_code) VALUES (?, ?, 'TEACHER')",
                SCHOOL_B, MEMBER_1A);
    }

    @Test
    void roleAssignerFromAnotherSchoolIsRejected() {
        db.assertSqlError(FOREIGN_KEY_VIOLATION,
                "INSERT INTO membership_roles (school_id, membership_id, role_code, assigned_by_membership_id)"
                + " VALUES (?, ?, 'TEACHER', ?)", SCHOOL_A, MEMBER_1A, MEMBER_2B);
    }

    @Test
    void platformSuperAdminIsNeverASchoolRole() {
        db.assertSqlError(CHECK_VIOLATION,
                "INSERT INTO membership_roles (school_id, membership_id, role_code) VALUES (?, ?, 'PLATFORM_SUPER_ADMIN')",
                SCHOOL_A, MEMBER_1A);
    }

    @ParameterizedTest
    @ValueSource(strings = {"SCHOOL_ADMIN", "PRINCIPAL", "TEACHER", "NON_TEACHING_STAFF", "STUDENT", "PARENT"})
    // V3 (ADR-017): all six catalogue v1 role codes are accepted.
    void everyCatalogueRoleCodeIsAccepted(String roleCode) throws SQLException {
        assertEquals(1, db.update(
                "INSERT INTO membership_roles (school_id, membership_id, role_code) VALUES (?, ?, ?)",
                SCHOOL_A, MEMBER_1A, roleCode));
    }

    @ParameterizedTest
    @ValueSource(strings = {"TEACHER ", "teacher", "Teacher", "PLATFORM_SUPER_ADMIN", "", "NON_TEACHING_STAFF "})
    // V3: byte-exact comparison, so PAD SPACE and case variants are rejected as well.
    void roleCodeVariantsAreRejected(String roleCode) {
        db.assertSqlError(CHECK_VIOLATION,
                "INSERT INTO membership_roles (school_id, membership_id, role_code) VALUES (?, ?, ?)",
                SCHOOL_A, MEMBER_1A, roleCode);
    }

    @Test
    void duplicateRoleIsRejectedButSeveralRolesAreAllowed() throws SQLException {
        db.role(SCHOOL_A, MEMBER_1A, "TEACHER");
        db.role(SCHOOL_A, MEMBER_1A, "PARENT");
        db.assertSqlError(DUPLICATE_KEY,
                "INSERT INTO membership_roles (school_id, membership_id, role_code) VALUES (?, ?, 'TEACHER')",
                SCHOOL_A, MEMBER_1A);
    }

    @Test
    void platformAdminForUnknownUserIsRejected() {
        db.assertSqlError(FOREIGN_KEY_VIOLATION, "INSERT INTO platform_admins (user_id) VALUES (?)", UNKNOWN);
    }

    // --- audit_events ------------------------------------------------------------------------

    @Test
    void platformLevelAuditEventWithoutSchoolIsAccepted() throws SQLException {
        assertEquals(1, db.update(AUDIT_INSERT, "1000005000001", null, USER_1, null, null, "SUCCESS"));
    }

    @Test
    void auditEventForUnknownSchoolIsRejected() {
        db.assertSqlError(FOREIGN_KEY_VIOLATION, AUDIT_INSERT,
                "1000005000002", UNKNOWN, USER_1, null, null, "SUCCESS");
    }

    @Test
    void unknownAuditOutcomeIsRejected() {
        db.assertSqlError(CHECK_VIOLATION, AUDIT_INSERT,
                "1000005000003", SCHOOL_A, USER_1, null, null, "MAYBE");
    }

    @Test
    void actingForAStudentRequiresASchool() {
        db.assertSqlError(CHECK_VIOLATION, AUDIT_INSERT,
                "1000005000004", null, USER_1, "STUDENT", UNKNOWN, "SUCCESS");
    }

    @Test
    void actingForTypeWithoutIdIsRejected() {
        db.assertSqlError(CHECK_VIOLATION, AUDIT_INSERT,
                "1000005000005", SCHOOL_A, USER_1, "STUDENT", null, "SUCCESS");
    }

    @Test
    // Fixed forward by V2 (V1's CHECK evaluated to NULL for this row and MySQL accepted it).
    void actingForIdWithoutTypeIsRejected() {
        db.assertSqlError(CHECK_VIOLATION, AUDIT_INSERT,
                "1000005000006", SCHOOL_A, USER_1, null, UNKNOWN, "SUCCESS");
    }

    @Test
    void actingForAStudentRequiresAnActor() {
        db.assertSqlError(CHECK_VIOLATION, AUDIT_INSERT,
                "1000005000008", SCHOOL_A, null, "STUDENT", UNKNOWN, "SUCCESS");
    }

    @Test
    void actingForTypeOtherThanStudentIsRejected() {
        db.assertSqlError(CHECK_VIOLATION, AUDIT_INSERT,
                "1000005000009", SCHOOL_A, USER_1, "GUARDIAN", UNKNOWN, "SUCCESS");
    }

    @Test
    void validActingForStudentIsAccepted() throws SQLException {
        assertEquals(1, db.update(AUDIT_INSERT,
                "1000005000007", SCHOOL_A, USER_1, "STUDENT", UNKNOWN, "SUCCESS"));
    }
}
