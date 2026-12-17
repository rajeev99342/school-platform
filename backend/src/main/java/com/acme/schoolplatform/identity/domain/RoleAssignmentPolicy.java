package com.acme.schoolplatform.identity.domain;

import java.util.Collections;
import java.util.EnumSet;
import java.util.Objects;
import java.util.Set;

/**
 * Pure role-assignment rule (ADR-017, Q-ONB-6, Q-ROLE-1, Q-ROLE-2). Decides whether an actor may
 * grant or revoke a role, approve a join request, or suspend/remove a membership. It reads nothing
 * and writes nothing: M2-03 use cases load the inputs under a school-row lock, call
 * {@link #decide}, then apply the change and audit it.
 *
 * <p>Rules, checked in this order (the first failing rule gives the reason):
 * <ol>
 *   <li>Actor and target must be in the same school ({@link Reason#CROSS_SCHOOL}).</li>
 *   <li>Nobody changes their own membership ({@link Reason#SELF_CHANGE}).</li>
 *   <li>No role is granted to a platform-admin user ({@link Reason#TARGET_IS_PLATFORM_ADMIN}).</li>
 *   <li>Role must be a known school role; {@code PARENT} is never granted by an actor, only through
 *       the acceptance flow ({@link Reason#UNKNOWN_ROLE}, {@link Reason#ROLE_NOT_GRANTABLE}).</li>
 *   <li>{@code GRANT_NEW_STAFF} only applies to a membership with no roles yet
 *       ({@link Reason#NOT_A_NEW_MEMBERSHIP}).</li>
 *   <li>The actor must be allowed this action for this role ({@link Reason#ACTOR_NOT_AUTHORISED},
 *       {@link Reason#ACTION_NOT_ALLOWED_FOR_ROLE}).</li>
 *   <li>A target holding {@code PRINCIPAL} is touched only by the Platform Admin; a target holding
 *       {@code SCHOOL_ADMIN} only by the Platform Admin or a {@code PRINCIPAL}
 *       ({@link Reason#TARGET_HOLDS_LEADER_ROLE}).</li>
 *   <li>No revoke, suspension or removal may leave the school without an ACTIVE {@code PRINCIPAL}
 *       or {@code SCHOOL_ADMIN} ({@link Reason#LAST_SCHOOL_LEADER}).</li>
 * </ol>
 *
 * <p>An allowed {@code APPROVE_JOIN_REQUEST} by a {@code TEACHER} still needs the M2 object check
 * (class teacher of the requested section).
 */
public final class RoleAssignmentPolicy {

    public enum Action {
        /** Grant a role while creating a new staff membership (the only grant a TEACHER may make). */
        GRANT_NEW_STAFF,
        /** Grant a role on an existing membership. */
        GRANT_EXISTING,
        REVOKE,
        /** Grant STUDENT by approving a join request. */
        APPROVE_JOIN_REQUEST,
        SUSPEND_OR_REMOVE_MEMBERSHIP;

        boolean isGrant() {
            return this == GRANT_NEW_STAFF || this == GRANT_EXISTING || this == APPROVE_JOIN_REQUEST;
        }
    }

    public enum Reason {
        ALLOWED,
        CROSS_SCHOOL,
        SELF_CHANGE,
        TARGET_IS_PLATFORM_ADMIN,
        UNKNOWN_ROLE,
        ROLE_NOT_GRANTABLE,
        NOT_A_NEW_MEMBERSHIP,
        ACTION_NOT_ALLOWED_FOR_ROLE,
        ACTOR_NOT_AUTHORISED,
        TARGET_HOLDS_LEADER_ROLE,
        LAST_SCHOOL_LEADER
    }

    /**
     * The acting user in the school. A Platform Admin has no membership and no school roles
     * (Q-ROLE-2); any other actor is identified by their ACTIVE membership and its roles.
     */
    public record Actor(boolean platformAdmin, Set<RoleCode> roles, Long membershipId, Long schoolId) {

        public Actor {
            Objects.requireNonNull(schoolId, "schoolId");
            roles = roles == null || roles.isEmpty() ? Set.of() : Collections.unmodifiableSet(EnumSet.copyOf(roles));
            if (platformAdmin && (!roles.isEmpty() || membershipId != null)) {
                throw new IllegalArgumentException("A platform admin acts without school roles or membership");
            }
            if (!platformAdmin) {
                Objects.requireNonNull(membershipId, "membershipId");
            }
        }

        public static Actor platformAdmin(Long schoolId) {
            return new Actor(true, Set.of(), null, schoolId);
        }

        public static Actor member(Long membershipId, Long schoolId, Set<RoleCode> roles) {
            return new Actor(false, roles, membershipId, schoolId);
        }

        boolean holds(RoleCode role) {
            return roles.contains(role);
        }

        boolean isPrincipalOrSchoolAdmin() {
            return holds(RoleCode.PRINCIPAL) || holds(RoleCode.SCHOOL_ADMIN);
        }
    }

    /** The membership being changed, with its current roles and status. */
    public record Target(Long membershipId, Long schoolId, Set<RoleCode> roles, MembershipStatus status,
            boolean platformAdminUser) {

        public Target {
            Objects.requireNonNull(membershipId, "membershipId");
            Objects.requireNonNull(schoolId, "schoolId");
            Objects.requireNonNull(status, "status");
            roles = roles == null || roles.isEmpty() ? Set.of() : Collections.unmodifiableSet(EnumSet.copyOf(roles));
        }

        boolean isLeader() {
            return roles.contains(RoleCode.PRINCIPAL) || roles.contains(RoleCode.SCHOOL_ADMIN);
        }
    }

    public record Decision(boolean allowed, Reason reason) {

        static final Decision ALLOW = new Decision(true, Reason.ALLOWED);

        static Decision deny(Reason reason) {
            return new Decision(false, reason);
        }
    }

    private RoleAssignmentPolicy() {
    }

    /**
     * Variant for a raw role code (for example from a request): an unknown code, including
     * {@code PLATFORM_SUPER_ADMIN}, is denied with {@link Reason#UNKNOWN_ROLE}.
     */
    public static Decision decide(Actor actor, Action action, Target target, String roleCode,
            int activeLeaderCount) {
        if (action != Action.SUSPEND_OR_REMOVE_MEMBERSHIP && RoleCode.fromCode(roleCode).isEmpty()) {
            return Decision.deny(Reason.UNKNOWN_ROLE);
        }
        return decide(actor, action, target, RoleCode.fromCode(roleCode).orElse(null), activeLeaderCount);
    }

    /**
     * @param role              the role to grant or revoke; ignored (may be null) for
     *                          {@link Action#SUSPEND_OR_REMOVE_MEMBERSHIP}
     * @param activeLeaderCount ACTIVE memberships of the school currently holding PRINCIPAL or
     *                          SCHOOL_ADMIN, read under the school-row lock
     */
    public static Decision decide(Actor actor, Action action, Target target, RoleCode role, int activeLeaderCount) {
        Objects.requireNonNull(actor, "actor");
        Objects.requireNonNull(action, "action");
        Objects.requireNonNull(target, "target");

        if (!actor.schoolId().equals(target.schoolId())) {
            return Decision.deny(Reason.CROSS_SCHOOL);
        }
        if (actor.membershipId() != null && actor.membershipId().equals(target.membershipId())) {
            return Decision.deny(Reason.SELF_CHANGE);
        }
        if (action.isGrant() && target.platformAdminUser()) {
            return Decision.deny(Reason.TARGET_IS_PLATFORM_ADMIN);
        }
        if (action != Action.SUSPEND_OR_REMOVE_MEMBERSHIP) {
            if (role == null) {
                return Decision.deny(Reason.UNKNOWN_ROLE);
            }
            if (action.isGrant() && role == RoleCode.PARENT) {
                return Decision.deny(Reason.ROLE_NOT_GRANTABLE);
            }
        }
        if (action == Action.GRANT_NEW_STAFF && !target.roles().isEmpty()) {
            return Decision.deny(Reason.NOT_A_NEW_MEMBERSHIP);
        }

        Reason actorRule = switch (action) {
            case GRANT_NEW_STAFF, GRANT_EXISTING, APPROVE_JOIN_REQUEST -> grantRule(actor, action, role);
            case REVOKE -> revokeRule(actor, role);
            case SUSPEND_OR_REMOVE_MEMBERSHIP ->
                    actor.platformAdmin() || actor.isPrincipalOrSchoolAdmin() ? Reason.ALLOWED
                            : Reason.ACTOR_NOT_AUTHORISED;
        };
        if (actorRule != Reason.ALLOWED) {
            return Decision.deny(actorRule);
        }

        if (!mayTouch(actor, target)) {
            return Decision.deny(Reason.TARGET_HOLDS_LEADER_ROLE);
        }
        if (wouldRemoveLastLeader(action, target, role, activeLeaderCount)) {
            return Decision.deny(Reason.LAST_SCHOOL_LEADER);
        }
        return Decision.ALLOW;
    }

    private static Reason grantRule(Actor actor, Action action, RoleCode role) {
        boolean pa = actor.platformAdmin();
        boolean principal = actor.holds(RoleCode.PRINCIPAL);
        boolean schoolAdmin = actor.holds(RoleCode.SCHOOL_ADMIN);
        boolean teacher = actor.holds(RoleCode.TEACHER);
        boolean staffGrant = action == Action.GRANT_NEW_STAFF || action == Action.GRANT_EXISTING;
        return switch (role) {
            case PRINCIPAL -> !staffGrant ? Reason.ACTION_NOT_ALLOWED_FOR_ROLE
                    : pa ? Reason.ALLOWED : Reason.ACTOR_NOT_AUTHORISED;
            case SCHOOL_ADMIN -> !staffGrant ? Reason.ACTION_NOT_ALLOWED_FOR_ROLE
                    : pa || principal ? Reason.ALLOWED : Reason.ACTOR_NOT_AUTHORISED;
            case TEACHER, NON_TEACHING_STAFF -> {
                if (!staffGrant) {
                    yield Reason.ACTION_NOT_ALLOWED_FOR_ROLE;
                }
                if (pa || principal || schoolAdmin) {
                    yield Reason.ALLOWED;
                }
                // Q-ONB-6: a teacher may add staff, but never change an existing membership.
                yield teacher && action == Action.GRANT_NEW_STAFF ? Reason.ALLOWED : Reason.ACTOR_NOT_AUTHORISED;
            }
            case STUDENT -> switch (action) {
                case APPROVE_JOIN_REQUEST -> principal || schoolAdmin || teacher ? Reason.ALLOWED
                        : Reason.ACTOR_NOT_AUTHORISED;
                case GRANT_EXISTING -> principal || schoolAdmin ? Reason.ALLOWED : Reason.ACTOR_NOT_AUTHORISED;
                default -> Reason.ACTION_NOT_ALLOWED_FOR_ROLE;
            };
            case PARENT -> Reason.ROLE_NOT_GRANTABLE;
        };
    }

    private static Reason revokeRule(Actor actor, RoleCode role) {
        boolean pa = actor.platformAdmin();
        boolean principal = actor.holds(RoleCode.PRINCIPAL);
        boolean schoolAdmin = actor.holds(RoleCode.SCHOOL_ADMIN);
        boolean allowed = switch (role) {
            case PRINCIPAL -> pa;
            case SCHOOL_ADMIN -> pa || principal;
            case TEACHER, NON_TEACHING_STAFF -> pa || principal || schoolAdmin;
            // Student and guardian memberships are school business; the Platform Admin has no
            // student/guardian access (Q-ONB-1).
            case STUDENT, PARENT -> principal || schoolAdmin;
        };
        return allowed ? Reason.ALLOWED : Reason.ACTOR_NOT_AUTHORISED;
    }

    private static boolean mayTouch(Actor actor, Target target) {
        if (actor.platformAdmin()) {
            return true;
        }
        if (target.roles().contains(RoleCode.PRINCIPAL)) {
            return false;
        }
        if (target.roles().contains(RoleCode.SCHOOL_ADMIN)) {
            return actor.holds(RoleCode.PRINCIPAL);
        }
        return true;
    }

    private static boolean wouldRemoveLastLeader(Action action, Target target, RoleCode role,
            int activeLeaderCount) {
        if (!target.status().isActive() || !target.isLeader()) {
            return false;
        }
        boolean leaderAfter = switch (action) {
            case SUSPEND_OR_REMOVE_MEMBERSHIP -> false;
            case REVOKE -> target.roles().stream().anyMatch(r -> r != role && r.isSchoolLeader());
            default -> true;
        };
        return !leaderAfter && activeLeaderCount <= 1;
    }
}
