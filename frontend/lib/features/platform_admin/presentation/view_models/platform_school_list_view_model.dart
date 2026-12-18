import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../../core/errors/api_failure.dart';
import '../../../../core/errors/error_messages.dart';
import '../../../../core/l10n/strings.dart';
import '../../data/platform_school_repository.dart';
import '../../domain/platform_school_form.dart';

/// The current page of the Platform Admin's school list (server-side
/// paging, sorted by name).
class PlatformSchoolListController extends AsyncNotifier<PlatformSchoolPage> {
  int _page = 0;

  @override
  Future<PlatformSchoolPage> build() =>
      ref.watch(platformSchoolRepositoryProvider).listSchools(page: _page);

  /// The zero-based page shown (or being loaded).
  int get page => _page;

  /// Re-reads the current page (retry after an error, after a conflict,
  /// or after a save).
  Future<void> reload() async {
    ref.invalidateSelf();
    try {
      await future;
    } on Object {
      // The error is in the state.
    }
  }

  /// Shows the zero-based page [page].
  Future<void> goToPage(int page) {
    _page = page < 0 ? 0 : page;
    return reload();
  }
}

final AsyncNotifierProvider<PlatformSchoolListController, PlatformSchoolPage>
platformSchoolListControllerProvider =
    AsyncNotifierProvider.autoDispose<
      PlatformSchoolListController,
      PlatformSchoolPage
    >(PlatformSchoolListController.new);

/// State of a suspend or reactivate action.
@immutable
class PlatformStatusState {
  const PlatformStatusState({
    this.busySchoolId,
    this.failure,
    this.message,
    this.done,
  });

  /// The school whose status change is in flight.
  final int? busySchoolId;

  /// The last action's failure, until [PlatformStatusController.dismiss].
  final ApiFailure? failure;

  /// The user-facing message of [failure] (a fixed client string; the
  /// server's `detail` is never shown, ADR-022).
  final String? message;

  /// The status the last successful action set, until dismissed.
  final SchoolStatus? done;

  bool get busy => busySchoolId != null;

  /// A stale version or a vanished school: offer to reload the list.
  bool get offerReload =>
      failure?.kind == ApiFailureKind.versionConflict ||
      failure?.kind == ApiFailureKind.notFound;
}

/// Suspends and reactivates schools from the list (ADR-028).
class PlatformStatusController extends Notifier<PlatformStatusState> {
  @override
  PlatformStatusState build() => const PlatformStatusState();

  Future<void> suspend(PlatformSchool school, {String reason = ''}) =>
      _run(school, SchoolStatus.SUSPENDED, reason);

  Future<void> reactivate(PlatformSchool school, {String reason = ''}) =>
      _run(school, SchoolStatus.ACTIVE, reason);

  /// Reloads the list after a conflict and clears the failure.
  Future<void> reloadList() async {
    state = const PlatformStatusState();
    await ref.read(platformSchoolListControllerProvider.notifier).reload();
  }

  void dismiss() => state = const PlatformStatusState();

  Future<void> _run(
    PlatformSchool school,
    SchoolStatus status,
    String reason,
  ) async {
    if (state.busy || validateStatusReason(reason) != null) {
      return;
    }
    state = PlatformStatusState(busySchoolId: school.profile.id);
    try {
      await ref
          .read(platformSchoolRepositoryProvider)
          .updateSchool(
            school.profile.id,
            platformStatusPatch(school, status, reason: reason),
          );
    } on ApiFailure catch (failure) {
      if (ref.mounted) {
        state = PlatformStatusState(
          failure: failure,
          message: failure.kind == ApiFailureKind.stateConflict
              ? Strings.errSchoolStateConflict
              : apiFailureMessage(failure),
        );
      }
      return;
    }
    if (!ref.mounted) {
      return;
    }
    await ref.read(platformSchoolListControllerProvider.notifier).reload();
    if (ref.mounted) {
      state = PlatformStatusState(done: status);
    }
  }
}

final NotifierProvider<PlatformStatusController, PlatformStatusState>
platformStatusControllerProvider =
    NotifierProvider.autoDispose<PlatformStatusController, PlatformStatusState>(
      PlatformStatusController.new,
    );
