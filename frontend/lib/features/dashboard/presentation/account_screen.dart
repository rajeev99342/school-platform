import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../core/l10n/strings.dart';
import '../../../core/tenancy/active_role_controller.dart';
import '../../../core/tenancy/active_school_controller.dart';
import '../../../core/tenancy/current_user_repository.dart';
import '../../../shared/widgets/gate_scaffold.dart';
import '../../sign_in/presentation/sign_out_action.dart';

/// Account page: who is signed in, in which school and role; sign-out.
class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final CurrentUser? user = ref.watch(currentUserStateProvider)?.value;
    final Membership? school = ref.watch(activeMembershipProvider);
    final String? role = ref.watch(activeRoleProvider);
    return ListView(
      padding: const EdgeInsets.all(24),
      children: <Widget>[
        ListTile(
          leading: const Icon(Icons.person_outline),
          title: Text(user?.fullName ?? Strings.signedInAs),
        ),
        ListTile(
          leading: const Icon(Icons.apartment_outlined),
          title: Text(school?.schoolName ?? ''),
          subtitle: Text(role == null ? '' : Strings.roleLabel(role)),
        ),
        const SizedBox(height: 24),
        Align(
          alignment: Alignment.centerLeft,
          child: SignOutButton(onPressed: () => signOut(ref)),
        ),
      ],
    );
  }
}
