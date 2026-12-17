import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/auth/auth_controller.dart';

/// Signs out; local state is cleared before any network call (ADR-021).
void signOut(WidgetRef ref) {
  ref.read(authControllerProvider.notifier).signOut();
}
