import 'package:flutter/foundation.dart';

import 'role_navigation.dart';
import 'routes.dart';

enum SessionPhase { restoring, signedOut, signedIn }

enum MePhase { loading, ready, accountInactive, failed }

/// Everything the guards look at, taken from the providers.
@immutable
class GuardSnapshot {
  const GuardSnapshot({
    required this.session,
    this.me = MePhase.loading,
    this.platformAdmin = false,
    this.membershipCount = 0,
    this.activeSchoolId,
    this.activeRole,
    this.explicitSignOut = false,
  });

  final SessionPhase session;
  final MePhase me;
  final bool platformAdmin;
  final int membershipCount;
  final int? activeSchoolId;
  final String? activeRole;

  /// Signed out by the user (not expiry): nothing is remembered.
  final bool explicitSignOut;
}

/// Where the user must be, ignoring the current location: the ADR-022
/// precedence. Null means "any allowed school page" (see [redirectFor]).
String? _requiredGate(GuardSnapshot s) {
  switch (s.session) {
    case SessionPhase.restoring:
      return AppRoutes.splash;
    case SessionPhase.signedOut:
      return AppRoutes.signIn;
    case SessionPhase.signedIn:
      break;
  }
  switch (s.me) {
    case MePhase.loading:
      return AppRoutes.splash;
    case MePhase.accountInactive:
      return AppRoutes.accountBlocked;
    case MePhase.failed:
      return AppRoutes.error;
    case MePhase.ready:
      break;
  }
  if (s.platformAdmin) {
    return AppRoutes.platform;
  }
  if (s.membershipCount == 0) {
    return AppRoutes.noSchoolAccess;
  }
  if (s.activeSchoolId == null) {
    return AppRoutes.selectSchool;
  }
  if (roleHome(s.activeRole) == null) {
    return AppRoutes.notAvailable;
  }
  return null;
}

/// Whether [path] may be shown to a user with an active school and role.
bool _allowedInSchool(String path, GuardSnapshot s) {
  final String home = roleHome(s.activeRole)!;
  if (path == home || AppRoutes.pagesOf(home).contains(path)) {
    return true;
  }
  return path == AppRoutes.selectSchool && s.membershipCount > 1;
}

/// The pure redirect function of the router (ADR-022). Returns the location
/// to go to, or null to stay on [location]. [pending] is a location saved
/// before sign-in; it is honoured only if it is valid and the guards allow
/// it. UX only: the backend authorizes every request.
String? redirectFor(Uri location, GuardSnapshot s, {String? pending}) {
  final String path = location.path;
  final String? gate = _requiredGate(s);
  if (gate != null) {
    return path == gate ? null : gate;
  }
  if (_allowedInSchool(path, s) && !AppRoutes.gates.contains(path)) {
    return null;
  }
  final String? saved = sanitizePendingLocation(pending);
  if (saved != null && _allowedInSchool(Uri.parse(saved).path, s)) {
    return saved;
  }
  return roleHome(s.activeRole);
}

/// Whether [location] should be remembered when the guards send the user
/// away from it before sign-in completes.
String? pendingLocationFor(Uri location, GuardSnapshot s) {
  if (s.explicitSignOut ||
      (s.session == SessionPhase.signedIn && s.me == MePhase.ready)) {
    return null;
  }
  return sanitizePendingLocation(location.toString());
}
