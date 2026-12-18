import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/auth/auth_controller.dart';
import '../../../core/auth/auth_state.dart';
import '../../../core/l10n/strings.dart';
import '../../../shared/widgets/gate_scaffold.dart';

/// Sign-in: one button that opens the identity provider in the system
/// browser. There is no password field here (ADR-021).
class SignInScreen extends ConsumerWidget {
  const SignInScreen({super.key});

  static String? bannerFor(AuthState state) => switch (state) {
    SignedOut(reason: SignedOutReason.signedOut) => Strings.signedOutBanner,
    SignedOut(reason: SignedOutReason.expired) => Strings.expiredBanner,
    SignedOut(reason: SignedOutReason.failed) => Strings.failedBanner,
    _ => null,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AuthState state = ref.watch(authControllerProvider);
    final bool busy = state is Authenticating;
    return GateScaffold(
      icon: Icons.school_outlined,
      title: Strings.appName,
      banner: bannerFor(state),
      body: Strings.signInIntro,
      actions: <Widget>[
        FilledButton.icon(
          key: const Key('sign-in-button'),
          onPressed: busy
              ? null
              : () => ref.read(authControllerProvider.notifier).signIn(),
          icon: const Icon(Icons.login),
          label: const Text(Strings.signIn),
        ),
      ],
    );
  }
}
