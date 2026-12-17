import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:school_api_client/school_api_client.dart';
import 'package:school_platform/core/tenancy/current_user_repository.dart';

import '../../support/fake_http_adapter.dart';

void main() {
  late FakeHttpAdapter adapter;
  late CurrentUserRepository repository;

  void setUpWith(List<CannedResponse> responses) {
    adapter = FakeHttpAdapter(responses);
    final SchoolApiClient client = SchoolApiClient(
      basePathOverride: 'https://api.example.invalid/api/v1',
    );
    client.dio.httpClientAdapter = adapter;
    repository = CurrentUserRepository(client.getDefaultApi());
  }

  test('parsesUserWithNullFullName', () async {
    setUpWith(<CannedResponse>[
      CannedResponse(
        200,
        currentUserJson(
          userId: 42,
          fullName: null,
          memberships: <Map<String, Object?>>[
            membershipJson(3, 'Alpha School', <String>[
              'SCHOOL_ADMIN',
              'TEACHER',
            ]),
          ],
        ),
      ),
    ]);

    final CurrentUser user = await repository.fetch();

    expect(user.userId, 42);
    expect(user.fullName, isNull);
    expect(user.platformAdmin, isFalse);
    expect(user.memberships.single.schoolId, 3);
    expect(user.memberships.single.schoolName, 'Alpha School');
    expect(user.memberships.single.roles.toList(), <String>[
      'SCHOOL_ADMIN',
      'TEACHER',
    ]);
    expect(user.memberships.single.status, 'ACTIVE');
  });

  test('parsesPlatformAdmin', () async {
    setUpWith(<CannedResponse>[
      CannedResponse(200, currentUserJson(platformAdmin: true)),
    ]);

    final CurrentUser user = await repository.fetch();

    expect(user.platformAdmin, isTrue);
    expect(user.memberships, isEmpty);
  });

  test('sendsNoSchoolHeader', () async {
    setUpWith(<CannedResponse>[CannedResponse(200, currentUserJson())]);

    await repository.fetch();

    final RequestOptions request = adapter.requests.single;
    expect(request.method, 'GET');
    expect(request.uri.path, '/api/v1/me');
    expect(
      request.headers.keys.map((String k) => k.toLowerCase()),
      isNot(contains('x-school-id')),
    );
  });

  test('mapsAccountInactive', () async {
    setUpWith(<CannedResponse>[
      const CannedResponse(403, <String, Object?>{
        'type': 'about:blank',
        'title': 'Forbidden',
        'status': 403,
        'code': 'ACCOUNT_INACTIVE',
      }, contentType: 'application/problem+json'),
    ]);

    await expectLater(
      repository.fetch(),
      throwsA(isA<AccountInactiveException>()),
    );
  });

  test('otherErrorsAreRethrown', () async {
    setUpWith(<CannedResponse>[
      const CannedResponse(403, <String, Object?>{
        'type': 'about:blank',
        'title': 'Forbidden',
        'status': 403,
        'code': 'PERMISSION_DENIED',
      }, contentType: 'application/problem+json'),
    ]);

    await expectLater(repository.fetch(), throwsA(isA<DioException>()));
  });
}
