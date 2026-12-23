import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../../core/errors/api_failure.dart';
import '../../../../core/errors/error_messages.dart';
import '../../../../core/l10n/strings.dart';
import '../../../../core/tenancy/active_school_controller.dart';
import '../../../../shared/school_config/reference_data.dart';
import '../../../../shared/school_config/widgets/school_code_status_chip.dart';
import '../../domain/campus_actions.dart';
import '../view_models/school_profile_view_model.dart';
import '../widgets/campus_edit_dialog.dart';
import '../widgets/profile_edit_dialog.dart';
import '../widgets/school_code_dialog.dart';

/// The School page of the `/admin` and `/principal` groups: the profile
/// and a campuses section. Edit controls follow a UX-only role map; the
/// backend authorizes every request.
class SchoolProfileScreen extends ConsumerWidget {
  const SchoolProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<CampusActionState>(campusActionsControllerProvider, (
      CampusActionState? previous,
      CampusActionState next,
    ) {
      final ApiFailure? failure = next.failure;
      if (failure == null || identical(failure, previous?.failure)) {
        return;
      }
      final CampusActionsController actions = ref.read(
        campusActionsControllerProvider.notifier,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          key: const Key('campus-action-message'),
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
    });
    final int? schoolId = ref.watch(activeSchoolControllerProvider);
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 960),
        child: ListView(
          key: ValueKey<int?>(schoolId),
          padding: const EdgeInsets.all(16),
          children: const <Widget>[
            _ProfileCard(),
            SizedBox(height: 16),
            _CampusCard(),
          ],
        ),
      ),
    );
  }
}

class _ProfileCard extends ConsumerWidget {
  const _ProfileCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<SchoolProfile> profile = ref.watch(
      schoolProfileControllerProvider,
    );
    final bool canEdit = ref.watch(canEditSchoolProfileProvider);
    final SchoolProfile? loaded = profile.value;
    return _SectionCard(
      title: Strings.schoolProfileTitle,
      action: canEdit && loaded != null
          ? OutlinedButton.icon(
              key: const Key('school-edit'),
              onPressed: () => showProfileEditDialog(context, loaded),
              icon: const Icon(Icons.edit_outlined),
              label: const Text(Strings.edit),
            )
          : null,
      child: switch (profile) {
        AsyncValue<SchoolProfile>(:final SchoolProfile value) =>
          _ProfileDetails(profile: value),
        AsyncValue<SchoolProfile>(:final Object error)
            when !profile.isLoading =>
          error is NoActiveSchoolException
              ? const _Message(
                  key: Key('profile-empty'),
                  text: Strings.schoolProfileEmpty,
                )
              : _ErrorRetry(
                  key: const Key('profile-error'),
                  error: error,
                  onRetry: () => ref
                      .read(schoolProfileControllerProvider.notifier)
                      .reload(),
                ),
        _ => const _Loading(key: Key('profile-loading')),
      },
    );
  }
}

class _ProfileDetails extends StatelessWidget {
  const _ProfileDetails({required this.profile});

  final SchoolProfile profile;

  @override
  Widget build(BuildContext context) {
    final List<(String, String?)> rows = <(String, String?)>[
      (Strings.fieldName, profile.name),
      (Strings.fieldShortName, profile.shortName),
      (Strings.fieldBoard, Strings.boardLabel(profile.board.name)),
      (
        Strings.fieldManagementType,
        profile.managementType == null
            ? null
            : Strings.managementTypeLabel(profile.managementType!.name),
      ),
      (Strings.fieldAffiliationNumber, profile.affiliationNumber),
      (Strings.fieldUdiseCode, profile.udiseCode),
      (Strings.fieldEstablishedYear, profile.establishedYear?.toString()),
      (Strings.fieldMedium, profile.mediumOfInstruction),
      (Strings.fieldContactPhone, profile.contactPhone),
      (Strings.fieldContactEmail, profile.contactEmail),
      (Strings.fieldWebsite, profile.website),
      (Strings.fieldTimezone, profile.timezone),
    ];
    final ThemeData theme = Theme.of(context);
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth >= 600
            ? (constraints.maxWidth - 24) / 2
            : constraints.maxWidth;
        return Wrap(
          key: const Key('profile-details'),
          spacing: 24,
          runSpacing: 12,
          children: <Widget>[
            SizedBox(
              width: width,
              child: _SchoolCodeRow(profile: profile),
            ),
            for (final (String label, String? value) in rows)
              SizedBox(
                width: width,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(label, style: theme.textTheme.labelMedium),
                    const SizedBox(height: 2),
                    Text(
                      value == null || value.isEmpty ? Strings.notSet : value,
                      style: value == null || value.isEmpty
                          ? theme.textTheme.bodyLarge?.copyWith(
                              color: theme.colorScheme.outline,
                            )
                          : theme.textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

/// The school code with its Temporary or Permanent status; for the
/// Principal, "Set school code" while it is temporary (ADR-029). Other
/// roles read the hint instead. UX only: the server authorizes.
class _SchoolCodeRow extends ConsumerWidget {
  const _SchoolCodeRow({required this.profile});

  final SchoolProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool finalized = profile.codeFinalizedAt != null;
    final bool canFinalize = ref.watch(canFinalizeSchoolCodeProvider);
    final ThemeData theme = Theme.of(context);
    return Column(
      key: const Key('school-code-row'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(Strings.fieldSchoolCode, style: theme.textTheme.labelMedium),
        const SizedBox(height: 2),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: <Widget>[
            Text(profile.code, style: theme.textTheme.bodyLarge),
            SchoolCodeStatusChip(
              key: const Key('school-code-status'),
              finalizedAt: profile.codeFinalizedAt,
              showDate: true,
            ),
          ],
        ),
        if (!finalized && canFinalize) ...<Widget>[
          const SizedBox(height: 8),
          FilledButton.tonalIcon(
            key: const Key('school-code-set'),
            onPressed: () => showSchoolCodeDialog(context, profile),
            icon: const Icon(Icons.lock_outline),
            label: const Text(Strings.setSchoolCode),
          ),
        ],
        if (!finalized && !canFinalize) ...<Widget>[
          const SizedBox(height: 4),
          Text(
            Strings.schoolCodeFinalizerHint,
            key: const Key('school-code-hint'),
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}

class _CampusCard extends ConsumerWidget {
  const _CampusCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<List<Campus>> campuses = ref.watch(
      campusListControllerProvider,
    );
    final bool canEdit = ref.watch(canEditSchoolProfileProvider);
    return _SectionCard(
      title: Strings.campuses,
      action: canEdit
          ? OutlinedButton.icon(
              key: const Key('add-campus'),
              onPressed: () => showCampusEditDialog(context),
              icon: const Icon(Icons.add),
              label: const Text(Strings.addCampus),
            )
          : null,
      child: switch (campuses) {
        AsyncValue<List<Campus>>(:final List<Campus> value) =>
          value.isEmpty
              ? const _Message(
                  key: Key('campuses-empty'),
                  text: Strings.campusesEmpty,
                )
              : Column(
                  children: <Widget>[
                    for (final Campus campus in value)
                      _CampusTile(campus: campus, canEdit: canEdit),
                  ],
                ),
        AsyncValue<List<Campus>>(:final Object error)
            when !campuses.isLoading =>
          _ErrorRetry(
            key: const Key('campuses-error'),
            error: error,
            onRetry: () =>
                ref.read(campusListControllerProvider.notifier).reload(),
          ),
        _ => const _Loading(key: Key('campuses-loading')),
      },
    );
  }
}

class _CampusTile extends ConsumerWidget {
  const _CampusTile({required this.campus, required this.canEdit});

  final Campus campus;
  final bool canEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final CampusActionState actions = ref.watch(
      campusActionsControllerProvider,
    );
    final CampusActionsController controller = ref.read(
      campusActionsControllerProvider.notifier,
    );
    final bool active = campus.status == CampusStatus.ACTIVE;
    final String place = <String?>[
      campus.address.city,
      indianStates[campus.address.state] ?? campus.address.state,
    ].whereType<String>().where((String s) => s.isNotEmpty).join(', ');
    return ListTile(
      key: Key('campus-tile-${campus.id}'),
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.location_city_outlined),
      title: Text(campus.name),
      subtitle: Text(place.isEmpty ? campus.code : '${campus.code} · $place'),
      trailing: Wrap(
        spacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: <Widget>[
          if (campus.isDefault)
            const Chip(
              key: Key('campus-default-badge'),
              label: Text(Strings.defaultBadge),
              visualDensity: VisualDensity.compact,
            ),
          Chip(
            label: Text(active ? Strings.statusActive : Strings.statusInactive),
            visualDensity: VisualDensity.compact,
          ),
          if (canEdit)
            actions.busyCampusId == campus.id
                ? const SizedBox.square(
                    dimension: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : PopupMenuButton<CampusAction>(
                    key: Key('campus-menu-${campus.id}'),
                    tooltip: Strings.campusMoreActions,
                    enabled: !actions.busy,
                    onSelected: (CampusAction action) => switch (action) {
                      CampusAction.edit => showCampusEditDialog(
                        context,
                        campus: campus,
                      ),
                      CampusAction.makeDefault => controller.makeDefault(
                        campus,
                      ),
                      CampusAction.deactivate => controller.deactivate(campus),
                      CampusAction.reactivate => controller.reactivate(campus),
                    },
                    itemBuilder: (BuildContext context) =>
                        <PopupMenuEntry<CampusAction>>[
                          for (final CampusAction action in campusActions(
                            campus,
                          ))
                            PopupMenuItem<CampusAction>(
                              value: action,
                              child: Text(_actionLabel(action)),
                            ),
                        ],
                  ),
        ],
      ),
    );
  }

  static String _actionLabel(CampusAction action) => switch (action) {
    CampusAction.edit => Strings.edit,
    CampusAction.makeDefault => Strings.makeDefault,
    CampusAction.deactivate => Strings.deactivate,
    CampusAction.reactivate => Strings.reactivate,
  };
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child, this.action});

  final String title;
  final Widget child;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              ?action,
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    ),
  );
}

class _Loading extends StatelessWidget {
  const _Loading({super.key});

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.symmetric(vertical: 24),
    child: Center(child: CircularProgressIndicator()),
  );
}

class _Message extends StatelessWidget {
  const _Message({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 12),
    child: Text(text, style: Theme.of(context).textTheme.bodyLarge),
  );
}

class _ErrorRetry extends StatelessWidget {
  const _ErrorRetry({super.key, required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      Text(apiFailureMessage(ApiFailure.from(error))),
      const SizedBox(height: 12),
      FilledButton.tonal(
        key: const Key('retry'),
        onPressed: onRetry,
        child: const Text(Strings.tryAgain),
      ),
    ],
  );
}
