import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../core/errors/api_failure.dart';
import '../../../core/errors/error_messages.dart';
import '../../../core/l10n/strings.dart';
import '../../../shared/school_config/reference_data.dart';
import '../../../shared/school_config/widgets/school_code_status_chip.dart';
import '../../sign_in/presentation/sign_out_action.dart';
import '../domain/platform_school_form.dart';
import 'view_models/platform_school_list_view_model.dart';
import 'widgets/platform_school_dialog.dart';
import 'widgets/school_status_dialog.dart';

/// The Platform Admin home: the list of schools with Add, Edit and
/// Suspend/Reactivate (ADR-028). Shows school and default-campus data only,
/// never users, members, students or guardians, and never leads into a
/// school shell (Q-ROLE-2, ADR-022). Create and edit are dialogs; there is
/// no school id in the route.
class PlatformHomeScreen extends ConsumerWidget {
  const PlatformHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<PlatformStatusState>(platformStatusControllerProvider, (
      PlatformStatusState? previous,
      PlatformStatusState next,
    ) {
      final PlatformStatusController actions = ref.read(
        platformStatusControllerProvider.notifier,
      );
      final ApiFailure? failure = next.failure;
      final SchoolStatus? done = next.done;
      if (failure != null && !identical(failure, previous?.failure)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            key: const Key('school-status-message'),
            content: Text(next.message ?? apiFailureMessage(failure)),
            action: next.offerReload
                ? SnackBarAction(
                    label: Strings.reload,
                    onPressed: actions.reloadList,
                  )
                : null,
          ),
        );
        actions.dismiss();
      } else if (done != null && done != previous?.done) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              done == SchoolStatus.SUSPENDED
                  ? Strings.schoolSuspended
                  : Strings.schoolReactivated,
            ),
          ),
        );
        actions.dismiss();
      }
    });
    return Scaffold(
      appBar: AppBar(
        title: const Text(Strings.platformTitle),
        actions: <Widget>[
          IconButton(
            key: const Key('platform-sign-out'),
            tooltip: Strings.signOut,
            icon: const Icon(Icons.logout),
            onPressed: () => signOut(ref),
          ),
        ],
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: const _SchoolListCard(),
          ),
        ),
      ),
    );
  }
}

class _SchoolListCard extends ConsumerWidget {
  const _SchoolListCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<PlatformSchoolPage> page = ref.watch(
      platformSchoolListControllerProvider,
    );
    final PlatformSchoolListController controller = ref.read(
      platformSchoolListControllerProvider.notifier,
    );
    final ThemeData theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        Strings.schools,
                        style: theme.textTheme.titleLarge,
                      ),
                    ),
                    FilledButton.icon(
                      key: const Key('add-school'),
                      onPressed: () => showPlatformSchoolDialog(context),
                      icon: const Icon(Icons.add),
                      label: const Text(Strings.addSchool),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                switch (page) {
                  AsyncValue<PlatformSchoolPage>(:final Object error)
                      when !page.isLoading =>
                    _ListError(
                      failure: ApiFailure.from(error),
                      onRetry: controller.reload,
                    ),
                  AsyncValue<PlatformSchoolPage>(
                    :final PlatformSchoolPage value,
                  ) =>
                    value.items.isEmpty && value.page.page == 0
                        ? Padding(
                            key: const Key('schools-empty'),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Text(
                              Strings.schoolsEmpty,
                              style: theme.textTheme.bodyLarge,
                            ),
                          )
                        : _SchoolList(page: value, controller: controller),
                  _ => const Padding(
                    key: Key('schools-loading'),
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                },
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SchoolList extends StatelessWidget {
  const _SchoolList({required this.page, required this.controller});

  final PlatformSchoolPage page;
  final PlatformSchoolListController controller;

  @override
  Widget build(BuildContext context) {
    final int current = page.page.page;
    final int pages = page.page.totalPages;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (final PlatformSchool school in page.items)
          _SchoolTile(school: school),
        if (pages > 1)
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              IconButton(
                key: const Key('schools-previous'),
                tooltip: Strings.previousPage,
                icon: const Icon(Icons.chevron_left),
                onPressed: current > 0
                    ? () => controller.goToPage(current - 1)
                    : null,
              ),
              Text(Strings.pageOf(current + 1, pages)),
              IconButton(
                key: const Key('schools-next'),
                tooltip: Strings.nextPage,
                icon: const Icon(Icons.chevron_right),
                onPressed: current + 1 < pages
                    ? () => controller.goToPage(current + 1)
                    : null,
              ),
            ],
          ),
      ],
    );
  }
}

class _SchoolTile extends ConsumerWidget {
  const _SchoolTile({required this.school});

  final PlatformSchool school;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final PlatformStatusState status = ref.watch(
      platformStatusControllerProvider,
    );
    final PlatformStatusController controller = ref.read(
      platformStatusControllerProvider.notifier,
    );
    final SchoolProfile profile = school.profile;
    final PostalAddress? address = school.defaultCampus?.address;
    final String place = <String?>[
      address?.city,
      indianStates[address?.state] ?? address?.state,
    ].whereType<String>().where((String s) => s.isNotEmpty).join(', ');

    Future<void> changeStatus({required bool suspend}) async {
      final String? reason = await confirmSchoolStatusChange(
        context,
        school: school,
        suspend: suspend,
      );
      if (reason == null) {
        return;
      }
      await (suspend
          ? controller.suspend(school, reason: reason)
          : controller.reactivate(school, reason: reason));
    }

    return ListTile(
      key: Key('school-tile-${profile.id}'),
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.school_outlined),
      title: Text(profile.name),
      subtitle: Wrap(
        spacing: 8,
        runSpacing: 4,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: <Widget>[
          Text(place.isEmpty ? profile.code : '${profile.code} · $place'),
          SchoolCodeStatusChip(
            key: Key('school-code-status-${profile.id}'),
            finalizedAt: profile.codeFinalizedAt,
          ),
        ],
      ),
      trailing: Wrap(
        spacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: <Widget>[
          Chip(
            key: Key('school-status-${profile.id}'),
            label: Text(schoolStatusLabel(profile.status)),
            visualDensity: VisualDensity.compact,
          ),
          if (status.busySchoolId == profile.id)
            const SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          else
            PopupMenuButton<PlatformSchoolAction>(
              key: Key('school-menu-${profile.id}'),
              tooltip: Strings.schoolMoreActions,
              enabled: !status.busy,
              onSelected: (PlatformSchoolAction action) => switch (action) {
                PlatformSchoolAction.edit => showPlatformSchoolDialog(
                  context,
                  school: school,
                ),
                PlatformSchoolAction.suspend => changeStatus(suspend: true),
                PlatformSchoolAction.reactivate => changeStatus(suspend: false),
              },
              itemBuilder: (BuildContext context) =>
                  <PopupMenuEntry<PlatformSchoolAction>>[
                    for (final PlatformSchoolAction action
                        in platformSchoolActions(school))
                      PopupMenuItem<PlatformSchoolAction>(
                        key: Key('school-action-${action.name}'),
                        value: action,
                        child: Text(_actionLabel(action)),
                      ),
                  ],
            ),
        ],
      ),
    );
  }

  static String _actionLabel(PlatformSchoolAction action) => switch (action) {
    PlatformSchoolAction.edit => Strings.edit,
    PlatformSchoolAction.suspend => Strings.suspend,
    PlatformSchoolAction.reactivate => Strings.reactivate,
  };
}

/// The list's error state: an offline view for a transport failure, the
/// fixed message of the failure otherwise; both with Try again.
class _ListError extends StatelessWidget {
  const _ListError({required this.failure, required this.onRetry});

  final ApiFailure failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final bool offline = failure.kind == ApiFailureKind.network;
    final ThemeData theme = Theme.of(context);
    return Column(
      key: Key(offline ? 'schools-offline' : 'schools-error'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (offline)
          Row(
            children: <Widget>[
              Icon(Icons.cloud_off_outlined, color: theme.colorScheme.error),
              const SizedBox(width: 8),
              Text(Strings.offlineTitle, style: theme.textTheme.titleMedium),
            ],
          ),
        if (offline) const SizedBox(height: 8),
        Text(apiFailureMessage(failure)),
        const SizedBox(height: 12),
        FilledButton.tonal(
          key: const Key('retry'),
          onPressed: onRetry,
          child: const Text(Strings.tryAgain),
        ),
      ],
    );
  }
}
