package com.acme.schoolplatform.identity.domain;

import static com.acme.schoolplatform.identity.domain.RoleAssignmentPolicy.Action.APPROVE_JOIN_REQUEST;
import static com.acme.schoolplatform.identity.domain.RoleAssignmentPolicy.Action.GRANT_EXISTING;
import static com.acme.schoolplatform.identity.domain.RoleAssignmentPolicy.Action.GRANT_NEW_STAFF;
import static com.acme.schoolplatform.identity.domain.RoleAssignmentPolicy.Action.REVOKE;
import static com.acme.schoolplatform.identity.domain.RoleAssignmentPolicy.Action.SUSPEND_OR_REMOVE_MEMBERSHIP;
import static com.acme.schoolplatform.identity.domain.RoleCode.NON_TEACHING_STAFF;
import static com.acme.schoolplatform.identity.domain.RoleCode.PARENT;
import static com.acme.schoolplatform.identity.domain.RoleCode.PRINCIPAL;
import static com.acme.schoolplatform.identity.domain.RoleCode.SCHOOL_ADMIN;
import static com.acme.schoolplatform.identity.domain.RoleCode.STUDENT;
import static com.acme.schoolplatform.identity.domain.RoleCode.TEACHER;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.acme.schoolplatform.identity.domain.RoleAssignmentPolicy.Action;
import com.acme.schoolplatform.identity.domain.RoleAssignmentPolicy.Actor;
import com.acme.schoolplatform.identity.domain.RoleAssignmentPolicy.Decision;
import com.acme.schoolplatform.identity.domain.RoleAssignmentPolicy.Reason;
import com.acme.schoolplatform.identity.domain.RoleAssignmentPolicy.Target;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.EnumSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.Stream;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.Arguments;
import org.junit.jupiter.params.provider.MethodSource;
import org.junit.jupiter.params.provider.ValueSource;

/** M1-03: role-assignment policy (ADR-017, Q-ONB-6, Q-ROLE-1, Q-ROLE-2). Pure unit tests. */
class RoleAssignmentPolicyTest {

    private static final Long SCHOOL_A = 5000001000001L;
    private static final Long SCHOOL_B = 5000001000002L;
    private static final Long ACTOR_MEMBERSHIP = 5000003000001L;
    private static final Long TARGET_MEMBERSHIP = 5000003000002L;
    private static final int PLENTY_OF_LEADERS = 5;

    /** Actor kinds of the exhaustive matrix; null role set = Platform Admin. */
    private static final Map<String, Set<RoleCode>> ACTORS = new LinkedHashMap<>();

    static {
        ACTORS.put("PLATFORM_ADMIN", null);
        ACTORS.put("NO_ROLES", EnumSet.noneOf(RoleCode.class));
        for (RoleCode role : RoleCode.values()) {
            ACTORS.put(role.name(), EnumSet.of(role));
        }
        ACTORS.put("TEACHER+PARENT", EnumSet.of(TEACHER, PARENT));
        ACTORS.put("PRINCIPAL+TEACHER", EnumSet.of(PRINCIPAL, TEACHER));
        ACTORS.put("SCHOOL_ADMIN+TEACHER", EnumSet.of(SCHOOL_ADMIN, TEACHER));
    }

    private static final List<Set<RoleCode>> TARGET_ROLE_SETS = List.of(
            EnumSet.noneOf(RoleCode.class), EnumSet.of(TEACHER), EnumSet.of(NON_TEACHING_STAFF), EnumSet.of(STUDENT),
            EnumSet.of(PARENT), EnumSet.of(SCHOOL_ADMIN), EnumSet.of(PRINCIPAL), EnumSet.of(TEACHER, PARENT),
            EnumSet.of(PRINCIPAL, SCHOOL_ADMIN), EnumSet.of(SCHOOL_ADMIN, TEACHER));

    /**
     * The written rules as a literal table: "ACTOR ROLE-HOLDING|ACTION|ROLE" for a plain target in the
     * same school with plenty of leaders. Single-role actors only; combined actors get the union.
     */
    private static final Set<String> ALLOWED = Set.of(
            // Platform Admin: leaders and staff; never students/parents (Q-ONB-1).
            "PA|GRANT_NEW_STAFF|PRINCIPAL", "PA|GRANT_NEW_STAFF|SCHOOL_ADMIN", "PA|GRANT_NEW_STAFF|TEACHER",
            "PA|GRANT_NEW_STAFF|NON_TEACHING_STAFF", "PA|GRANT_EXISTING|PRINCIPAL", "PA|GRANT_EXISTING|SCHOOL_ADMIN",
            "PA|GRANT_EXISTING|TEACHER", "PA|GRANT_EXISTING|NON_TEACHING_STAFF", "PA|REVOKE|PRINCIPAL",
            "PA|REVOKE|SCHOOL_ADMIN", "PA|REVOKE|TEACHER", "PA|REVOKE|NON_TEACHING_STAFF",
            // PRINCIPAL: SCHOOL_ADMIN and below (Q-ROLE-1).
            "PRINCIPAL|GRANT_NEW_STAFF|SCHOOL_ADMIN", "PRINCIPAL|GRANT_NEW_STAFF|TEACHER",
            "PRINCIPAL|GRANT_NEW_STAFF|NON_TEACHING_STAFF", "PRINCIPAL|GRANT_EXISTING|SCHOOL_ADMIN",
            "PRINCIPAL|GRANT_EXISTING|TEACHER", "PRINCIPAL|GRANT_EXISTING|NON_TEACHING_STAFF",
            "PRINCIPAL|GRANT_EXISTING|STUDENT", "PRINCIPAL|APPROVE_JOIN_REQUEST|STUDENT",
            "PRINCIPAL|REVOKE|SCHOOL_ADMIN", "PRINCIPAL|REVOKE|TEACHER", "PRINCIPAL|REVOKE|NON_TEACHING_STAFF",
            "PRINCIPAL|REVOKE|STUDENT", "PRINCIPAL|REVOKE|PARENT",
            // SCHOOL_ADMIN: staff, students; never leaders.
            "SCHOOL_ADMIN|GRANT_NEW_STAFF|TEACHER", "SCHOOL_ADMIN|GRANT_NEW_STAFF|NON_TEACHING_STAFF",
            "SCHOOL_ADMIN|GRANT_EXISTING|TEACHER", "SCHOOL_ADMIN|GRANT_EXISTING|NON_TEACHING_STAFF",
            "SCHOOL_ADMIN|GRANT_EXISTING|STUDENT", "SCHOOL_ADMIN|APPROVE_JOIN_REQUEST|STUDENT",
            "SCHOOL_ADMIN|REVOKE|TEACHER", "SCHOOL_ADMIN|REVOKE|NON_TEACHING_STAFF", "SCHOOL_ADMIN|REVOKE|STUDENT",
            "SCHOOL_ADMIN|REVOKE|PARENT",
            // TEACHER: new staff only (Q-ONB-6) and join requests; never revokes or suspends.
            "TEACHER|GRANT_NEW_STAFF|TEACHER", "TEACHER|GRANT_NEW_STAFF|NON_TEACHING_STAFF",
            "TEACHER|APPROVE_JOIN_REQUEST|STUDENT");

    private static boolean allowedByTable(Set<RoleCode> actorRoles, Action action, RoleCode role) {
        if (actorRoles == null) {
            return ALLOWED.contains("PA|" + action + "|" + role);
        }
        return actorRoles.stream().anyMatch(r -> ALLOWED.contains(r + "|" + action + "|" + role));
    }

    /** Suspend/remove: Platform Admin anyone; PRINCIPAL anyone but a PRINCIPAL; SCHOOL_ADMIN non-leaders. */
    private static boolean suspendAllowedByTable(Set<RoleCode> actorRoles, Set<RoleCode> targetRoles) {
        if (actorRoles == null) {
            return true;
        }
        if (actorRoles.contains(PRINCIPAL)) {
            return !targetRoles.contains(PRINCIPAL);
        }
        if (actorRoles.contains(SCHOOL_ADMIN)) {
            return !targetRoles.contains(PRINCIPAL) && !targetRoles.contains(SCHOOL_ADMIN);
        }
        return false;
    }

    /** Only the Platform Admin touches a PRINCIPAL; only Platform Admin or PRINCIPAL a SCHOOL_ADMIN. */
    private static boolean targetProtectionOk(Set<RoleCode> actorRoles, Set<RoleCode> targetRoles) {
        if (actorRoles == null) {
            return true;
        }
        if (targetRoles.contains(PRINCIPAL)) {
            return false;
        }
        return !targetRoles.contains(SCHOOL_ADMIN) || actorRoles.contains(PRINCIPAL);
    }

    private static Actor actor(Set<RoleCode> roles, Long schoolId) {
        return roles == null ? Actor.platformAdmin(schoolId) : Actor.member(ACTOR_MEMBERSHIP, schoolId, roles);
    }

    private static Target target(Set<RoleCode> roles) {
        return new Target(TARGET_MEMBERSHIP, SCHOOL_A, roles, MembershipStatus.ACTIVE, false);
    }

    @Test
    void exhaustiveMatrixMatchesTheWrittenRules() {
        List<String> failures = new ArrayList<>();
        int cases = 0;
        List<RoleCode> rolesOrNone = new ArrayList<>(Arrays.asList(RoleCode.values()));
        for (Map.Entry<String, Set<RoleCode>> actorKind : ACTORS.entrySet()) {
            Set<RoleCode> actorRoles = actorKind.getValue();
            for (Action action : Action.values()) {
                List<RoleCode> roles = action == SUSPEND_OR_REMOVE_MEMBERSHIP ? Arrays.asList((RoleCode) null)
                        : rolesOrNone;
                for (Set<RoleCode> targetRoles : TARGET_ROLE_SETS) {
                    for (RoleCode role : roles) {
                        for (boolean sameSchool : new boolean[] {true, false}) {
                            for (boolean self : new boolean[] {false, true}) {
                                if (self && actorRoles == null) {
                                    continue; // a Platform Admin has no membership
                                }
                                for (boolean targetIsPlatformAdmin : new boolean[] {false, true}) {
                                    cases++;
                                    boolean expected = expected(actorRoles, action, targetRoles, role, sameSchool,
                                            self, targetIsPlatformAdmin);
                                    Actor actor = actor(actorRoles, sameSchool ? SCHOOL_A : SCHOOL_B);
                                    Target target = new Target(self ? ACTOR_MEMBERSHIP : TARGET_MEMBERSHIP, SCHOOL_A,
                                            targetRoles, MembershipStatus.ACTIVE, targetIsPlatformAdmin);
                                    Decision decision = RoleAssignmentPolicy.decide(actor, action, target, role,
                                            PLENTY_OF_LEADERS);
                                    if (decision.allowed() != expected
                                            || decision.allowed() != (decision.reason() == Reason.ALLOWED)) {
                                        failures.add(actorKind.getKey() + " " + action + " " + role + " on "
                                                + targetRoles + " sameSchool=" + sameSchool + " self=" + self
                                                + " targetPA=" + targetIsPlatformAdmin + " -> " + decision);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        assertTrue(cases > 10_000, "matrix too small: " + cases);
        assertTrue(failures.isEmpty(), failures.size() + " mismatches, first: "
                + failures.subList(0, Math.min(20, failures.size())));
    }

    private static boolean expected(Set<RoleCode> actorRoles, Action action, Set<RoleCode> targetRoles,
            RoleCode role, boolean sameSchool, boolean self, boolean targetIsPlatformAdmin) {
        if (!sameSchool || self) {
            return false;
        }
        boolean grant = action == GRANT_NEW_STAFF || action == GRANT_EXISTING || action == APPROVE_JOIN_REQUEST;
        if (grant && targetIsPlatformAdmin) {
            return false;
        }
        if (action == GRANT_NEW_STAFF && !targetRoles.isEmpty()) {
            return false;
        }
        if (action == SUSPEND_OR_REMOVE_MEMBERSHIP) {
            return suspendAllowedByTable(actorRoles, targetRoles);
        }
        return allowedByTable(actorRoles, action, role) && targetProtectionOk(actorRoles, targetRoles);
    }

    // --- named rules, with reasons -------------------------------------------------------------

    static Stream<Arguments> namedRules() {
        Actor pa = Actor.platformAdmin(SCHOOL_A);
        Actor principal = Actor.member(ACTOR_MEMBERSHIP, SCHOOL_A, Set.of(PRINCIPAL));
        Actor schoolAdmin = Actor.member(ACTOR_MEMBERSHIP, SCHOOL_A, Set.of(SCHOOL_ADMIN));
        Actor teacher = Actor.member(ACTOR_MEMBERSHIP, SCHOOL_A, Set.of(TEACHER));
        Actor teacherParent = Actor.member(ACTOR_MEMBERSHIP, SCHOOL_A, Set.of(TEACHER, PARENT));
        Actor nts = Actor.member(ACTOR_MEMBERSHIP, SCHOOL_A, Set.of(NON_TEACHING_STAFF));
        Target fresh = target(Set.of());
        return Stream.of(
                // Q-ROLE-1: PRINCIPAL only by the Platform Admin.
                Arguments.of("PA grants PRINCIPAL", pa, GRANT_NEW_STAFF, fresh, PRINCIPAL, Reason.ALLOWED),
                Arguments.of("PRINCIPAL grants PRINCIPAL", principal, GRANT_EXISTING, target(Set.of(TEACHER)),
                        PRINCIPAL, Reason.ACTOR_NOT_AUTHORISED),
                Arguments.of("SCHOOL_ADMIN grants PRINCIPAL", schoolAdmin, GRANT_NEW_STAFF, fresh, PRINCIPAL,
                        Reason.ACTOR_NOT_AUTHORISED),
                Arguments.of("PRINCIPAL grants SCHOOL_ADMIN", principal, GRANT_EXISTING, target(Set.of(TEACHER)),
                        SCHOOL_ADMIN, Reason.ALLOWED),
                Arguments.of("SCHOOL_ADMIN grants SCHOOL_ADMIN", schoolAdmin, GRANT_EXISTING,
                        target(Set.of(TEACHER)), SCHOOL_ADMIN, Reason.ACTOR_NOT_AUTHORISED),
                Arguments.of("TEACHER grants SCHOOL_ADMIN on new staff", teacher, GRANT_NEW_STAFF, fresh,
                        SCHOOL_ADMIN, Reason.ACTOR_NOT_AUTHORISED),
                // Q-ONB-6: teachers add staff, only on new memberships.
                Arguments.of("TEACHER adds a teacher", teacher, GRANT_NEW_STAFF, fresh, TEACHER, Reason.ALLOWED),
                Arguments.of("TEACHER adds non-teaching staff", teacher, GRANT_NEW_STAFF, fresh, NON_TEACHING_STAFF,
                        Reason.ALLOWED),
                Arguments.of("TEACHER grants on an existing membership", teacher, GRANT_EXISTING,
                        target(Set.of(STUDENT)), TEACHER, Reason.ACTOR_NOT_AUTHORISED),
                Arguments.of("GRANT_NEW_STAFF on a membership with roles", teacher, GRANT_NEW_STAFF,
                        target(Set.of(PARENT)), TEACHER, Reason.NOT_A_NEW_MEMBERSHIP),
                Arguments.of("TEACHER revokes a teacher", teacher, REVOKE, target(Set.of(TEACHER)), TEACHER,
                        Reason.ACTOR_NOT_AUTHORISED),
                Arguments.of("TEACHER suspends a student", teacher, SUSPEND_OR_REMOVE_MEMBERSHIP,
                        target(Set.of(STUDENT)), null, Reason.ACTOR_NOT_AUTHORISED),
                Arguments.of("TEACHER+PARENT acts as teacher only", teacherParent, GRANT_EXISTING,
                        target(Set.of(TEACHER)), STUDENT, Reason.ACTOR_NOT_AUTHORISED),
                Arguments.of("NON_TEACHING_STAFF adds staff", nts, GRANT_NEW_STAFF, fresh, TEACHER,
                        Reason.ACTOR_NOT_AUTHORISED),
                // STUDENT
                Arguments.of("TEACHER approves a join request", teacher, APPROVE_JOIN_REQUEST, fresh, STUDENT,
                        Reason.ALLOWED),
                Arguments.of("TEACHER grants STUDENT directly", teacher, GRANT_EXISTING, fresh, STUDENT,
                        Reason.ACTOR_NOT_AUTHORISED),
                Arguments.of("PA grants STUDENT", pa, GRANT_EXISTING, fresh, STUDENT, Reason.ACTOR_NOT_AUTHORISED),
                Arguments.of("PA approves a join request", pa, APPROVE_JOIN_REQUEST, fresh, STUDENT,
                        Reason.ACTOR_NOT_AUTHORISED),
                Arguments.of("STUDENT as new staff", principal, GRANT_NEW_STAFF, fresh, STUDENT,
                        Reason.ACTION_NOT_ALLOWED_FOR_ROLE),
                Arguments.of("join request granting TEACHER", principal, APPROVE_JOIN_REQUEST, fresh, TEACHER,
                        Reason.ACTION_NOT_ALLOWED_FOR_ROLE),
                // PARENT: acceptance flow only.
                Arguments.of("PA grants PARENT", pa, GRANT_EXISTING, fresh, PARENT, Reason.ROLE_NOT_GRANTABLE),
                Arguments.of("PRINCIPAL grants PARENT", principal, GRANT_EXISTING, fresh, PARENT,
                        Reason.ROLE_NOT_GRANTABLE),
                Arguments.of("SCHOOL_ADMIN revokes PARENT", schoolAdmin, REVOKE, target(Set.of(PARENT)), PARENT,
                        Reason.ALLOWED),
                Arguments.of("PA revokes PARENT", pa, REVOKE, target(Set.of(PARENT)), PARENT,
                        Reason.ACTOR_NOT_AUTHORISED),
                // Leader-target protection.
                Arguments.of("SCHOOL_ADMIN revokes TEACHER from a SCHOOL_ADMIN", schoolAdmin, REVOKE,
                        target(Set.of(SCHOOL_ADMIN, TEACHER)), TEACHER, Reason.TARGET_HOLDS_LEADER_ROLE),
                Arguments.of("PRINCIPAL suspends a PRINCIPAL", principal, SUSPEND_OR_REMOVE_MEMBERSHIP,
                        target(Set.of(PRINCIPAL)), null, Reason.TARGET_HOLDS_LEADER_ROLE),
                Arguments.of("PRINCIPAL suspends a SCHOOL_ADMIN", principal, SUSPEND_OR_REMOVE_MEMBERSHIP,
                        target(Set.of(SCHOOL_ADMIN)), null, Reason.ALLOWED),
                Arguments.of("SCHOOL_ADMIN suspends a SCHOOL_ADMIN", schoolAdmin, SUSPEND_OR_REMOVE_MEMBERSHIP,
                        target(Set.of(SCHOOL_ADMIN)), null, Reason.TARGET_HOLDS_LEADER_ROLE),
                Arguments.of("SCHOOL_ADMIN suspends a parent", schoolAdmin, SUSPEND_OR_REMOVE_MEMBERSHIP,
                        target(Set.of(PARENT)), null, Reason.ALLOWED),
                Arguments.of("PA suspends a PRINCIPAL", pa, SUSPEND_OR_REMOVE_MEMBERSHIP, target(Set.of(PRINCIPAL)),
                        null, Reason.ALLOWED),
                Arguments.of("PRINCIPAL revokes PRINCIPAL", principal, REVOKE, target(Set.of(PRINCIPAL)),
                        PRINCIPAL, Reason.ACTOR_NOT_AUTHORISED));
    }

    @ParameterizedTest(name = "{0}")
    @MethodSource("namedRules")
    void namedRule(String name, Actor actor, Action action, Target target, RoleCode role, Reason expected) {
        Decision decision = RoleAssignmentPolicy.decide(actor, action, target, role, PLENTY_OF_LEADERS);
        assertEquals(expected, decision.reason(), name);
        assertEquals(expected == Reason.ALLOWED, decision.allowed(), name);
    }

    @Test
    void nobodyChangesTheirOwnMembership() {
        Actor principal = Actor.member(ACTOR_MEMBERSHIP, SCHOOL_A, Set.of(PRINCIPAL));
        Target self = new Target(ACTOR_MEMBERSHIP, SCHOOL_A, Set.of(PRINCIPAL), MembershipStatus.ACTIVE, false);
        for (Action action : Action.values()) {
            assertEquals(Reason.SELF_CHANGE,
                    RoleAssignmentPolicy.decide(principal, action, self, SCHOOL_ADMIN, PLENTY_OF_LEADERS).reason());
        }
    }

    @Test
    void crossSchoolIsDeniedEvenForThePlatformAdmin() {
        Target inA = target(Set.of(TEACHER));
        for (Actor actor : List.of(Actor.platformAdmin(SCHOOL_B), Actor.member(ACTOR_MEMBERSHIP, SCHOOL_B,
                Set.of(PRINCIPAL)))) {
            for (Action action : Action.values()) {
                assertEquals(Reason.CROSS_SCHOOL,
                        RoleAssignmentPolicy.decide(actor, action, inA, TEACHER, PLENTY_OF_LEADERS).reason());
            }
        }
    }

    @Test
    void platformAdminUsersAreRefusedEverySchoolRole() {
        // Q-ROLE-2
        Target platformAdminUser = new Target(TARGET_MEMBERSHIP, SCHOOL_A, Set.of(), MembershipStatus.ACTIVE, true);
        for (RoleCode role : RoleCode.values()) {
            for (Action grant : List.of(GRANT_NEW_STAFF, GRANT_EXISTING, APPROVE_JOIN_REQUEST)) {
                assertEquals(Reason.TARGET_IS_PLATFORM_ADMIN, RoleAssignmentPolicy.decide(
                        Actor.platformAdmin(SCHOOL_A), grant, platformAdminUser, role, PLENTY_OF_LEADERS).reason());
            }
        }
    }

    @ParameterizedTest
    @ValueSource(strings = {"PLATFORM_SUPER_ADMIN", "teacher", "TEACHER ", "", "LIBRARIAN"})
    void unknownRoleCodesAreDenied(String code) {
        for (Action action : List.of(GRANT_NEW_STAFF, GRANT_EXISTING, REVOKE, APPROVE_JOIN_REQUEST)) {
            assertEquals(Reason.UNKNOWN_ROLE, RoleAssignmentPolicy.decide(Actor.platformAdmin(SCHOOL_A), action,
                    target(Set.of()), code, PLENTY_OF_LEADERS).reason());
        }
        assertEquals(Reason.UNKNOWN_ROLE, RoleAssignmentPolicy.decide(Actor.platformAdmin(SCHOOL_A), REVOKE,
                target(Set.of()), (String) null, PLENTY_OF_LEADERS).reason());
    }

    // --- last ACTIVE PRINCIPAL/SCHOOL_ADMIN -----------------------------------------------------

    @Test
    void lastLeaderCannotLoseTheRoleOrBeSuspended() {
        Actor pa = Actor.platformAdmin(SCHOOL_A);
        Actor principal = Actor.member(ACTOR_MEMBERSHIP, SCHOOL_A, Set.of(PRINCIPAL));
        assertEquals(Reason.LAST_SCHOOL_LEADER,
                RoleAssignmentPolicy.decide(pa, REVOKE, target(Set.of(PRINCIPAL)), PRINCIPAL, 1).reason());
        assertEquals(Reason.LAST_SCHOOL_LEADER,
                RoleAssignmentPolicy.decide(pa, SUSPEND_OR_REMOVE_MEMBERSHIP, target(Set.of(SCHOOL_ADMIN)),
                        (RoleCode) null, 1).reason());
        assertEquals(Reason.LAST_SCHOOL_LEADER,
                RoleAssignmentPolicy.decide(pa, REVOKE, target(Set.of(SCHOOL_ADMIN, TEACHER)), SCHOOL_ADMIN, 1)
                        .reason());
        // Inconsistent count (0) never lets the change through either.
        assertEquals(Reason.LAST_SCHOOL_LEADER,
                RoleAssignmentPolicy.decide(pa, REVOKE, target(Set.of(PRINCIPAL)), PRINCIPAL, 0).reason());
        // A PRINCIPAL removing the only SCHOOL_ADMIN while themselves counted as a leader is fine.
        assertEquals(Reason.ALLOWED,
                RoleAssignmentPolicy.decide(principal, REVOKE, target(Set.of(SCHOOL_ADMIN)), SCHOOL_ADMIN, 2)
                        .reason());
    }

    @Test
    void changesThatKeepALeaderAreAllowed() {
        Actor pa = Actor.platformAdmin(SCHOOL_A);
        // Still SCHOOL_ADMIN after losing PRINCIPAL.
        assertEquals(Reason.ALLOWED, RoleAssignmentPolicy.decide(pa, REVOKE, target(Set.of(PRINCIPAL, SCHOOL_ADMIN)),
                PRINCIPAL, 1).reason());
        // Revoking a non-leader role from the last leader.
        assertEquals(Reason.ALLOWED, RoleAssignmentPolicy.decide(pa, REVOKE, target(Set.of(SCHOOL_ADMIN, TEACHER)),
                TEACHER, 1).reason());
        // Another leader exists.
        assertEquals(Reason.ALLOWED,
                RoleAssignmentPolicy.decide(pa, SUSPEND_OR_REMOVE_MEMBERSHIP, target(Set.of(PRINCIPAL)),
                        (RoleCode) null, 2).reason());
        // A suspended leader is not counted, so removing them never drops the ACTIVE count.
        Target suspended = new Target(TARGET_MEMBERSHIP, SCHOOL_A, Set.of(PRINCIPAL), MembershipStatus.SUSPENDED,
                false);
        assertEquals(Reason.ALLOWED, RoleAssignmentPolicy.decide(pa, REVOKE, suspended, PRINCIPAL, 1).reason());
        assertEquals(Reason.ALLOWED,
                RoleAssignmentPolicy.decide(pa, SUSPEND_OR_REMOVE_MEMBERSHIP, suspended, (RoleCode) null, 1)
                        .reason());
    }

    @Test
    void actorInvariantsAreEnforced() {
        assertThrows(IllegalArgumentException.class,
                () -> new Actor(true, Set.of(PRINCIPAL), null, SCHOOL_A));
        assertThrows(IllegalArgumentException.class,
                () -> new Actor(true, Set.of(), ACTOR_MEMBERSHIP, SCHOOL_A));
        assertThrows(NullPointerException.class, () -> new Actor(false, Set.of(TEACHER), null, SCHOOL_A));
    }
}
