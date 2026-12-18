import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../../core/errors/api_failure.dart';
import '../../../../core/errors/error_messages.dart';
import '../../../../core/tenancy/active_role_controller.dart';
import '../../../../core/tenancy/active_school_controller.dart';
import '../../data/school_profile_repository.dart';
import '../../domain/campus_actions.dart';

/// Roles shown the edit controls (ADR-027 D1: `SCHOOL_PROFILE_MANAGE`).
/// UX only: the backend authorizes every write.
const Set<String> schoolProfileEditorRoles = <String>{
  'SCHOOL_ADMIN',
  'PRINCIPAL',
};

/// Whether the active role sees Edit, Add campus and the campus actions.
final Provider<bool> canEditSchoolProfileProvider = Provider<bool>(
  (Ref ref) => schoolProfileEditorRoles.contains(ref.watch(activeRoleProvider)),
);

/// Roles shown "Set school code" (ADR-029: `SCHOOL_CODE_FINALIZE`, held only
/// by the Principal). UX only: the backend authorizes the request.
const Set<String> schoolCodeFinalizerRoles = <String>{'PRINCIPAL'};

/// Whether the active role may set the permanent school code.
final Provider<bool> canFinalizeSchoolCodeProvider = Provider<bool>(
  (Ref ref) => schoolCodeFinalizerRoles.contains(ref.watch(activeRoleProvider)),
);

/// The selected school's profile. Reloads when the school changes.
class SchoolProfileController extends AsyncNotifier<SchoolProfile> {
  @override
  Future<SchoolProfile> build() {
    ref.watch(activeSchoolControllerProvider);
    return ref.watch(schoolProfileRepositoryProvider).getProfile();
  }

  /// Re-reads the profile (retry after an error, or after a conflict).
  Future<void> reload() async {
    ref.invalidateSelf();
    try {
      await future;
    } on Object {
      // The error is in the state.
    }
  }

  /// Shows [profile], returned by a successful save or reload.
  void replace(SchoolProfile profile) =>
      state = AsyncData<SchoolProfile>(profile);
}

final AsyncNotifierProvider<SchoolProfileController, SchoolProfile>
schoolProfileControllerProvider =
    AsyncNotifierProvider.autoDispose<SchoolProfileController, SchoolProfile>(
      SchoolProfileController.new,
    );

/// The selected school's campuses, default first, then by code.
class CampusListController extends AsyncNotifier<List<Campus>> {
  @override
  Future<List<Campus>> build() {
    ref.watch(activeSchoolControllerProvider);
    return ref.watch(schoolProfileRepositoryProvider).listCampuses();
  }

  Future<void> reload() async {
    ref.invalidateSelf();
    try {
      await future;
    } on Object {
      // The error is in the state.
    }
  }
}

final AsyncNotifierProvider<CampusListController, List<Campus>>
campusListControllerProvider =
    AsyncNotifierProvider.autoDispose<CampusListController, List<Campus>>(
      CampusListController.new,
    );

/// State of the per-campus actions (make default, deactivate, reactivate).
@immutable
class CampusActionState {
  const CampusActionState({this.busyCampusId, this.failure, this.message});

  /// The campus whose action is in flight.
  final int? busyCampusId;

  /// The last action's failure, until [CampusActionsController.dismiss].
  final ApiFailure? failure;

  /// The user-facing message for [failure]: a fixed client string (a state
  /// conflict's is chosen from the attempted action and the known campus
  /// state; the server's `detail` is never shown, ADR-022).
  final String? message;

  bool get busy => busyCampusId != null;

  /// A stale version or a vanished campus: offer to reload the list.
  bool get offerReload =>
      failure?.kind == ApiFailureKind.versionConflict ||
      failure?.kind == ApiFailureKind.notFound;
}

class CampusActionsController extends Notifier<CampusActionState> {
  @override
  CampusActionState build() {
    ref.watch(activeSchoolControllerProvider);
    return const CampusActionState();
  }

  Future<void> makeDefault(Campus campus) =>
      _run(campus, makeDefaultPatch(campus));

  Future<void> deactivate(Campus campus) =>
      _run(campus, statusPatch(campus, CampusStatus.INACTIVE));

  Future<void> reactivate(Campus campus) =>
      _run(campus, statusPatch(campus, CampusStatus.ACTIVE));

  /// Reloads the list after a conflict and clears the failure.
  Future<void> reloadList() async {
    state = const CampusActionState();
    await ref.read(campusListControllerProvider.notifier).reload();
  }

  void dismiss() => state = const CampusActionState();

  Future<void> _run(Campus campus, CampusPatch patch) async {
    if (state.busy) {
      return;
    }
    state = CampusActionState(busyCampusId: campus.id);
    try {
      await ref
          .read(schoolProfileRepositoryProvider)
          .updateCampus(campus.id, patch);
    } on ApiFailure catch (failure) {
      if (ref.mounted) {
        state = CampusActionState(
          failure: failure,
          message: _messageFor(failure, campus, patch),
        );
      }
      return;
    }
    if (!ref.mounted) {
      return;
    }
    // A default change also bumps the previous default's version, and a
    // status change may move badges: always re-read the list.
    await ref.read(campusListControllerProvider.notifier).reload();
    if (ref.mounted) {
      state = const CampusActionState();
    }
  }

  String _messageFor(ApiFailure failure, Campus campus, CampusPatch patch) {
    if (failure.kind != ApiFailureKind.stateConflict) {
      return apiFailureMessage(failure);
    }
    return campusStateConflictMessage(
      campus: campus,
      patch: patch,
      campuses:
          ref.read(campusListControllerProvider).value ?? <Campus>[campus],
    );
  }
}

final NotifierProvider<CampusActionsController, CampusActionState>
campusActionsControllerProvider =
    NotifierProvider.autoDispose<CampusActionsController, CampusActionState>(
      CampusActionsController.new,
    );
