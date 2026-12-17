import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/auth/auth_controller.dart';
import '../../../core/auth/auth_state.dart';
import '../../../core/l10n/strings.dart';
import '../../../shared/widgets/gate_scaffold.dart';
import 'sign_out_action.dart';

/// Shown while the session is restored, sign-in runs or `/me` loads.
///
/// If loading takes long while a session exists, a sign-out action appears
/// so the user is never stuck on a spinner (S6-06).
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  /// How long the spinner shows before the sign-out action appears.
  static const Duration signOutDelay = Duration(seconds: 8);

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  Timer? _timer;
  bool _slow = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer(SplashScreen.signOutDelay, () {
      if (mounted) {
        setState(() => _slow = true);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool hasSession = ref.watch(authControllerProvider) is SignedIn;
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            const Text(Strings.loading),
            if (_slow && hasSession) ...<Widget>[
              const SizedBox(height: 24),
              SignOutButton(
                key: const Key('splash-sign-out'),
                label: Strings.signOut,
                onPressed: () => signOut(ref),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
