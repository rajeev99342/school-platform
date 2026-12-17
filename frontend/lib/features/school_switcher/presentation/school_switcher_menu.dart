import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../core/l10n/strings.dart';
import '../../../core/tenancy/active_school_controller.dart';
import '../../../core/tenancy/current_user_repository.dart';

/// App-bar school switcher; shown only with more than one school. Lists only
/// `/me` schools. Switching refreshes `/me` (roles) and the home page.
class SchoolSwitcherMenu extends ConsumerWidget {
  const SchoolSwitcherMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<Membership> schools =
        ref.watch(currentUserStateProvider)?.value?.memberships.toList() ??
        <Membership>[];
    final int? active = ref.watch(activeSchoolControllerProvider);
    if (schools.length < 2) {
      return const SizedBox.shrink();
    }
    return PopupMenuButton<int>(
      key: const Key('school-switcher'),
      tooltip: Strings.switchSchool,
      icon: const Icon(Icons.swap_horiz),
      onSelected: (int id) {
        if (id != active) {
          ref.read(activeSchoolControllerProvider.notifier).switchTo(id);
        }
      },
      itemBuilder: (BuildContext context) => <PopupMenuEntry<int>>[
        for (final Membership school in schools)
          CheckedPopupMenuItem<int>(
            value: school.schoolId,
            checked: school.schoolId == active,
            child: Text(school.schoolName),
          ),
      ],
    );
  }
}
