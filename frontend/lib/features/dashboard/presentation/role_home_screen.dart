import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../core/l10n/strings.dart';
import '../../../core/tenancy/active_role_controller.dart';
import '../../../core/tenancy/active_school_controller.dart';

/// Home of a role group (placeholder until the dashboards land). Keyed by
/// school id, so a school switch rebuilds it.
class RoleHomeScreen extends ConsumerWidget {
  const RoleHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Membership? school = ref.watch(activeMembershipProvider);
    final String? role = ref.watch(activeRoleProvider);
    final ThemeData theme = Theme.of(context);
    return ListView(
      key: ValueKey<int?>(school?.schoolId),
      padding: const EdgeInsets.all(24),
      children: <Widget>[
        Text(
          school?.schoolName ?? '',
          key: const Key('home-school-name'),
          style: theme.textTheme.headlineSmall,
        ),
        const SizedBox(height: 4),
        Text(
          role == null ? '' : Strings.roleLabel(role),
          key: const Key('home-role'),
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 24),
        const Text(Strings.homePlaceholder),
      ],
    );
  }
}
