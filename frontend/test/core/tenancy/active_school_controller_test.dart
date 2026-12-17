import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:school_api_client/school_api_client.dart';
import 'package:school_platform/core/network/api_client_provider.dart';
import 'package:school_platform/core/tenancy/active_school_controller.dart';
import 'package:school_platform/core/tenancy/current_user_repository.dart';

import '../../support/fake_http_adapter.dart';

void main() {
  late FakeHttpAdapter adapter;
  late ProviderContainer container;

  ProviderContainer createContainer(List<CannedResponse> responses) {
    adapter = FakeHttpAdapter(responses);
    container = ProviderContainer(
      overrides: [
        schoolApiClientProvider.overrideWith((Ref ref) {
          final SchoolApiClient client = SchoolApiClient(
            basePathOverride: 'https://api.example.invalid/api/v1',
          );
          client.dio.httpClientAdapter = adapter;
          return client;
        }),
      ],
    );
    addTearDown(container.dispose);
    // Keep the controller alive like a mounted widget would.
    container.listen<int?>(activeSchoolControllerProvider, (_, _) {});
    return container;
  }

  Future<void> loadMe() => container.read(currentUserProvider.future);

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
    createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha]),
    ]);
    expect(active(), isNull);

    await loadMe();

    expect(active(), 1);
  });

  test('noSelectionWithSeveral', () async {
    createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha, beta]),
    ]);

    await loadMe();

    expect(active(), isNull);
    controller().select(2);
    expect(active(), 2);
  });

  test('selectRejectsUnknownSchool', () async {
    createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha, beta]),
    ]);
    await loadMe();

    expect(() => controller().select(99), throwsArgumentError);
    expect(active(), isNull);
  });

  test('selectRejectsBeforeMeLoaded', () async {
    createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha]),
    ]);

    expect(() => controller().select(1), throwsArgumentError);
  });

  test('keepsSelectionAfterRefresh', () async {
    createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha, beta]),
    ]);
    await loadMe();
    controller().select(2);

    await refreshMe();

    expect(active(), 2);
    expect(adapter.requests, hasLength(2));
  });

  test('clearsWhenSchoolRemoved', () async {
    createContainer(<CannedResponse>[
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
    createContainer(<CannedResponse>[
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
    createContainer(<CannedResponse>[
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
    createContainer(<CannedResponse>[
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
    createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha]),
    ]);
    await loadMe();
    expect(active(), 1);

    adapter.enqueue(<CannedResponse>[me()]);
    controller().onSchoolAccessDenied();

    // Stale /me still lists Alpha, but it must not be auto-selected again.
    expect(container.read(currentUserProvider).isLoading, isTrue);
    expect(active(), isNull);
    await loadMe();
    expect(adapter.requests, hasLength(2));
    expect(active(), isNull);
  });

  test('singleMembershipDenialReselectsWhenStillListed', () async {
    createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha]),
    ]);
    await loadMe();
    expect(active(), 1);

    controller().onSchoolAccessDenied();
    expect(active(), isNull);
    await loadMe();

    expect(adapter.requests, hasLength(2));
    expect(active(), 1);
  });

  test('freshMeReArmsDenialRefetchWithoutSelect', () async {
    createContainer(<CannedResponse>[
      me(memberships: <Map<String, Object?>>[alpha]),
    ]);
    await loadMe();
    expect(active(), 1);

    // First denial: one refetch; /me still lists Alpha, auto-selected again.
    controller().onSchoolAccessDenied();
    await loadMe();
    expect(adapter.requests, hasLength(2));
    expect(active(), 1);

    // A later denial (select() never called) refetches once more.
    adapter.enqueue(<CannedResponse>[me()]);
    controller().onSchoolAccessDenied();
    controller().onSchoolAccessDenied();
    await loadMe();
    expect(adapter.requests, hasLength(3));
    expect(active(), isNull);
  });

  test('requireActiveSchoolIdThrowsWhenNone', () async {
    createContainer(<CannedResponse>[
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
    createContainer(<CannedResponse>[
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
