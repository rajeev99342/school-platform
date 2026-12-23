import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:school_api_client/school_api_client.dart';

import '../core/auth/auth_controller.dart';
import '../core/auth/auth_state.dart';
import '../core/tenancy/active_role_controller.dart';
import '../core/tenancy/active_school_controller.dart';
import '../core/tenancy/current_user_repository.dart';
import '../core/tenancy/school_preference_store.dart';
import '../features/academic_structure/presentation/screens/academic_structure_screen.dart';
import '../features/dashboard/presentation/account_screen.dart';
import '../features/dashboard/presentation/role_home_screen.dart';
import '../features/platform_admin/presentation/platform_home_screen.dart';
import '../features/school_profile/presentation/screens/school_profile_screen.dart';
import '../features/school_switcher/presentation/school_switcher_screen.dart';
import '../features/shell/presentation/role_shell.dart';
import '../features/sign_in/presentation/sign_in_screen.dart';
import '../features/sign_in/presentation/splash_screen.dart';
import '../features/sign_in/presentation/status_screens.dart';
import 'pending_location.dart';
import 'route_guards.dart';
import 'routes.dart';

/// Reads the guard inputs from the providers.
GuardSnapshot readGuardSnapshot(Ref ref) {
  final AuthState auth = ref.read(authControllerProvider);
  switch (auth) {
    case AuthRestoring():
    case Authenticating():
      return const GuardSnapshot(session: SessionPhase.restoring);
    case SignedOut(:final SignedOutReason reason):
      return GuardSnapshot(
        session: SessionPhase.signedOut,
        explicitSignOut: reason == SignedOutReason.signedOut,
      );
    case SignedIn():
      break;
  }
  final AsyncValue<CurrentUser>? me = ref.read(currentUserStateProvider);
  final AsyncValue<int?> preference = ref.read(schoolPreferenceProvider);
  if (me == null ||
      (!me.hasValue && !me.hasError) ||
      (!preference.hasValue && !preference.hasError)) {
    return const GuardSnapshot(session: SessionPhase.signedIn);
  }
  if (me.hasError) {
    return GuardSnapshot(
      session: SessionPhase.signedIn,
      me: me.error is AccountInactiveException
          ? MePhase.accountInactive
          : MePhase.failed,
    );
  }
  final CurrentUser user = me.requireValue;
  return GuardSnapshot(
    session: SessionPhase.signedIn,
    me: MePhase.ready,
    platformAdmin: user.platformAdmin,
    membershipCount: user.memberships.length,
    activeSchoolId: ref.read(activeSchoolControllerProvider),
    activeRole: ref.read(activeRoleProvider),
  );
}

/// Bridges provider changes to go_router's `refreshListenable` and keeps
/// the guard inputs alive.
class RouterRefresh extends ChangeNotifier {
  RouterRefresh(Ref ref) {
    void notify(Object? _, Object? _) => notifyListeners();
    ref.listen<AuthState>(authControllerProvider, notify);
    ref.listen<AsyncValue<CurrentUser>?>(currentUserStateProvider, notify);
    ref.listen<AsyncValue<int?>>(schoolPreferenceProvider, notify);
    ref.listen<int?>(activeSchoolControllerProvider, notify);
    ref.listen<String?>(activeRoleProvider, notify);
  }
}

/// Applies [redirectFor] and keeps or consumes the pending location.
///
/// When the pending location is used, [navigate] makes it the router's
/// current location (go_router re-evaluates redirects from the last
/// navigated location on every refresh, so a redirect alone would be lost).
String? guardRedirect(
  Ref ref,
  Uri location, {
  void Function(String location)? navigate,
}) {
  final GuardSnapshot snapshot = readGuardSnapshot(ref);
  final PendingLocation pending = ref.read(pendingLocationProvider);
  final String? saved = pending.value;
  final String? target = redirectFor(location, snapshot, pending: saved);
  final bool ready =
      snapshot.session == SessionPhase.signedIn && snapshot.me == MePhase.ready;
  if (target != null && !ready) {
    final String? keep = pendingLocationFor(location, snapshot);
    if (keep != null) {
      pending.save(keep);
    }
  }
  if (snapshot.explicitSignOut) {
    pending.clear();
  }
  if (ready && (snapshot.activeSchoolId != null || snapshot.platformAdmin)) {
    // Fully routed: the pending location is used now or dropped.
    pending.clear();
    if (saved != null && target == saved && navigate != null) {
      scheduleMicrotask(() => navigate(saved));
    }
  }
  return target;
}

GoRouter createAppRouter(Ref ref, {String initialLocation = '/'}) {
  final RouterRefresh refresh = RouterRefresh(ref);
  ref.onDispose(refresh.dispose);
  late final GoRouter router;
  router = GoRouter(
    initialLocation: initialLocation,
    refreshListenable: refresh,
    redirect: (BuildContext context, GoRouterState state) =>
        guardRedirect(ref, state.uri, navigate: (String to) => router.go(to)),
    errorBuilder: (BuildContext context, GoRouterState state) =>
        const NotAvailableScreen(),
    routes: <RouteBase>[
      GoRoute(path: '/', builder: (_, _) => const SplashScreen()),
      GoRoute(path: AppRoutes.splash, builder: (_, _) => const SplashScreen()),
      GoRoute(
        path: AppRoutes.authCallback,
        builder: (_, _) => const SplashScreen(),
      ),
      GoRoute(path: AppRoutes.signIn, builder: (_, _) => const SignInScreen()),
      GoRoute(
        path: AppRoutes.accountBlocked,
        builder: (_, _) => const AccountBlockedScreen(),
      ),
      GoRoute(
        path: AppRoutes.noSchoolAccess,
        builder: (_, _) => const NoSchoolAccessScreen(),
      ),
      GoRoute(path: AppRoutes.error, builder: (_, _) => const MeErrorScreen()),
      GoRoute(
        path: AppRoutes.notAvailable,
        builder: (_, _) => const NotAvailableScreen(),
      ),
      GoRoute(
        path: AppRoutes.selectSchool,
        builder: (_, GoRouterState state) => SchoolSwitcherScreen(
          requestedSchoolId: requestedSchoolIdOf(state.uri),
        ),
      ),
      GoRoute(
        path: AppRoutes.platform,
        builder: (_, _) => const PlatformHomeScreen(),
      ),
      for (final String group in AppRoutes.roleGroups)
        ShellRoute(
          builder: (BuildContext context, GoRouterState state, Widget child) =>
              RoleShell(group: group, location: state.uri.path, child: child),
          routes: <RouteBase>[
            GoRoute(
              path: group,
              builder: (_, _) => const RoleHomeScreen(),
              routes: <RouteBase>[
                GoRoute(
                  path: AppRoutes.accountSegment,
                  builder: (_, _) => const AccountScreen(),
                ),
                if (AppRoutes.academicsPageGroups.contains(group))
                  GoRoute(
                    path: AppRoutes.academicsSegment,
                    builder: (_, _) => const AcademicStructureScreen(),
                  ),
                if (AppRoutes.schoolPageGroups.contains(group))
                  GoRoute(
                    path: AppRoutes.schoolSegment,
                    builder: (_, _) => const SchoolProfileScreen(),
                  ),
              ],
            ),
          ],
        ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
}

/// The app's router; one per [ProviderScope] (no global router).
final Provider<GoRouter> appRouterProvider = Provider<GoRouter>(
  (Ref ref) => createAppRouter(ref),
);
