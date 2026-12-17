import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/strings.dart';
import '../../../core/tenancy/active_role_controller.dart';

/// Switches the UI-only active role; shown when the active school grants
/// more than one known role (for example TEACHER and PARENT).
class RoleSwitcherMenu extends ConsumerWidget {
  const RoleSwitcherMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<String> roles = ref.watch(activeRolesProvider);
    final String? active = ref.watch(activeRoleProvider);
    if (roles.length < 2) {
      return const SizedBox.shrink();
    }
    return PopupMenuButton<String>(
      key: const Key('role-switcher'),
      tooltip: Strings.switchRole,
      icon: const Icon(Icons.manage_accounts_outlined),
      onSelected: (String role) =>
          ref.read(activeRoleProvider.notifier).select(role),
      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
        for (final String role in roles)
          CheckedPopupMenuItem<String>(
            value: role,
            checked: role == active,
            child: Text(Strings.roleLabel(role)),
          ),
      ],
    );
  }
}
