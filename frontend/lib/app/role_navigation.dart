import 'package:material_ui/material_ui.dart';

import '../core/l10n/strings.dart';
import 'routes.dart';

/// Route group of each school role (ADR-022). UX only: the backend
/// authorizes every request.
const Map<String, String> roleRouteGroups = <String, String>{
  'SCHOOL_ADMIN': AppRoutes.admin,
  'PRINCIPAL': AppRoutes.principal,
  'TEACHER': AppRoutes.teacher,
  'NON_TEACHING_STAFF': AppRoutes.staff,
  'STUDENT': AppRoutes.student,
  'PARENT': AppRoutes.parent,
};

/// Home of [role], or null for an unknown role.
String? roleHome(String? role) => role == null ? null : roleRouteGroups[role];

/// One navigation destination of the role shell.
class RoleNavItem {
  const RoleNavItem(this.label, this.icon, this.path);

  final String label;
  final IconData icon;
  final String path;
}

/// Navigation of a role group: Home, the feature pages of the group, and
/// Account. The School item is in `/admin` and `/principal` only (ADR-027).
List<RoleNavItem> navItemsFor(String group) => <RoleNavItem>[
  RoleNavItem(Strings.home, Icons.home_outlined, group),
  if (AppRoutes.schoolPageGroups.contains(group))
    RoleNavItem(
      Strings.school,
      Icons.apartment_outlined,
      AppRoutes.schoolOf(group),
    ),
  if (AppRoutes.academicsPageGroups.contains(group))
    RoleNavItem(
      Strings.academics,
      Icons.menu_book_outlined,
      AppRoutes.academicsOf(group),
    ),
  RoleNavItem(
    Strings.account,
    Icons.person_outline,
    AppRoutes.accountOf(group),
  ),
];
