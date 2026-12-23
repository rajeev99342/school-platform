import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:school_api_client/school_api_client.dart';
import 'package:school_platform/core/errors/api_failure.dart';
import 'package:school_platform/features/platform_admin/data/platform_school_repository.dart';
import 'package:school_platform/features/platform_admin/domain/platform_school_form.dart';
import 'package:school_platform/shared/school_config/campus_form.dart';
import 'package:school_platform/shared/school_config/profile_form.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/platform_fixtures.dart';

void main() {
  late FakeHttpAdapter adapter;
  late PlatformSchoolRepository repository;

  void setUpWith(List<CannedResponse> responses) {
    adapter = FakeHttpAdapter(responses);
    final SchoolApiClient client = SchoolApiClient(
      basePathOverride: 'https://api.example.invalid/api/v1',
    );
    client.dio.httpClientAdapter = adapter;
    repository = PlatformSchoolRepository(client.getDefaultApi());
  }

  RequestOptions lastRequest() => adapter.requests.last;
  Map<String, Object?> lastBody() =>
      jsonDecode(adapter.bodies.last!) as Map<String, Object?>;
  bool hasSchoolHeader(RequestOptions r) =>
      r.headers.keys.any((String k) => k.toLowerCase() == 'x-school-id');

  group('requests (never X-School-Id)', () {
    test('listSchools reads one server page of 20', () async {
      setUpWith(<CannedResponse>[
        CannedResponse(
          200,
          platformPageJson(
            <Map<String, Object?>>[
              platformSchoolJson(),
              platformSchoolJson(id: 2, name: 'Synthetic Senior School'),
            ],
            page: 1,
            totalPages: 3,
          ),
        ),
      ]);

      final PlatformSchoolPage page = await repository.listSchools(page: 1);

      expect(page.items.map((PlatformSchool s) => s.profile.id), <int>[1, 2]);
      expect(page.page.totalPages, 3);
      expect(lastRequest().method, 'GET');
      expect(lastRequest().uri.path, '/api/v1/platform/schools');
      expect(lastRequest().uri.queryParameters, <String, String>{
        'page': '1',
        'size': '20',
      });
      expect(hasSchoolHeader(lastRequest()), isFalse);
    });

    test(
      'a school without a default campus is read (defaultCampus null)',
      () async {
        setUpWith(<CannedResponse>[
          CannedResponse(200, platformSchoolJson(id: 5, campus: null)),
        ]);
        final PlatformSchool school = await repository.getSchool(5);
        expect(school.defaultCampus, isNull);
        expect(lastRequest().uri.path, '/api/v1/platform/schools/5');
        expect(hasSchoolHeader(lastRequest()), isFalse);
      },
    );

    test('createSchool is JSON: required fields, defaults, E.164 phone; '
        'empty optional fields are left out', () async {
      setUpWith(<CannedResponse>[CannedResponse(201, platformSchoolJson())]);
      final Map<String, String> values = <String, String>{
        ...newSchoolFormValues(),
        ProfileFields.name: 'Synthetic Public School',
        ProfileFields.shortName: 'SPS',
        ProfileFields.contactPhone: '98765 43210',
        CampusFields.line1: '1 Synthetic Road',
        CampusFields.city: 'Bengaluru',
        CampusFields.state: 'KA',
        CampusFields.pinCode: '560001',
      };

      await repository.createSchool(platformSchoolCreate(values));

      expect(lastRequest().method, 'POST');
      expect(lastRequest().uri.path, '/api/v1/platform/schools');
      expect(lastRequest().contentType, 'application/json');
      expect(hasSchoolHeader(lastRequest()), isFalse);
      expect(lastBody(), <String, Object?>{
        'name': 'Synthetic Public School',
        'shortName': 'SPS',
        'board': 'CBSE',
        'contactPhone': '+919876543210',
        'timezone': 'Asia/Kolkata',
        'address': <String, Object?>{
          'line1': '1 Synthetic Road',
          'city': 'Bengaluru',
          'state': 'KA',
          'pinCode': '560001',
        },
      });
      expect(lastBody().containsKey('code'), isFalse);
      expect(lastBody().containsKey('status'), isFalse);
    });

    test('updateSchool is a merge patch with version and only the changed '
        'profile fields', () async {
      setUpWith(<CannedResponse>[
        CannedResponse(200, platformSchoolJson(version: 4)),
      ]);
      final PlatformSchool school = platformSchoolOf(platformSchoolJson());
      final Map<String, String> values = <String, String>{
        ...platformSchoolFormValues(school),
        ProfileFields.shortName: '',
        ProfileFields.website: 'https://synthetic.example.invalid',
      };

      await repository.updateSchool(1, platformProfilePatch(school, values)!);

      expect(lastRequest().method, 'PATCH');
      expect(lastRequest().uri.path, '/api/v1/platform/schools/1');
      expect(lastRequest().contentType, 'application/merge-patch+json');
      expect(hasSchoolHeader(lastRequest()), isFalse);
      expect(lastBody(), <String, Object?>{
        'version': 3,
        'shortName': '',
        'website': 'https://synthetic.example.invalid',
      });
    });

    test('suspend sends version, status and the reason; reactivate without '
        'a reason leaves it out', () async {
      setUpWith(<CannedResponse>[CannedResponse(200, platformSchoolJson())]);
      final PlatformSchool school = platformSchoolOf(platformSchoolJson());

      await repository.updateSchool(
        1,
        platformStatusPatch(
          school,
          SchoolStatus.SUSPENDED,
          reason: 'Unpaid invoice',
        ),
      );
      expect(lastBody(), <String, Object?>{
        'version': 3,
        'status': 'SUSPENDED',
        'statusReason': 'Unpaid invoice',
      });

      await repository.updateSchool(
        1,
        platformStatusPatch(school, SchoolStatus.ACTIVE),
      );
      expect(lastBody(), <String, Object?>{'version': 3, 'status': 'ACTIVE'});
    });

    test('updateDefaultCampus is a merge patch of name and address with the '
        'campus version', () async {
      setUpWith(<CannedResponse>[CannedResponse(200, platformSchoolJson())]);
      final PlatformSchool school = platformSchoolOf(platformSchoolJson());
      final Map<String, String> values = <String, String>{
        ...platformSchoolFormValues(school),
        PlatformSchoolFields.campusName: 'City campus',
        CampusFields.pinCode: '',
      };

      await repository.updateDefaultCampus(
        1,
        platformCampusPatch(school, values)!,
      );

      expect(lastRequest().method, 'PATCH');
      expect(
        lastRequest().uri.path,
        '/api/v1/platform/schools/1/default-campus',
      );
      expect(lastRequest().contentType, 'application/merge-patch+json');
      expect(hasSchoolHeader(lastRequest()), isFalse);
      expect(lastBody(), <String, Object?>{
        'version': 1,
        'name': 'City campus',
        'address': <String, Object?>{'pinCode': ''},
      });
    });
  });

  group('error mapping', () {
    Future<ApiFailure> failureOf(CannedResponse response) async {
      setUpWith(<CannedResponse>[response]);
      try {
        await repository.updateSchool(
          1,
          PlatformSchoolPatch((PlatformSchoolPatchBuilder b) => b..version = 1),
        );
      } on ApiFailure catch (f) {
        return f;
      }
      fail('expected an ApiFailure');
    }

    final Map<String, (int, ApiFailureKind)> cases =
        <String, (int, ApiFailureKind)>{
          'VALIDATION_FAILED': (400, ApiFailureKind.validation),
          'PERMISSION_DENIED': (403, ApiFailureKind.permissionDenied),
          'NOT_FOUND': (404, ApiFailureKind.notFound),
          'VERSION_CONFLICT': (409, ApiFailureKind.versionConflict),
          'SCHOOL_STATE_CONFLICT': (409, ApiFailureKind.stateConflict),
          'DUPLICATE_CODE': (409, ApiFailureKind.duplicateCode),
        };
    cases.forEach((String code, (int, ApiFailureKind) c) {
      test('$code -> ${c.$2}', () async {
        final ApiFailure f = await failureOf(
          CannedResponse(c.$1, problemJson(c.$1, code, detail: 'why')),
        );
        expect(f.kind, c.$2);
      });
    });

    test('a transport failure is a network failure', () async {
      setUpWith(<CannedResponse>[]);
      adapter.handler = (RequestOptions o) async => throw DioException(
        requestOptions: o,
        type: DioExceptionType.connectionError,
      );
      await expectLater(
        repository.listSchools(),
        throwsA(
          isA<ApiFailure>().having(
            (ApiFailure f) => f.kind,
            'kind',
            ApiFailureKind.network,
          ),
        ),
      );
    });
  });
}
