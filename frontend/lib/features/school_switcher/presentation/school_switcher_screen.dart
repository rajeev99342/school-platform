import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../app/routes.dart';
import '../../../core/l10n/strings.dart';
import '../../../core/tenancy/active_school_controller.dart';
import '../../../core/tenancy/current_user_repository.dart';
import '../../sign_in/presentation/sign_out_action.dart';

/// School picker: lists only the schools `/me` returns (FR-IDENT-03).
///
/// A `schoolId` query parameter (deep link) pre-selects that school only if
/// `/me` lists it and the server has not denied it in this session; anything
/// else is ignored, so no request is ever sent with an unlisted id.
class SchoolSwitcherScreen extends ConsumerStatefulWidget {
  const SchoolSwitcherScreen({super.key, this.requestedSchoolId});

  /// Raw `schoolId` query value, untrusted.
  final String? requestedSchoolId;

  @override
  ConsumerState<SchoolSwitcherScreen> createState() =>
      _SchoolSwitcherScreenState();
}

class _SchoolSwitcherScreenState extends ConsumerState<SchoolSwitcherScreen> {
  String? _handledLink;
  bool _linkHandled = false;

  @override
  void didUpdateWidget(SchoolSwitcherScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.requestedSchoolId != widget.requestedSchoolId) {
      _linkHandled = false;
    }
  }

  /// An explicit tap: lifts an earlier denial of [schoolId] (ADR-022).
  void _choose(int schoolId) {
    ref.read(activeSchoolControllerProvider.notifier).switchTo(schoolId);
    // Leave the picker; the guards choose the role home.
    context.go('/');
  }

  void _applyLink(CurrentUser user) {
    if (_linkHandled) {
      return;
    }
    _linkHandled = true;
    _handledLink = widget.requestedSchoolId;
    final int? id = int.tryParse(widget.requestedSchoolId ?? '');
    if (id == null ||
        !user.memberships.any((Membership m) => m.schoolId == id)) {
      return; // Unlisted or malformed: ignored.
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _handledLink != widget.requestedSchoolId) {
        return;
      }
      // A link never lifts a server denial; the user must tap the school.
      if (ref
          .read(activeSchoolControllerProvider.notifier)
          .selectFromLink(id)) {
        context.go('/');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final CurrentUser? user = ref.watch(currentUserStateProvider)?.value;
    final int? active = ref.watch(activeSchoolControllerProvider);
    if (user != null) {
      _applyLink(user);
    }
    final List<Membership> schools =
        user?.memberships.toList() ?? <Membership>[];
    return Scaffold(
      appBar: AppBar(
        title: const Text(Strings.selectSchoolTitle),
        actions: <Widget>[
          IconButton(
            tooltip: Strings.signOut,
            icon: const Icon(Icons.logout),
            onPressed: () => signOut(ref),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: <Widget>[
              for (final Membership school in schools)
                Card(
                  child: ListTile(
                    key: Key('school-${school.schoolId}'),
                    leading: const Icon(Icons.apartment_outlined),
                    title: Text(school.schoolName),
                    selected: school.schoolId == active,
                    trailing: school.schoolId == active
                        ? const Icon(Icons.check)
                        : null,
                    onTap: () => _choose(school.schoolId),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Parses the deep-link parameter from a location.
String? requestedSchoolIdOf(Uri location) =>
    location.queryParameters[AppRoutes.schoolIdParam];
