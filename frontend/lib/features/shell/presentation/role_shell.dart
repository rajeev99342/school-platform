import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../app/role_navigation.dart';
import '../../../core/l10n/strings.dart';
import '../../../core/tenancy/active_school_controller.dart';
import '../../school_switcher/presentation/school_switcher_menu.dart';
import '../../sign_in/presentation/sign_out_action.dart';
import 'role_switcher_menu.dart';

/// Shell of a role route group: navigation bar on narrow screens, rail on
/// wide ones; school and role switchers and sign-out in the app bar.
class RoleShell extends ConsumerWidget {
  const RoleShell({
    super.key,
    required this.group,
    required this.location,
    required this.child,
  });

  static const double wideBreakpoint = 720;

  final String group;
  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Membership? school = ref.watch(activeMembershipProvider);
    final List<RoleNavItem> items = navItemsFor(group);
    final int selected = _selectedIndex(items);
    void go(int index) => context.go(items[index].path);
    final bool wide = MediaQuery.sizeOf(context).width >= wideBreakpoint;

    final AppBar appBar = AppBar(
      title: Text(school?.schoolName ?? Strings.appName),
      actions: <Widget>[
        const SchoolSwitcherMenu(),
        const RoleSwitcherMenu(),
        IconButton(
          key: const Key('shell-sign-out'),
          tooltip: Strings.signOut,
          icon: const Icon(Icons.logout),
          onPressed: () => signOut(ref),
        ),
      ],
    );

    if (wide) {
      return Scaffold(
        appBar: appBar,
        body: Row(
          children: <Widget>[
            NavigationRail(
              selectedIndex: selected,
              onDestinationSelected: go,
              labelType: NavigationRailLabelType.all,
              destinations: <NavigationRailDestination>[
                for (final RoleNavItem item in items)
                  NavigationRailDestination(
                    icon: Icon(item.icon),
                    label: Text(item.label),
                  ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: child),
          ],
        ),
      );
    }
    return Scaffold(
      appBar: appBar,
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,
        onDestinationSelected: go,
        destinations: <NavigationDestination>[
          for (final RoleNavItem item in items)
            NavigationDestination(icon: Icon(item.icon), label: item.label),
        ],
      ),
    );
  }

  int _selectedIndex(List<RoleNavItem> items) {
    for (int i = items.length - 1; i >= 0; i--) {
      if (location == items[i].path) {
        return i;
      }
    }
    return 0;
  }
}
