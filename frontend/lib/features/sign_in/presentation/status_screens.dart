import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/errors/error_messages.dart';
import '../../../core/l10n/strings.dart';
import '../../../core/tenancy/current_user_repository.dart';
import '../../../shared/widgets/gate_scaffold.dart';
import 'sign_out_action.dart';

/// `ACCOUNT_INACTIVE`: generic wording (never "locked" or "disabled"),
/// sign-out only, no automatic retry.
class AccountBlockedScreen extends ConsumerWidget {
  const AccountBlockedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => GateScaffold(
    icon: Icons.info_outline,
    title: Strings.accountBlockedTitle,
    body: Strings.accountBlockedBody,
    actions: <Widget>[SignOutButton(onPressed: () => signOut(ref))],
  );
}

/// No school membership: the Q-ONB-7 text; names no schools.
class NoSchoolAccessScreen extends ConsumerWidget {
  const NoSchoolAccessScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => GateScaffold(
    icon: Icons.domain_disabled_outlined,
    title: Strings.noSchoolTitle,
    body: Strings.noSchoolBody,
    actions: <Widget>[SignOutButton(onPressed: () => signOut(ref))],
  );
}

/// Unknown page, or a page the active role cannot use.
class NotAvailableScreen extends ConsumerWidget {
  const NotAvailableScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => GateScaffold(
    icon: Icons.block_outlined,
    title: Strings.notAvailableTitle,
    body: Strings.notAvailableBody,
    actions: <Widget>[
      FilledButton(
        onPressed: () => context.go('/'),
        child: const Text(Strings.goHome),
      ),
      SignOutButton(onPressed: () => signOut(ref)),
    ],
  );
}

/// `/me` failed (other than `ACCOUNT_INACTIVE`). The message is chosen by
/// error kind only; server text is never shown. Retry is manual.
class MeErrorScreen extends ConsumerWidget {
  const MeErrorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Object? error = ref.watch(currentUserStateProvider)?.error;
    return GateScaffold(
      icon: Icons.error_outline,
      title: Strings.errorTitle,
      body: userErrorMessage(userErrorKind(error)),
      actions: <Widget>[
        FilledButton(
          key: const Key('retry-button'),
          onPressed: () => ref.invalidate(currentUserProvider),
          child: const Text(Strings.tryAgain),
        ),
        SignOutButton(onPressed: () => signOut(ref)),
      ],
    );
  }
}
