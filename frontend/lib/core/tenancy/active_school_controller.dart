import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_api_client/school_api_client.dart';

import 'current_user_repository.dart';

/// Thrown by [requireActiveSchoolId] when no school is selected.
class NoActiveSchoolException implements Exception {
  const NoActiveSchoolException();

  @override
  String toString() => 'NoActiveSchoolException';
}

/// Selection data that must survive rebuilds: Riverpod 3 recreates the
/// notifier whenever `/me` changes.
class _SelectionMemory {
  int? userId;
  int? schoolId;
  bool refetchedAfterDenial = false;

  void reset() {
    userId = null;
    schoolId = null;
    refetchedAfterDenial = false;
  }
}

final Provider<_SelectionMemory> _selectionMemoryProvider =
    Provider<_SelectionMemory>((Ref ref) => _SelectionMemory());

/// The school the user is currently working in (its id), or null.
///
/// The server is stateless about this choice (ADR-020): repositories pass the
/// id explicitly as `xSchoolId` through [requireActiveSchoolId]. Only schools
/// listed by `/me` can be selected; the server still checks every request.
class ActiveSchoolController extends Notifier<int?> {
  @override
  int? build() {
    final _SelectionMemory memory = ref.watch(_selectionMemoryProvider);
    final AsyncValue<CurrentUser> me = ref.watch(currentUserProvider);
    if (me.hasError) {
      memory.reset();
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
    memory.schoolId = user.memberships.length == 1
        ? user.memberships.single.schoolId
        : null;
    return memory.schoolId;
  }

  /// Selects [schoolId]. Throws [ArgumentError] unless `/me` lists it.
  void select(int schoolId) {
    final CurrentUser? user = ref.read(currentUserProvider).value;
    if (user == null || !_isListed(user, schoolId)) {
      throw ArgumentError.value(schoolId, 'schoolId', 'not listed by /me');
    }
    final _SelectionMemory memory = ref.read(_selectionMemoryProvider);
    memory.schoolId = schoolId;
    memory.refetchedAfterDenial = false;
    state = schoolId;
  }

  /// Clears the selection.
  void clear() {
    ref.read(_selectionMemoryProvider).schoolId = null;
    state = null;
  }

  /// Call when a school-scoped request returns 403 `SCHOOL_ACCESS_DENIED`:
  /// clears the selection and refetches `/me` at most once per denial.
  /// Further denials while that refetch is pending clear without refetching;
  /// the next fresh `/me` (or a [select]) re-arms the refetch.
  void onSchoolAccessDenied() {
    final _SelectionMemory memory = ref.read(_selectionMemoryProvider);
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
  final CurrentUser? user = ref.watch(currentUserProvider).value;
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
