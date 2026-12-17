import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/strings.dart';
import '../../../shared/widgets/gate_scaffold.dart';
import '../../sign_in/presentation/sign_out_action.dart';

/// Placeholder for platform administrators. Shows no school data and never
/// leads into a school shell (Q-ROLE-2, ADR-022).
class PlatformHomeScreen extends ConsumerWidget {
  const PlatformHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => GateScaffold(
    icon: Icons.admin_panel_settings_outlined,
    title: Strings.platformTitle,
    body: Strings.platformBody,
    actions: <Widget>[SignOutButton(onPressed: () => signOut(ref))],
  );
}
