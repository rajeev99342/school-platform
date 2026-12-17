import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_api_client/school_api_client.dart';

import '../auth/auth_controller.dart';
import 'active_school_controller.dart';

/// School role codes in catalogue order (ADR-017). Unknown codes are ignored.
const List<String> roleCatalogue = <String>[
  'SCHOOL_ADMIN',
  'PRINCIPAL',
  'TEACHER',
  'NON_TEACHING_STAFF',
  'STUDENT',
  'PARENT',
];

/// The known roles of [membership], in catalogue order.
List<String> knownRoles(Membership? membership) {
  if (membership == null) {
    return const <String>[];
  }
  final Set<String> held = membership.roles.toSet();
  return roleCatalogue.where(held.contains).toList(growable: false);
}

/// The roles the user can switch between in the active school.
final Provider<List<String>> activeRolesProvider = Provider<List<String>>(
  (Ref ref) => knownRoles(ref.watch(activeMembershipProvider)),
);

/// The explicit role choice and the school it was made in. Recreated for
/// every session; ignored once the active school changes.
class _RoleMemory {
  int? schoolId;
  String? chosen;
}

final Provider<_RoleMemory> _roleMemoryProvider = Provider<_RoleMemory>((
  Ref ref,
) {
  ref.watch(sessionKeyProvider);
  return _RoleMemory();
});

/// UI-only choice of the role the shell shows (ADR-022). Defaults to the
/// first known role in catalogue order and resets when the school changes.
/// It grants nothing: the backend authorizes every request.
class ActiveRoleController extends Notifier<String?> {
  @override
  String? build() {
    final _RoleMemory memory = ref.watch(_roleMemoryProvider);
    final int? schoolId = ref.watch(activeSchoolControllerProvider);
    final List<String> roles = ref.watch(activeRolesProvider);
    if (memory.schoolId != schoolId) {
      memory
        ..schoolId = schoolId
        ..chosen = null;
    }
    final String? chosen = memory.chosen;
    if (chosen != null && roles.contains(chosen)) {
      return chosen;
    }
    memory.chosen = null;
    return roles.isEmpty ? null : roles.first;
  }

  /// Selects [role]; ignored unless the active membership holds it.
  void select(String role) {
    if (!ref.read(activeRolesProvider).contains(role)) {
      return;
    }
    ref.read(_roleMemoryProvider)
      ..schoolId = ref.read(activeSchoolControllerProvider)
      ..chosen = role;
    state = role;
  }
}

final NotifierProvider<ActiveRoleController, String?> activeRoleProvider =
    NotifierProvider<ActiveRoleController, String?>(ActiveRoleController.new);
