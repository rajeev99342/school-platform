import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:school_api_client/school_api_client.dart';
import 'package:school_platform/core/auth/auth_controller.dart';
import 'package:school_platform/core/tenancy/active_school_controller.dart';
import 'package:school_platform/core/tenancy/current_user_repository.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/test_container.dart';

void main() {
  late FakeHttpAdapter adapter;
  late ProviderContainer container;

  Future<ProviderContainer> createContainer(
    List<CannedResponse> responses,
  ) async {
    adapter = FakeHttpAdapter(responses);
    container = TestHarness(adapter: adapter).container();
    await signInNow(container);
    // Keep the controller alive like a mounted widget would.
    container.listen<int?>(activeSchoolControllerProvider, (_, _) {});
    return container;
  }

  Future<void> loadMe() => container.read(
    currentUserProvider(container.read(sessionKeyProvider)!).future,
  );

  Future<void> refreshMe() async {
    container.invalidate(currentUserProvider);
    await loadMe();
  }

  int? active() => container.read(activeSchoolControllerProvider);

  ActiveSchoolController controller() =>
      container.read(activeSchoolControllerProvider.notifier);

  CannedResponse me({
    int userId = 7,
    List<Map<String, Object?>> memberships = const <Map<String, Object?>>[],
  }) => CannedResponse(
    200,
    currentUserJson(userId: userId, memberships: memberships),
  );

  final Map<String, Object?> alpha = membershipJson(1, 'Alpha School');
  final Map<String, Object?> beta = membershipJson(2, 'Beta School', <String>[
    'PRINCIPAL',
  ]);

  test('autoSelectsSingleMembership', () async {
    await createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha]),
    ]);
    expect(active(), isNull);

    await loadMe();

    expect(active(), 1);
  });

  test('noSelectionWithSeveral', () async {
    await createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha, beta]),
    ]);

    await loadMe();

    expect(active(), isNull);
    controller().select(2);
    expect(active(), 2);
  });

  test('selectRejectsUnknownSchool', () async {
    await createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha, beta]),
    ]);
    await loadMe();

    expect(() => controller().select(99), throwsArgumentError);
    expect(active(), isNull);
  });

  test('selectRejectsBeforeMeLoaded', () async {
    await createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha]),
    ]);

    expect(() => controller().select(1), throwsArgumentError);
  });

  test('keepsSelectionAfterRefresh', () async {
    await createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha, beta]),
    ]);
    await loadMe();
    controller().select(2);

    await refreshMe();

    expect(active(), 2);
    expect(adapter.requests, hasLength(2));
  });

  test('clearsWhenSchoolRemoved', () async {
    await createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha, beta]),
    ]);
    await loadMe();
    controller().select(2);

    adapter.enqueue(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha, membershipJson(3, 'C')]),
    ]);
    await refreshMe();

    expect(active(), isNull);
  });

  test('clearsWhenNoMemberships', () async {
    await createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha]),
    ]);
    await loadMe();
    expect(active(), 1);

    adapter.enqueue(<CannedResponse>[me()]);
    await refreshMe();

    expect(active(), isNull);
    expect(() => controller().select(1), throwsArgumentError);
  });

  test('resetsWhenUserChanges', () async {
    await createContainer(<CannedResponse>[
      me(userId: 7, memberships: <Map<String, Object?>>[alpha, beta]),
    ]);
    await loadMe();
    controller().select(1);

    adapter.enqueue(<CannedResponse>[
      me(userId: 8, memberships: <Map<String, Object?>>[alpha, beta]),
    ]);
    await refreshMe();

    expect(active(), isNull);
  });

  test('accessDeniedClearsAndRefetchesOnce', () async {
    await createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha, beta]),
    ]);
    await loadMe();
    controller().select(1);
    expect(adapter.requests, hasLength(1));

    controller().onSchoolAccessDenied();
    expect(active(), isNull);
    // A second denial while the refetch is pending: no extra /me request.
    controller().onSchoolAccessDenied();
    await loadMe();
    expect(adapter.requests, hasLength(2));
    expect(active(), isNull);

    // A fresh selection still works, and a later denial refetches once.
    controller().select(2);
    controller().onSchoolAccessDenied();
    await loadMe();
    expect(adapter.requests, hasLength(3));
    expect(active(), isNull);
  });

  test('singleMembershipDenialStaysClearedDuringRefetch', () async {
    await createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha]),
    ]);
    await loadMe();
    expect(active(), 1);

    adapter.enqueue(<CannedResponse>[me()]);
    controller().onSchoolAccessDenied();

    // Stale /me still lists Alpha, but it must not be auto-selected again.
    expect(container.read(currentUserStateProvider)!.isLoading, isTrue);
    expect(active(), isNull);
    await loadMe();
    expect(adapter.requests, hasLength(2));
    expect(active(), isNull);
  });

  test('deniedSchoolNotAutoSelectedAgainUntilExplicitSelect', () async {
    await createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha]),
    ]);
    await loadMe();
    expect(active(), 1);

    controller().onSchoolAccessDenied(1);
    expect(active(), isNull);
    await loadMe();

    // ADR-022: still listed, but denied in this session: no auto-select.
    expect(adapter.requests, hasLength(2));
    expect(active(), isNull);

    controller().select(1);
    expect(active(), 1);
  });

  test('laterDenialRefetchesOnceMore', () async {
    await createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha]),
    ]);
    await loadMe();
    expect(active(), 1);

    // First denial: one refetch; /me still lists Alpha but it stays
    // unselected (ADR-022) until the user selects it.
    controller().onSchoolAccessDenied();
    await loadMe();
    expect(adapter.requests, hasLength(2));
    expect(active(), isNull);
    controller().select(1);

    // A later denial refetches once more.
    adapter.enqueue(<CannedResponse>[me()]);
    controller().onSchoolAccessDenied();
    controller().onSchoolAccessDenied();
    await loadMe();
    expect(adapter.requests, hasLength(3));
    expect(active(), isNull);
  });

  test(
    'denialThenFreshMeReArmsTheRefetchWithoutSelect (S-04, V6-03)',
    () async {
      await createContainer(<CannedResponse>[
        me(memberships: <Map<String, Object?>>[alpha]),
        // After the first denial: Alpha removed, Beta added (auto-selected).
        me(memberships: <Map<String, Object?>>[beta]),
        me(),
      ]);
      await loadMe();
      expect(active(), 1);

      controller().onSchoolAccessDenied(1);
      await loadMe();
      expect(adapter.requests, hasLength(2));
      expect(active(), 2, reason: 'fresh /me, no select()');

      // A later denial (no select() in between) refetches /me once more.
      controller().onSchoolAccessDenied(2);
      await loadMe();
      expect(adapter.requests, hasLength(3));
      expect(active(), isNull);
    },
  );

  test('aLinkNeverLiftsADenial (INFO-1)', () async {
    await createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha, beta]),
      me(memberships: <Map<String, Object?>>[alpha, beta]),
    ]);
    await loadMe();
    controller().select(1);
    controller().onSchoolAccessDenied(1);
    await loadMe();

    expect(controller().selectFromLink(1), isFalse);
    expect(active(), isNull);
    expect(controller().selectFromLink(99), isFalse, reason: 'unlisted');
    expect(controller().selectFromLink(2), isTrue);
    expect(active(), 2);

    // Only an explicit select (a tap) lifts the denial.
    controller().select(1);
    expect(active(), 1);
  });

  test('requireActiveSchoolIdThrowsWhenNone', () async {
    await createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha, beta]),
    ]);
    // Like a repository: holds its Ref and reads the id at request time.
    final Provider<int Function()> schoolIdForRequest =
        Provider<int Function()>(
          (Ref ref) =>
              () => requireActiveSchoolId(ref),
        );
    await loadMe();
    final int Function() schoolId = container.read(schoolIdForRequest);

    expect(schoolId, throwsA(isA<NoActiveSchoolException>()));

    controller().select(2);
    expect(schoolId(), 2);
  });

  test('activeMembershipFollowsSelection', () async {
    await createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha, beta]),
    ]);
    await loadMe();
    expect(container.read(activeMembershipProvider), isNull);

    controller().select(2);
    final Membership? selected = container.read(activeMembershipProvider);
    expect(selected?.schoolName, 'Beta School');
    expect(selected?.roles.toList(), <String>['PRINCIPAL']);

    controller().clear();
    expect(container.read(activeMembershipProvider), isNull);
  });
}
