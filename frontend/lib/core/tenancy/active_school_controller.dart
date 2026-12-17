import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_api_client/school_api_client.dart';

import '../auth/auth_controller.dart';
import 'current_user_repository.dart';
import 'school_preference_store.dart';

/// Thrown by [requireActiveSchoolId] when no school is selected.
class NoActiveSchoolException implements Exception {
  const NoActiveSchoolException();

  @override
  String toString() => 'NoActiveSchoolException';
}

/// Selection data that must survive rebuilds (Riverpod 3 recreates the
/// notifier whenever `/me` changes). Recreated for every session (S-03).
class _SelectionMemory {
  int? userId;
  int? schoolId;
  bool refetchedAfterDenial = false;
  bool preferenceApplied = false;

  /// Schools denied by the server in this session: never auto-selected
  /// again until the user selects them explicitly (ADR-022).
  final Set<int> denied = <int>{};

  void reset() {
    userId = null;
    schoolId = null;
    refetchedAfterDenial = false;
    preferenceApplied = false;
    denied.clear();
  }
}

final Provider<_SelectionMemory> _selectionMemoryProvider =
    Provider<_SelectionMemory>((Ref ref) {
      ref.watch(sessionKeyProvider);
      return _SelectionMemory();
    });

/// Lets the HTTP layer reach the selection without a provider dependency
/// (the API client is itself a dependency of `/me`, so reading the
/// controller from it would be circular). The controller attaches itself.
class SchoolSelectionBridge {
  int? Function() _current = () => null;
  void Function(int schoolId) _onDenied = (_) {};

  void _attach(int? Function() current, void Function(int) onDenied) {
    _current = current;
    _onDenied = onDenied;
  }

  int? get currentSchoolId => _current();

  void schoolAccessDenied(int schoolId) => _onDenied(schoolId);
}

final Provider<SchoolSelectionBridge> schoolSelectionBridgeProvider =
    Provider<SchoolSelectionBridge>((Ref ref) => SchoolSelectionBridge());

/// The school the user is currently working in (its id), or null.
///
/// The server is stateless about this choice (ADR-020): repositories pass the
/// id explicitly as `xSchoolId` through [requireActiveSchoolId]. Only schools
/// listed by `/me` can be selected; the server still checks every request.
class ActiveSchoolController extends Notifier<int?> {
  @override
  int? build() {
    ref
        .read(schoolSelectionBridgeProvider)
        ._attach(() => stateOrNull, onSchoolAccessDenied);
    final _SelectionMemory memory = ref.watch(_selectionMemoryProvider);
    final AsyncValue<CurrentUser>? me = ref.watch(currentUserStateProvider);
    final AsyncValue<int?> preference = ref.watch(schoolPreferenceProvider);
    if (me == null || me.hasError) {
      memory.schoolId = null;
      return null;
    }
    final CurrentUser? user = me.value;
    if (user == null) {
      return null; // First load in progress.
    }
    if (me.isLoading) {
      // Refresh in progress: [user] is the previous (stale) value. Keep a
      // still-listed selection but never auto-select from stale data, so a
      // denied school stays cleared until the fresh `/me` arrives (ADR-020).
      final int? kept = memory.schoolId;
      return kept != null && _isListed(user, kept) ? kept : null;
    }
    // Fresh `/me`: a later denial may refetch once again.
    memory.refetchedAfterDenial = false;
    if (memory.userId != user.userId) {
      memory.reset();
      memory.userId = user.userId;
    }
    final int? previous = memory.schoolId;
    if (previous != null && _isListed(user, previous)) {
      return previous;
    }
    memory.schoolId = null;
    if (!memory.preferenceApplied && preference.hasValue) {
      memory.preferenceApplied = true;
      final int? preferred = preference.value;
      if (preferred != null &&
          _isListed(user, preferred) &&
          !memory.denied.contains(preferred)) {
        memory.schoolId = preferred;
        return preferred;
      }
    }
    final List<Membership> candidates = user.memberships
        .where((Membership m) => !memory.denied.contains(m.schoolId))
        .toList();
    if (user.memberships.length == 1 && candidates.length == 1) {
      memory.schoolId = candidates.single.schoolId;
    }
    return memory.schoolId;
  }

  /// Selects [schoolId] explicitly. Throws [ArgumentError] unless `/me`
  /// lists it. An explicit choice lifts an earlier denial.
  void select(int schoolId) {
    final CurrentUser? user = ref.read(currentUserStateProvider)?.value;
    if (user == null || !_isListed(user, schoolId)) {
      throw ArgumentError.value(schoolId, 'schoolId', 'not listed by /me');
    }
    final _SelectionMemory memory = ref.read(_selectionMemoryProvider);
    memory.schoolId = schoolId;
    memory.refetchedAfterDenial = false;
    memory.denied.remove(schoolId);
    state = schoolId;
    unawaited(_savePreference(schoolId));
  }

  /// Applies a school id that came from a link (`/select-school?schoolId=`).
  /// Unlike [select] it never lifts a denial: only an explicit tap in the
  /// switcher does (ADR-022). Returns false, changing nothing, when `/me`
  /// does not list the school or the server denied it in this session.
  bool selectFromLink(int schoolId) {
    final CurrentUser? user = ref.read(currentUserStateProvider)?.value;
    final _SelectionMemory memory = ref.read(_selectionMemoryProvider);
    if (user == null ||
        !_isListed(user, schoolId) ||
        memory.denied.contains(schoolId)) {
      return false;
    }
    memory.schoolId = schoolId;
    state = schoolId;
    unawaited(_savePreference(schoolId));
    return true;
  }

  /// Switches to [schoolId] and refreshes `/me` (roles may have changed).
  void switchTo(int schoolId) {
    select(schoolId);
    ref.invalidate(currentUserProvider);
  }

  Future<void> _savePreference(int schoolId) async {
    try {
      await ref.read(schoolPreferenceStoreProvider).write(schoolId);
    } on Object {
      // A lost hint only means the picker shows next time.
    }
  }

  /// Clears the selection.
  void clear() {
    ref.read(_selectionMemoryProvider).schoolId = null;
    state = null;
  }

  /// Called (by the HTTP layer) when a request for [schoolId] returned 403
  /// `SCHOOL_ACCESS_DENIED`: clears the selection, excludes the school from
  /// auto-selection, and refetches `/me` at most once per denial. Further
  /// denials while that refetch is pending clear without refetching; the
  /// next fresh `/me` (or a [select]) re-arms the refetch. The failed
  /// request is never re-run.
  void onSchoolAccessDenied([int? schoolId]) {
    final _SelectionMemory memory = ref.read(_selectionMemoryProvider);
    final int? denied = schoolId ?? memory.schoolId;
    if (denied != null) {
      memory.denied.add(denied);
    }
    memory.schoolId = null;
    state = null;
    if (memory.refetchedAfterDenial) {
      return;
    }
    memory.refetchedAfterDenial = true;
    ref.invalidate(currentUserProvider);
  }

  static bool _isListed(CurrentUser user, int schoolId) =>
      user.memberships.any((Membership m) => m.schoolId == schoolId);
}

final NotifierProvider<ActiveSchoolController, int?>
activeSchoolControllerProvider = NotifierProvider<ActiveSchoolController, int?>(
  ActiveSchoolController.new,
);

/// The selected school id for a school-scoped request (`xSchoolId`).
/// Throws [NoActiveSchoolException] when none is selected.
int requireActiveSchoolId(Ref ref) =>
    ref.read(activeSchoolControllerProvider) ??
    (throw const NoActiveSchoolException());

/// The selected [Membership] (school name and roles), or null.
final Provider<Membership?> activeMembershipProvider = Provider<Membership?>((
  Ref ref,
) {
  final int? schoolId = ref.watch(activeSchoolControllerProvider);
  final CurrentUser? user = ref.watch(currentUserStateProvider)?.value;
  if (schoolId == null || user == null) {
    return null;
  }
  for (final Membership m in user.memberships) {
    if (m.schoolId == schoolId) {
      return m;
    }
  }
  return null;
});
