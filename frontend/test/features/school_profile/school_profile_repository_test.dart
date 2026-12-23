import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:school_api_client/school_api_client.dart';
import 'package:school_platform/core/errors/api_failure.dart';
import 'package:school_platform/core/errors/error_messages.dart';
import 'package:school_platform/core/l10n/strings.dart';
import 'package:school_platform/features/school_profile/data/school_profile_repository.dart';
import 'package:school_platform/features/school_profile/domain/campus_actions.dart';
import 'package:school_platform/shared/school_config/campus_form.dart';
import 'package:school_platform/shared/school_config/profile_form.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/school_fixtures.dart';

void main() {
  late FakeHttpAdapter adapter;
  late SchoolProfileRepository repository;
  int schoolId = 7;

  void setUpWith(List<CannedResponse> responses) {
    adapter = FakeHttpAdapter(responses);
    final SchoolApiClient client = SchoolApiClient(
      basePathOverride: 'https://api.example.invalid/api/v1',
    );
    client.dio.httpClientAdapter = adapter;
    repository = SchoolProfileRepository(
      client.getDefaultApi(),
      () => schoolId,
    );
  }

  setUp(() => schoolId = 7);

  RequestOptions lastRequest() => adapter.requests.last;
  Map<String, Object?> lastBody() =>
      jsonDecode(adapter.bodies.last!) as Map<String, Object?>;
  String? header(RequestOptions r, String name) => r.headers.entries
      .where((MapEntry<String, dynamic> e) => e.key.toLowerCase() == name)
      .map((MapEntry<String, dynamic> e) => '${e.value}')
      .firstOrNull;

  group('requests', () {
    test('getProfile sends X-School-Id of the active school', () async {
      setUpWith(<CannedResponse>[CannedResponse(200, profileJson())]);

      final SchoolProfile profile = await repository.getProfile();

      expect(profile.name, 'Synthetic Public School');
      expect(lastRequest().method, 'GET');
      expect(lastRequest().uri.path, '/api/v1/school/profile');
      expect(header(lastRequest(), 'x-school-id'), '7');
    });

    test('the school id is read at call time (school switch)', () async {
      setUpWith(<CannedResponse>[CannedResponse(200, profileJson())]);
      await repository.getProfile();
      schoolId = 8;
      await repository.getProfile();
      expect(header(adapter.requests[0], 'x-school-id'), '7');
      expect(header(adapter.requests[1], 'x-school-id'), '8');
    });

    test('listCampuses reads one page of 100 in server order', () async {
      setUpWith(<CannedResponse>[
        CannedResponse(
          200,
          campusPageJson(<Map<String, Object?>>[
            campusJson(),
            campusJson(id: 11, code: 'ANNEX', isDefault: false),
          ]),
        ),
      ]);

      final List<Campus> campuses = await repository.listCampuses();

      expect(campuses.map((Campus c) => c.code), <String>['MAIN', 'ANNEX']);
      expect(lastRequest().uri.path, '/api/v1/campuses');
      expect(lastRequest().uri.queryParameters, <String, String>{
        'page': '0',
        'size': '100',
      });
      expect(header(lastRequest(), 'x-school-id'), '7');
    });

    test('updateProfile is a merge patch with version and only the changed '
        'fields; "" clears', () async {
      setUpWith(<CannedResponse>[
        CannedResponse(200, profileJson(version: 4, shortName: null)),
      ]);
      final SchoolProfile original = profileOf(profileJson());
      final Map<String, String> values = <String, String>{
        ...profileFormValues(original),
        ProfileFields.shortName: '',
        ProfileFields.contactPhone: '98765 43210',
      };

      final SchoolProfile updated = await repository.updateProfile(
        profilePatch(original, values)!,
      );

      expect(updated.version, 4);
      expect(lastRequest().method, 'PATCH');
      expect(lastRequest().uri.path, '/api/v1/school/profile');
      expect(lastRequest().contentType, 'application/merge-patch+json');
      expect(
        header(lastRequest(), 'content-type'),
        startsWith('application/merge-patch+json'),
      );
      expect(lastBody(), <String, Object?>{
        'version': 3,
        'shortName': '',
        'contactPhone': '+919876543210',
      });
    });

    test('updateCampus is a merge patch; "" clears an address field; the '
        'code is never sent', () async {
      setUpWith(<CannedResponse>[CannedResponse(200, campusJson(version: 2))]);
      final Campus campus = campusOf(campusJson());
      final Map<String, String> values = <String, String>{
        ...campusFormValues(campus),
        CampusFields.pinCode: '',
        CampusFields.line1: '1 Synthetic Road',
      };

      await repository.updateCampus(
        campus.id,
        campusEditPatch(campus, values)!,
      );

      expect(lastRequest().method, 'PATCH');
      expect(lastRequest().uri.path, '/api/v1/campuses/10');
      expect(lastRequest().contentType, 'application/merge-patch+json');
      expect(lastBody(), <String, Object?>{
        'version': 1,
        'address': <String, Object?>{
          'line1': '1 Synthetic Road',
          'pinCode': '',
        },
      });
    });

    test(
      'make default and deactivate send only version and the flag',
      () async {
        setUpWith(<CannedResponse>[CannedResponse(200, campusJson())]);
        final Campus annex = campusOf(
          campusJson(id: 11, code: 'ANNEX', isDefault: false, version: 5),
        );

        await repository.updateCampus(annex.id, makeDefaultPatch(annex));
        expect(lastBody(), <String, Object?>{'version': 5, 'isDefault': true});

        await repository.updateCampus(
          annex.id,
          statusPatch(annex, CampusStatus.INACTIVE),
        );
        expect(lastBody(), <String, Object?>{
          'version': 5,
          'status': 'INACTIVE',
        });
      },
    );

    test('createCampus is JSON and leaves empty address fields out', () async {
      setUpWith(<CannedResponse>[
        CannedResponse(
          201,
          campusJson(id: 12, code: 'NORTH', isDefault: false),
        ),
      ]);
      final Map<String, String> values = <String, String>{
        ...campusFormValues(null),
        CampusFields.code: 'NORTH',
        CampusFields.name: 'North Campus',
        CampusFields.city: 'Mysuru',
      };

      final Campus created = await repository.createCampus(
        campusCreate(values),
      );

      expect(created.id, 12);
      expect(lastRequest().method, 'POST');
      expect(lastRequest().contentType, 'application/json');
      expect(lastBody(), <String, Object?>{
        'code': 'NORTH',
        'name': 'North Campus',
        'address': <String, Object?>{'city': 'Mysuru'},
      });
    });
  });

  group('error mapping', () {
    Future<ApiFailure> failureOf(CannedResponse response) async {
      setUpWith(<CannedResponse>[response]);
      try {
        await repository.updateProfile(
          SchoolProfilePatch((SchoolProfilePatchBuilder b) => b..version = 1),
        );
      } on ApiFailure catch (f) {
        return f;
      }
      fail('expected an ApiFailure');
    }

    test('VALIDATION_FAILED keeps the field paths', () async {
      final ApiFailure f = await failureOf(
        CannedResponse(
          400,
          problemJson(
            400,
            'VALIDATION_FAILED',
            fieldErrors: <String, String>{
              'address.pinCode': 'must be a PIN code',
              'udiseCode': 'must be 11 digits',
            },
          ),
        ),
      );
      expect(f.kind, ApiFailureKind.validation);
      expect(f.fieldErrors, <String, String>{
        'address.pinCode': 'must be a PIN code',
        'udiseCode': 'must be 11 digits',
      });
    });

    final Map<String, (int, ApiFailureKind)> cases =
        <String, (int, ApiFailureKind)>{
          'INVALID_REQUEST': (400, ApiFailureKind.invalidRequest),
          'PERMISSION_DENIED': (403, ApiFailureKind.permissionDenied),
          'SCHOOL_ACCESS_DENIED': (403, ApiFailureKind.schoolAccessDenied),
          'NOT_FOUND': (404, ApiFailureKind.notFound),
          'VERSION_CONFLICT': (409, ApiFailureKind.versionConflict),
          'DUPLICATE_CODE': (409, ApiFailureKind.duplicateCode),
          'CAMPUS_STATE_CONFLICT': (409, ApiFailureKind.stateConflict),
          'SOMETHING_NEW': (500, ApiFailureKind.unknown),
        };
    cases.forEach((String code, (int, ApiFailureKind) c) {
      test('$code -> ${c.$2}', () async {
        final ApiFailure f = await failureOf(
          CannedResponse(c.$1, problemJson(c.$1, code, detail: 'why')),
        );
        expect(f.kind, c.$2);
        expect(f.code, code);
      });
    });

    test('DUPLICATE_CODE carries the code field error', () async {
      final ApiFailure f = await failureOf(
        CannedResponse(
          409,
          problemJson(
            409,
            'DUPLICATE_CODE',
            fieldErrors: <String, String>{'code': 'already used'},
          ),
        ),
      );
      expect(f.fieldErrors.keys, <String>['code']);
    });

    test(
      'CAMPUS_STATE_CONFLICT keeps the detail for diagnostics only',
      () async {
        final ApiFailure f = await failureOf(
          CannedResponse(
            409,
            problemJson(
              409,
              'CAMPUS_STATE_CONFLICT',
              detail: 'The default campus cannot be deactivated.',
            ),
          ),
        );
        expect(f.detail, 'The default campus cannot be deactivated.');
        expect(
          apiFailureMessage(f),
          isNot(contains('The default campus cannot be deactivated.')),
        );
        expect(apiFailureMessage(f), Strings.errStateConflict);
      },
    );

    test('a body that is not a full Problem still yields the code', () async {
      final ApiFailure f = await failureOf(
        const CannedResponse(409, <String, Object?>{
          'code': 'VERSION_CONFLICT',
        }),
      );
      expect(f.kind, ApiFailureKind.versionConflict);
    });

    test('a transport failure is a network failure', () async {
      setUpWith(<CannedResponse>[]);
      adapter.handler = (RequestOptions o) async => throw DioException(
        requestOptions: o,
        type: DioExceptionType.connectionError,
      );
      await expectLater(
        repository.getProfile(),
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

  group('finalizeCode (M2-01b)', () {
    test('POST /school/code-finalization with X-School-Id; code and version '
        'sent as given; codeFinalizedAt read back', () async {
      setUpWith(<CannedResponse>[
        CannedResponse(
          200,
          profileJson(
            version: 4,
            code: 'SPS-BLR',
            codeFinalizedAt: '2026-12-18T12:00:00Z',
          ),
        ),
      ]);

      final SchoolProfile profile = await repository.finalizeCode(
        code: 'SPS-BLR',
        version: 3,
      );

      expect(lastRequest().method, 'POST');
      expect(lastRequest().uri.path, '/api/v1/school/code-finalization');
      expect(lastRequest().contentType, startsWith('application/json'));
      expect(header(lastRequest(), 'x-school-id'), '7');
      expect(lastBody(), <String, Object?>{'code': 'SPS-BLR', 'version': 3});
      expect(profile.code, 'SPS-BLR');
      expect(profile.codeFinalizedAt, DateTime.utc(2026, 12, 18, 12));
      expect(profile.version, 4);
    });

    test('the code is never trimmed or upper-cased by the client', () async {
      setUpWith(<CannedResponse>[CannedResponse(200, profileJson())]);
      await repository.finalizeCode(code: ' sps-blr', version: 3);
      expect(lastBody()['code'], ' sps-blr');
    });

    test('a temporary profile has no codeFinalizedAt', () async {
      setUpWith(<CannedResponse>[
        CannedResponse(200, profileJson(code: 'TMP-23456789')),
      ]);
      final SchoolProfile profile = await repository.getProfile();
      expect(profile.codeFinalizedAt, isNull);
    });

    Future<ApiFailure> failureOf(CannedResponse response) async {
      setUpWith(<CannedResponse>[response]);
      try {
        await repository.finalizeCode(code: 'SPS-BLR', version: 3);
      } on ApiFailure catch (f) {
        return f;
      }
      fail('expected an ApiFailure');
    }

    final Map<String, (int, ApiFailureKind)> cases =
        <String, (int, ApiFailureKind)>{
          'SCHOOL_CODE_STATE_CONFLICT': (409, ApiFailureKind.stateConflict),
          'DUPLICATE_CODE': (409, ApiFailureKind.duplicateCode),
          'VERSION_CONFLICT': (409, ApiFailureKind.versionConflict),
          'PERMISSION_DENIED': (403, ApiFailureKind.permissionDenied),
          'INVALID_REQUEST': (400, ApiFailureKind.invalidRequest),
        };
    cases.forEach((String code, (int, ApiFailureKind) c) {
      test('$code -> ${c.$2}', () async {
        final ApiFailure f = await failureOf(
          CannedResponse(c.$1, problemJson(c.$1, code, detail: 'why')),
        );
        expect(f.kind, c.$2);
        expect(f.code, code);
      });
    });

    test('VALIDATION_FAILED keeps the code field error', () async {
      final ApiFailure f = await failureOf(
        CannedResponse(
          400,
          problemJson(
            400,
            'VALIDATION_FAILED',
            fieldErrors: <String, String>{'code': 'must not start with TMP-'},
          ),
        ),
      );
      expect(f.kind, ApiFailureKind.validation);
      expect(f.fieldErrors, <String, String>{
        'code': 'must not start with TMP-',
      });
    });
  });
}
