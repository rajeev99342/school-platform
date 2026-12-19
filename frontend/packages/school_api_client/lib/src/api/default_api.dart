//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:built_collection/built_collection.dart';
import 'package:school_api_client/src/api_util.dart';
import 'package:school_api_client/src/model/academic_year.dart';
import 'package:school_api_client/src/model/academic_year_create.dart';
import 'package:school_api_client/src/model/academic_year_page.dart';
import 'package:school_api_client/src/model/academic_year_patch.dart';
import 'package:school_api_client/src/model/academic_year_status.dart';
import 'package:school_api_client/src/model/ai_job.dart';
import 'package:school_api_client/src/model/ai_question_review.dart';
import 'package:school_api_client/src/model/ai_question_review_result.dart';
import 'package:school_api_client/src/model/announcement.dart';
import 'package:school_api_client/src/model/announcement_create.dart';
import 'package:school_api_client/src/model/announcement_page.dart';
import 'package:school_api_client/src/model/assessment.dart';
import 'package:school_api_client/src/model/assessment_attempt.dart';
import 'package:school_api_client/src/model/assessment_attempt_submit.dart';
import 'package:school_api_client/src/model/assessment_create.dart';
import 'package:school_api_client/src/model/assignment.dart';
import 'package:school_api_client/src/model/assignment_create.dart';
import 'package:school_api_client/src/model/assignment_page.dart';
import 'package:school_api_client/src/model/assignment_submission.dart';
import 'package:school_api_client/src/model/assignment_submission_create.dart';
import 'package:school_api_client/src/model/attendance_bulk_result.dart';
import 'package:school_api_client/src/model/attendance_bulk_upsert.dart';
import 'package:school_api_client/src/model/attendance_session.dart';
import 'package:school_api_client/src/model/attendance_session_create.dart';
import 'package:school_api_client/src/model/attendance_summary.dart';
import 'package:school_api_client/src/model/campus.dart';
import 'package:school_api_client/src/model/campus_create.dart';
import 'package:school_api_client/src/model/campus_page.dart';
import 'package:school_api_client/src/model/campus_patch.dart';
import 'package:school_api_client/src/model/campus_status.dart';
import 'package:school_api_client/src/model/current_user.dart';
import 'package:school_api_client/src/model/dashboard_summary.dart';
import 'package:school_api_client/src/model/date.dart';
import 'package:school_api_client/src/model/device_registration.dart';
import 'package:school_api_client/src/model/device_revocation.dart';
import 'package:school_api_client/src/model/enrollment.dart';
import 'package:school_api_client/src/model/enrollment_create.dart';
import 'package:school_api_client/src/model/file_asset.dart';
import 'package:school_api_client/src/model/file_upload_intent.dart';
import 'package:school_api_client/src/model/file_upload_intent_request.dart';
import 'package:school_api_client/src/model/grade_level.dart';
import 'package:school_api_client/src/model/grade_level_create.dart';
import 'package:school_api_client/src/model/grade_level_patch.dart';
import 'package:school_api_client/src/model/grade_level_status.dart';
import 'package:school_api_client/src/model/guardian.dart';
import 'package:school_api_client/src/model/guardian_create.dart';
import 'package:school_api_client/src/model/learning_resource.dart';
import 'package:school_api_client/src/model/learning_resource_create.dart';
import 'package:school_api_client/src/model/learning_resource_page.dart';
import 'package:school_api_client/src/model/leave_decision.dart';
import 'package:school_api_client/src/model/leave_request.dart';
import 'package:school_api_client/src/model/leave_request_create.dart';
import 'package:school_api_client/src/model/notification_page.dart';
import 'package:school_api_client/src/model/platform_campus_patch.dart';
import 'package:school_api_client/src/model/platform_school.dart';
import 'package:school_api_client/src/model/platform_school_create.dart';
import 'package:school_api_client/src/model/platform_school_page.dart';
import 'package:school_api_client/src/model/platform_school_patch.dart';
import 'package:school_api_client/src/model/problem.dart';
import 'package:school_api_client/src/model/question.dart';
import 'package:school_api_client/src/model/question_create.dart';
import 'package:school_api_client/src/model/question_generation_request.dart';
import 'package:school_api_client/src/model/question_page.dart';
import 'package:school_api_client/src/model/question_patch.dart';
import 'package:school_api_client/src/model/school_code_finalization.dart';
import 'package:school_api_client/src/model/school_profile.dart';
import 'package:school_api_client/src/model/school_profile_patch.dart';
import 'package:school_api_client/src/model/school_status.dart';
import 'package:school_api_client/src/model/section.dart';
import 'package:school_api_client/src/model/section_create.dart';
import 'package:school_api_client/src/model/section_patch.dart';
import 'package:school_api_client/src/model/section_performance.dart';
import 'package:school_api_client/src/model/section_status.dart';
import 'package:school_api_client/src/model/staff.dart';
import 'package:school_api_client/src/model/staff_create.dart';
import 'package:school_api_client/src/model/staff_page.dart';
import 'package:school_api_client/src/model/student.dart';
import 'package:school_api_client/src/model/student_create.dart';
import 'package:school_api_client/src/model/student_guardian_links.dart';
import 'package:school_api_client/src/model/student_page.dart';
import 'package:school_api_client/src/model/student_patch.dart';
import 'package:school_api_client/src/model/student_progress.dart';
import 'package:school_api_client/src/model/subject.dart';
import 'package:school_api_client/src/model/subject_create.dart';
import 'package:school_api_client/src/model/subject_patch.dart';
import 'package:school_api_client/src/model/subject_status.dart';
import 'package:school_api_client/src/model/submission_review.dart';
import 'package:school_api_client/src/model/teaching_assignment.dart';
import 'package:school_api_client/src/model/teaching_assignment_create.dart';
import 'package:school_api_client/src/model/versioned_command.dart';

class DefaultApi {

  final Dio _dio;

  final Serializers _serializers;

  const DefaultApi(this._dio, this._serializers);

  /// Archive an academic year
  /// Requires ACADEMIC_STRUCTURE_MANAGE. Sets the status to ARCHIVED; the year then becomes read-only and stops counting for date overlap. Archiving the current year or an already ARCHIVED year returns 409 ACADEMIC_YEAR_STATE_CONFLICT. Years are never deleted. A stale &#x60;version&#x60; returns 409 VERSION_CONFLICT; a missing or foreign id returns 404 NOT_FOUND. Returns the whole updated year.
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [academicYearId] 
  /// * [versionedCommand] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AcademicYear] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AcademicYear>> archiveAcademicYear({ 
    required int xSchoolId,
    required int academicYearId,
    required VersionedCommand versionedCommand,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/academic-years/{academicYearId}/archive'.replaceAll('{' r'academicYearId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, academicYearId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(VersionedCommand);
      _bodyData = _serializers.serialize(versionedCommand, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AcademicYear? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AcademicYear),
      ) as AcademicYear;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AcademicYear>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Archive a section
  /// Requires ACADEMIC_STRUCTURE_MANAGE. Sets the status to ARCHIVED; sections are never deleted. Archiving an already ARCHIVED section, or a section of an ARCHIVED year, returns 409 SECTION_STATE_CONFLICT. A stale &#x60;version&#x60; returns 409 VERSION_CONFLICT; a missing or foreign id returns 404 NOT_FOUND. Returns the whole updated section.
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [sectionId] 
  /// * [versionedCommand] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [Section] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Section>> archiveSection({ 
    required int xSchoolId,
    required int sectionId,
    required VersionedCommand versionedCommand,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/sections/{sectionId}/archive'.replaceAll('{' r'sectionId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, sectionId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(VersionedCommand);
      _bodyData = _serializers.serialize(versionedCommand, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Section? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(Section),
      ) as Section;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Section>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Confirm upload and initiate malware/content checks
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [fileId] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [FileAsset] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<FileAsset>> completeFileUpload({ 
    required int xSchoolId,
    required int fileId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/files/{fileId}/complete'.replaceAll('{' r'fileId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, fileId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    FileAsset? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(FileAsset),
      ) as FileAsset;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<FileAsset>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Create an academic year
  /// Requires ACADEMIC_STRUCTURE_MANAGE. The new year is PLANNED and not current; use setCurrentAcademicYear to make it current. endsOn must be after startsOn (otherwise 400 VALIDATION_FAILED with a fieldErrors entry for &#x60;endsOn&#x60;). A name already used in the school (case-insensitively, including by an ARCHIVED year) returns 409 DUPLICATE_NAME with a fieldErrors entry for &#x60;name&#x60;. A date range that overlaps another non-ARCHIVED year of the school returns 409 ACADEMIC_YEAR_OVERLAP with fieldErrors entries for &#x60;startsOn&#x60; and &#x60;endsOn&#x60;.
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [academicYearCreate] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AcademicYear] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AcademicYear>> createAcademicYear({ 
    required int xSchoolId,
    required AcademicYearCreate academicYearCreate,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/academic-years';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(AcademicYearCreate);
      _bodyData = _serializers.serialize(academicYearCreate, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AcademicYear? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AcademicYear),
      ) as AcademicYear;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AcademicYear>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Create a school or section announcement
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [announcementCreate] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [Announcement] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Announcement>> createAnnouncement({ 
    required int xSchoolId,
    required AnnouncementCreate announcementCreate,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/announcements';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(AnnouncementCreate);
      _bodyData = _serializers.serialize(announcementCreate, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Announcement? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(Announcement),
      ) as Announcement;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Announcement>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Create a draft assessment from approved question-bank items
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [assessmentCreate] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [Assessment] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Assessment>> createAssessment({ 
    required int xSchoolId,
    required AssessmentCreate assessmentCreate,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/assessments';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(AssessmentCreate);
      _bodyData = _serializers.serialize(assessmentCreate, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Assessment? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(Assessment),
      ) as Assessment;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Assessment>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Create an assignment for an assigned class and subject
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [assignmentCreate] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [Assignment] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Assignment>> createAssignment({ 
    required int xSchoolId,
    required AssignmentCreate assignmentCreate,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/assignments';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(AssignmentCreate);
      _bodyData = _serializers.serialize(assignmentCreate, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Assignment? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(Assignment),
      ) as Assignment;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Assignment>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Open a draft attendance session
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [attendanceSessionCreate] 
  /// * [idempotencyKey] - Recommended for retries of bulk or create operations.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AttendanceSession] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AttendanceSession>> createAttendanceSession({ 
    required int xSchoolId,
    required AttendanceSessionCreate attendanceSessionCreate,
    String? idempotencyKey,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/attendance/sessions';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        if (idempotencyKey != null) r'Idempotency-Key': idempotencyKey,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(AttendanceSessionCreate);
      _bodyData = _serializers.serialize(attendanceSessionCreate, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AttendanceSession? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AttendanceSession),
      ) as AttendanceSession;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AttendanceSession>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Create a campus
  /// Requires SCHOOL_PROFILE_MANAGE. The new campus is ACTIVE. The school&#39;s first campus always becomes the default, whatever &#x60;isDefault&#x60; says. With &#x60;isDefault: true&#x60; on a later campus, the new campus becomes the default and the previous default stops being the default, in one transaction. A code already used in the school (including by an INACTIVE campus, because codes stay reserved) returns 409 DUPLICATE_CODE with a fieldErrors entry for &#x60;code&#x60;; retrying a create that already succeeded therefore returns 409 DUPLICATE_CODE rather than a second campus.
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [campusCreate] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [Campus] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Campus>> createCampus({ 
    required int xSchoolId,
    required CampusCreate campusCreate,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/campuses';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(CampusCreate);
      _bodyData = _serializers.serialize(campusCreate, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Campus? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(Campus),
      ) as Campus;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Campus>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Create a short-lived signed upload URL for an allowed file
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [fileUploadIntentRequest] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [FileUploadIntent] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<FileUploadIntent>> createFileUploadIntent({ 
    required int xSchoolId,
    required FileUploadIntentRequest fileUploadIntentRequest,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/files/upload-intents';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(FileUploadIntentRequest);
      _bodyData = _serializers.serialize(fileUploadIntentRequest, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    FileUploadIntent? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(FileUploadIntent),
      ) as FileUploadIntent;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<FileUploadIntent>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Create a grade level
  /// Requires ACADEMIC_STRUCTURE_MANAGE. The new grade level is ACTIVE. A code already used in the school (case-insensitively, including by an INACTIVE grade) returns 409 DUPLICATE_CODE with a fieldErrors entry for &#x60;code&#x60;. A displayOrder already used in the school returns 409 DUPLICATE_DISPLAY_ORDER with a fieldErrors entry for &#x60;displayOrder&#x60;.
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [gradeLevelCreate] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [GradeLevel] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<GradeLevel>> createGradeLevel({ 
    required int xSchoolId,
    required GradeLevelCreate gradeLevelCreate,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/grade-levels';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(GradeLevelCreate);
      _bodyData = _serializers.serialize(gradeLevelCreate, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    GradeLevel? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(GradeLevel),
      ) as GradeLevel;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<GradeLevel>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Create guardian contact record
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [guardianCreate] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [Guardian] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Guardian>> createGuardian({ 
    required int xSchoolId,
    required GuardianCreate guardianCreate,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/guardians';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(GuardianCreate);
      _bodyData = _serializers.serialize(guardianCreate, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Guardian? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(Guardian),
      ) as Guardian;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Guardian>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Create a resource referencing an uploaded file or approved URL
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [learningResourceCreate] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [LearningResource] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<LearningResource>> createLearningResource({ 
    required int xSchoolId,
    required LearningResourceCreate learningResourceCreate,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/resources';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(LearningResourceCreate);
      _bodyData = _serializers.serialize(learningResourceCreate, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    LearningResource? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(LearningResource),
      ) as LearningResource;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<LearningResource>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Parent or authorized student requests leave
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [leaveRequestCreate] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [LeaveRequest] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<LeaveRequest>> createLeaveRequest({ 
    required int xSchoolId,
    required LeaveRequestCreate leaveRequestCreate,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/leave-requests';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(LeaveRequestCreate);
      _bodyData = _serializers.serialize(leaveRequestCreate, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    LeaveRequest? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(LeaveRequest),
      ) as LeaveRequest;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<LeaveRequest>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Create a school and its default campus (Platform Admin)
  /// Platform operation (ADR-028): does not use school context and ignores X-School-Id if sent. Requires the platform permission SCHOOL_CREATE; any other caller gets 403 PERMISSION_DENIED. Creates the school (status ACTIVE, defaultLanguage &#x60;en&#x60;, a temporary code &#x60;TMP-&#x60; plus 8 characters) and its default campus (code MAIN, name \&quot;Main campus\&quot;, ACTIVE, default, with the address sent) in one transaction, with the SCHOOL_CREATED and CAMPUS_CREATED audit rows; any failure creates nothing. In the unlikely event of a temporary-code collision the response is 409 DUPLICATE_CODE with a fieldErrors entry for &#x60;code&#x60;; retry the request. There is no Idempotency-Key in this version: retrying a create that already succeeded creates a second school, so clients must not resubmit while a create is in flight. Returns the new school with its default campus.
  ///
  /// Parameters:
  /// * [platformSchoolCreate] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [PlatformSchool] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<PlatformSchool>> createPlatformSchool({ 
    required PlatformSchoolCreate platformSchoolCreate,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/platform/schools';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(PlatformSchoolCreate);
      _bodyData = _serializers.serialize(platformSchoolCreate, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    PlatformSchool? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(PlatformSchool),
      ) as PlatformSchool;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<PlatformSchool>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Create a teacher-authored question-bank item
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [questionCreate] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [Question] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Question>> createQuestionBankItem({ 
    required int xSchoolId,
    required QuestionCreate questionCreate,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/question-bank';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(QuestionCreate);
      _bodyData = _serializers.serialize(questionCreate, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Question? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(Question),
      ) as Question;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Question>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Queue AI question generation from a teacher-approved resource
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [questionGenerationRequest] 
  /// * [idempotencyKey] - Recommended for retries of bulk or create operations.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AiJob] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AiJob>> createQuestionGenerationJob({ 
    required int xSchoolId,
    required QuestionGenerationRequest questionGenerationRequest,
    String? idempotencyKey,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/ai/question-generation-jobs';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        if (idempotencyKey != null) r'Idempotency-Key': idempotencyKey,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(QuestionGenerationRequest);
      _bodyData = _serializers.serialize(questionGenerationRequest, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AiJob? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AiJob),
      ) as AiJob;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AiJob>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Create a class section in an academic year
  /// Requires ACADEMIC_STRUCTURE_MANAGE. The new section is ACTIVE. academicYearId, gradeLevelId and campusId must belong to the selected school; any id that does not exist or belongs to another school returns the same 404 NOT_FOUND. An ARCHIVED year, an INACTIVE grade level or an INACTIVE campus returns 409 SECTION_STATE_CONFLICT with a fieldErrors entry for the offending field. A name already used by a section of the same year and grade (case-insensitively, including ARCHIVED sections) returns 409 DUPLICATE_NAME with a fieldErrors entry for &#x60;name&#x60;.
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [sectionCreate] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [Section] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Section>> createSection({ 
    required int xSchoolId,
    required SectionCreate sectionCreate,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/sections';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(SectionCreate);
      _bodyData = _serializers.serialize(sectionCreate, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Section? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(Section),
      ) as Section;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Section>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Create staff profile and optional user invitation
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [staffCreate] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [Staff] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Staff>> createStaff({ 
    required int xSchoolId,
    required StaffCreate staffCreate,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/staff';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(StaffCreate);
      _bodyData = _serializers.serialize(staffCreate, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Staff? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(Staff),
      ) as Staff;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Staff>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Register a student
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [studentCreate] 
  /// * [idempotencyKey] - Recommended for retries of bulk or create operations.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [Student] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Student>> createStudent({ 
    required int xSchoolId,
    required StudentCreate studentCreate,
    String? idempotencyKey,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/students';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        if (idempotencyKey != null) r'Idempotency-Key': idempotencyKey,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(StudentCreate);
      _bodyData = _serializers.serialize(studentCreate, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Student? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(Student),
      ) as Student;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Student>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Create a subject
  /// Requires SUBJECT_MANAGE, held by SCHOOL_ADMIN and PRINCIPAL (ADR-031). The new subject is ACTIVE. A code already used in the school (case-insensitively, including by an INACTIVE subject) returns 409 DUPLICATE_CODE with a fieldErrors entry for &#x60;code&#x60;.
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [subjectCreate] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [Subject] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Subject>> createSubject({ 
    required int xSchoolId,
    required SubjectCreate subjectCreate,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/subjects';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(SubjectCreate);
      _bodyData = _serializers.serialize(subjectCreate, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Subject? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(Subject),
      ) as Subject;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Subject>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Assign a teacher to a section and subject
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [teachingAssignmentCreate] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [TeachingAssignment] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<TeachingAssignment>> createTeachingAssignment({ 
    required int xSchoolId,
    required TeachingAssignmentCreate teachingAssignmentCreate,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/teaching-assignments';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(TeachingAssignmentCreate);
      _bodyData = _serializers.serialize(teachingAssignmentCreate, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    TeachingAssignment? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(TeachingAssignment),
      ) as TeachingAssignment;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<TeachingAssignment>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Approve or reject a leave request
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [leaveRequestId] 
  /// * [leaveDecision] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [LeaveRequest] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<LeaveRequest>> decideLeaveRequest({ 
    required int xSchoolId,
    required int leaveRequestId,
    required LeaveDecision leaveDecision,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/leave-requests/{leaveRequestId}/decision'.replaceAll('{' r'leaveRequestId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, leaveRequestId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(LeaveDecision);
      _bodyData = _serializers.serialize(leaveDecision, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    LeaveRequest? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(LeaveRequest),
      ) as LeaveRequest;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<LeaveRequest>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Enroll or promote a student into a section for an academic year
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [enrollmentCreate] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [Enrollment] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Enrollment>> enrollStudent({ 
    required int xSchoolId,
    required EnrollmentCreate enrollmentCreate,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/student-enrollments';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(EnrollmentCreate);
      _bodyData = _serializers.serialize(enrollmentCreate, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Enrollment? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(Enrollment),
      ) as Enrollment;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Enrollment>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Finalize a teacher-reviewed attendance session
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [sessionId] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AttendanceSession] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AttendanceSession>> finalizeAttendance({ 
    required int xSchoolId,
    required int sessionId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/attendance/sessions/{sessionId}/finalize'.replaceAll('{' r'sessionId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, sessionId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AttendanceSession? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AttendanceSession),
      ) as AttendanceSession;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AttendanceSession>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Set the selected school&#39;s permanent code (once)
  /// Replaces the school&#39;s temporary code with the permanent code chosen by the Principal (ADR-029). Requires SCHOOL_CODE_FINALIZE, held only by PRINCIPAL; every other role, including School Admin, gets 403 PERMISSION_DENIED. The code can be set only once: any later attempt, even with the same code, returns 409 SCHOOL_CODE_STATE_CONFLICT, which is checked before uniqueness. An invalid code (see SchoolCodeFinalization) returns 400 VALIDATION_FAILED with a fieldErrors entry for &#x60;code&#x60;; the server never trims or changes the case of the code. A code already used by another school, in any letter case, returns 409 DUPLICATE_CODE with a fieldErrors entry for &#x60;code&#x60;. The body must carry the school &#x60;version&#x60; last read (SchoolProfile.version, shared with updateSchoolProfile); a stale version returns 409 VERSION_CONFLICT. One SCHOOL_CODE_FINALIZED audit row is written in the same transaction. There is no code-availability endpoint. Returns the whole updated profile with its new code, &#x60;codeFinalizedAt&#x60; and new version.
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [schoolCodeFinalization] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [SchoolProfile] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SchoolProfile>> finalizeSchoolCode({ 
    required int xSchoolId,
    required SchoolCodeFinalization schoolCodeFinalization,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/school/code-finalization';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(SchoolCodeFinalization);
      _bodyData = _serializers.serialize(schoolCodeFinalization, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    SchoolProfile? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(SchoolProfile),
      ) as SchoolProfile;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SchoolProfile>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Get an academic year
  /// Requires ACADEMIC_STRUCTURE_READ. An id that does not exist or belongs to another school returns the same 404 NOT_FOUND.
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [academicYearId] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AcademicYear] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AcademicYear>> getAcademicYear({ 
    required int xSchoolId,
    required int academicYearId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/academic-years/{academicYearId}'.replaceAll('{' r'academicYearId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, academicYearId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AcademicYear? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AcademicYear),
      ) as AcademicYear;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AcademicYear>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Get AI job progress and generated draft candidates
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [jobId] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AiJob] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AiJob>> getAiJob({ 
    required int xSchoolId,
    required int jobId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/ai/jobs/{jobId}'.replaceAll('{' r'jobId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, jobId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AiJob? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AiJob),
      ) as AiJob;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AiJob>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Get authenticated user and active school memberships
  /// Callable before a school is chosen: this endpoint does not use school context and ignores X-School-Id if sent. Returns only the caller&#39;s ACTIVE memberships of ACTIVE schools. Clients use the list to pick a school context for subsequent requests. Role codes in the response are informational for UX only; the backend remains authoritative for authorization.
  ///
  /// Parameters:
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [CurrentUser] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<CurrentUser>> getCurrentUser({ 
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/me';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    CurrentUser? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(CurrentUser),
      ) as CurrentUser;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<CurrentUser>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Get role-aware dashboard summary
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [DashboardSummary] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<DashboardSummary>> getDashboard({ 
    required int xSchoolId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/dashboard';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    DashboardSummary? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(DashboardSummary),
      ) as DashboardSummary;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<DashboardSummary>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Get a school and its default campus (Platform Admin)
  /// Platform operation (ADR-028): does not use school context and ignores X-School-Id if sent; the school is the one in the path. Requires the platform permission SCHOOL_READ; any other caller gets 403 PERMISSION_DENIED. Works for a school in any status. An unknown school id returns 404 NOT_FOUND.
  ///
  /// Parameters:
  /// * [schoolId] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [PlatformSchool] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<PlatformSchool>> getPlatformSchool({ 
    required int schoolId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/platform/schools/{schoolId}'.replaceAll('{' r'schoolId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, schoolId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    PlatformSchool? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(PlatformSchool),
      ) as PlatformSchool;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<PlatformSchool>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Get the selected school&#39;s profile
  /// Returns the profile of the school selected by X-School-Id. Requires SCHOOL_PROFILE_READ (every school role; ADR-027). The school&#39;s postal address is the address of its default campus (see listCampuses); the profile itself has no address.
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [SchoolProfile] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SchoolProfile>> getSchoolProfile({ 
    required int xSchoolId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/school/profile';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    SchoolProfile? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(SchoolProfile),
      ) as SchoolProfile;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SchoolProfile>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Get a section
  /// Requires ACADEMIC_STRUCTURE_READ. An id that does not exist or belongs to another school returns the same 404 NOT_FOUND.
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [sectionId] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [Section] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Section>> getSection({ 
    required int xSchoolId,
    required int sectionId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/sections/{sectionId}'.replaceAll('{' r'sectionId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, sectionId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Section? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(Section),
      ) as Section;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Section>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Get section-level assessment and topic performance aggregates
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [sectionId] 
  /// * [from] 
  /// * [to] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [SectionPerformance] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SectionPerformance>> getSectionPerformance({ 
    required int xSchoolId,
    required int sectionId,
    Date? from,
    Date? to,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/analytics/sections/{sectionId}/performance'.replaceAll('{' r'sectionId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, sectionId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (from != null) r'from': encodeQueryParameter(_serializers, from, const FullType(Date)),
      if (to != null) r'to': encodeQueryParameter(_serializers, to, const FullType(Date)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    SectionPerformance? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(SectionPerformance),
      ) as SectionPerformance;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SectionPerformance>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Get student profile and current enrollment
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [studentId] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [Student] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Student>> getStudent({ 
    required int xSchoolId,
    required int studentId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/students/{studentId}'.replaceAll('{' r'studentId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, studentId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Student? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(Student),
      ) as Student;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Student>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Get attendance percentage and date-wise history
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [studentId] 
  /// * [academicYearId] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AttendanceSummary] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AttendanceSummary>> getStudentAttendanceSummary({ 
    required int xSchoolId,
    required int studentId,
    int? academicYearId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/students/{studentId}/attendance-summary'.replaceAll('{' r'studentId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, studentId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (academicYearId != null) r'academicYearId': encodeQueryParameter(_serializers, academicYearId, const FullType(int)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AttendanceSummary? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AttendanceSummary),
      ) as AttendanceSummary;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AttendanceSummary>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Get student subject and topic progress from reviewed assessment data
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [studentId] 
  /// * [academicYearId] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [StudentProgress] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<StudentProgress>> getStudentProgress({ 
    required int xSchoolId,
    required int studentId,
    int? academicYearId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/analytics/students/{studentId}/progress'.replaceAll('{' r'studentId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, studentId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (academicYearId != null) r'academicYearId': encodeQueryParameter(_serializers, academicYearId, const FullType(int)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    StudentProgress? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(StudentProgress),
      ) as StudentProgress;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<StudentProgress>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// List academic years
  /// Paged list of the selected school&#39;s academic years, newest first (startsOn descending). Requires ACADEMIC_STRUCTURE_READ (ADR-030).
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [status] - Only years with this status. Omit to list all.
  /// * [page] 
  /// * [size] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AcademicYearPage] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AcademicYearPage>> listAcademicYears({ 
    required int xSchoolId,
    AcademicYearStatus? status,
    int? page = 0,
    int? size = 20,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/academic-years';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (status != null) r'status': encodeQueryParameter(_serializers, status, const FullType(AcademicYearStatus)),
      if (page != null) r'page': encodeQueryParameter(_serializers, page, const FullType(int)),
      if (size != null) r'size': encodeQueryParameter(_serializers, size, const FullType(int)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AcademicYearPage? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AcademicYearPage),
      ) as AcademicYearPage;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AcademicYearPage>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// List announcements visible to the authenticated user
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [page] 
  /// * [size] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AnnouncementPage] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AnnouncementPage>> listAnnouncements({ 
    required int xSchoolId,
    int? page = 0,
    int? size = 20,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/announcements';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (page != null) r'page': encodeQueryParameter(_serializers, page, const FullType(int)),
      if (size != null) r'size': encodeQueryParameter(_serializers, size, const FullType(int)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AnnouncementPage? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AnnouncementPage),
      ) as AnnouncementPage;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AnnouncementPage>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// List assessments visible to the current user
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [sectionId] 
  /// * [status] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BuiltList<Assessment>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<Assessment>>> listAssessments({ 
    required int xSchoolId,
    int? sectionId,
    String? status,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/assessments';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (sectionId != null) r'sectionId': encodeQueryParameter(_serializers, sectionId, const FullType(int)),
      if (status != null) r'status': encodeQueryParameter(_serializers, status, const FullType(String)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    BuiltList<Assessment>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(Assessment)]),
      ) as BuiltList<Assessment>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<Assessment>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Teacher views submissions for an assignment; students see only their own
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [assignmentId] 
  /// * [status] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BuiltList<AssignmentSubmission>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<AssignmentSubmission>>> listAssignmentSubmissions({ 
    required int xSchoolId,
    required int assignmentId,
    String? status,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/assignments/{assignmentId}/submissions'.replaceAll('{' r'assignmentId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, assignmentId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (status != null) r'status': encodeQueryParameter(_serializers, status, const FullType(String)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    BuiltList<AssignmentSubmission>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(AssignmentSubmission)]),
      ) as BuiltList<AssignmentSubmission>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<AssignmentSubmission>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// List assignments visible to the current user
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [sectionId] 
  /// * [status] 
  /// * [page] 
  /// * [size] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AssignmentPage] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AssignmentPage>> listAssignments({ 
    required int xSchoolId,
    int? sectionId,
    String? status,
    int? page = 0,
    int? size = 20,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/assignments';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (sectionId != null) r'sectionId': encodeQueryParameter(_serializers, sectionId, const FullType(int)),
      if (status != null) r'status': encodeQueryParameter(_serializers, status, const FullType(String)),
      if (page != null) r'page': encodeQueryParameter(_serializers, page, const FullType(int)),
      if (size != null) r'size': encodeQueryParameter(_serializers, size, const FullType(int)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AssignmentPage? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AssignmentPage),
      ) as AssignmentPage;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AssignmentPage>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// List attendance sessions by date and section
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [sectionId] 
  /// * [date] 
  /// * [from] 
  /// * [to] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BuiltList<AttendanceSession>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<AttendanceSession>>> listAttendanceSessions({ 
    required int xSchoolId,
    int? sectionId,
    Date? date,
    Date? from,
    Date? to,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/attendance/sessions';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (sectionId != null) r'sectionId': encodeQueryParameter(_serializers, sectionId, const FullType(int)),
      if (date != null) r'date': encodeQueryParameter(_serializers, date, const FullType(Date)),
      if (from != null) r'from': encodeQueryParameter(_serializers, from, const FullType(Date)),
      if (to != null) r'to': encodeQueryParameter(_serializers, to, const FullType(Date)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    BuiltList<AttendanceSession>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(AttendanceSession)]),
      ) as BuiltList<AttendanceSession>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<AttendanceSession>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// List the selected school&#39;s campuses
  /// Paged list of campuses, sorted with the default campus first, then by code. Requires SCHOOL_PROFILE_READ. A school may have zero campuses (no campus created yet); once one exists, exactly one ACTIVE campus is the default.
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [status] - Only campuses with this status. Omit to list all.
  /// * [page] 
  /// * [size] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [CampusPage] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<CampusPage>> listCampuses({ 
    required int xSchoolId,
    CampusStatus? status,
    int? page = 0,
    int? size = 20,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/campuses';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (status != null) r'status': encodeQueryParameter(_serializers, status, const FullType(CampusStatus)),
      if (page != null) r'page': encodeQueryParameter(_serializers, page, const FullType(int)),
      if (size != null) r'size': encodeQueryParameter(_serializers, size, const FullType(int)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    CampusPage? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(CampusPage),
      ) as CampusPage;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<CampusPage>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// List the school&#39;s grade levels
  /// All grade levels of the selected school, ordered by displayOrder ascending. Requires ACADEMIC_STRUCTURE_READ. Not paged: a school has at most 1000 grade levels (displayOrder 0..999 is unique).
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [status] - Only grade levels with this status. Omit to list all.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BuiltList<GradeLevel>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<GradeLevel>>> listGradeLevels({ 
    required int xSchoolId,
    GradeLevelStatus? status,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/grade-levels';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (status != null) r'status': encodeQueryParameter(_serializers, status, const FullType(GradeLevelStatus)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    BuiltList<GradeLevel>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(GradeLevel)]),
      ) as BuiltList<GradeLevel>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<GradeLevel>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// List published learning resources visible to the user
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [subjectId] 
  /// * [sectionId] 
  /// * [page] 
  /// * [size] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [LearningResourcePage] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<LearningResourcePage>> listLearningResources({ 
    required int xSchoolId,
    int? subjectId,
    int? sectionId,
    int? page = 0,
    int? size = 20,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/resources';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (subjectId != null) r'subjectId': encodeQueryParameter(_serializers, subjectId, const FullType(int)),
      if (sectionId != null) r'sectionId': encodeQueryParameter(_serializers, sectionId, const FullType(int)),
      if (page != null) r'page': encodeQueryParameter(_serializers, page, const FullType(int)),
      if (size != null) r'size': encodeQueryParameter(_serializers, size, const FullType(int)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    LearningResourcePage? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(LearningResourcePage),
      ) as LearningResourcePage;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<LearningResourcePage>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// List leave requests visible to the current user or authorized staff
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [status] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BuiltList<LeaveRequest>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<LeaveRequest>>> listLeaveRequests({ 
    required int xSchoolId,
    String? status,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/leave-requests';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (status != null) r'status': encodeQueryParameter(_serializers, status, const FullType(String)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    BuiltList<LeaveRequest>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(LeaveRequest)]),
      ) as BuiltList<LeaveRequest>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<LeaveRequest>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Get teaching assignments for the current teacher
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [academicYearId] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BuiltList<TeachingAssignment>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<TeachingAssignment>>> listMyTeachingAssignments({ 
    required int xSchoolId,
    int? academicYearId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/me/teaching-assignments';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (academicYearId != null) r'academicYearId': encodeQueryParameter(_serializers, academicYearId, const FullType(int)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    BuiltList<TeachingAssignment>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(TeachingAssignment)]),
      ) as BuiltList<TeachingAssignment>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<TeachingAssignment>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Get current user&#39;s notification inbox
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [unreadOnly] 
  /// * [page] 
  /// * [size] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [NotificationPage] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<NotificationPage>> listNotifications({ 
    required int xSchoolId,
    bool? unreadOnly = false,
    int? page = 0,
    int? size = 20,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/notifications';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (unreadOnly != null) r'unreadOnly': encodeQueryParameter(_serializers, unreadOnly, const FullType(bool)),
      if (page != null) r'page': encodeQueryParameter(_serializers, page, const FullType(int)),
      if (size != null) r'size': encodeQueryParameter(_serializers, size, const FullType(int)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    NotificationPage? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(NotificationPage),
      ) as NotificationPage;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<NotificationPage>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// List schools (Platform Admin)
  /// Platform operation (ADR-028): does not use school context and ignores X-School-Id if sent. Requires the platform permission SCHOOL_READ; any other caller, including every school role, gets 403 PERMISSION_DENIED. Paged list of all schools in any status, sorted by name, then id. Returns school and default-campus data only; never users, memberships, students or guardians.
  ///
  /// Parameters:
  /// * [status] - Only schools with this status. Omit to list all.
  /// * [page] 
  /// * [size] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [PlatformSchoolPage] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<PlatformSchoolPage>> listPlatformSchools({ 
    SchoolStatus? status,
    int? page = 0,
    int? size = 20,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/platform/schools';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (status != null) r'status': encodeQueryParameter(_serializers, status, const FullType(SchoolStatus)),
      if (page != null) r'page': encodeQueryParameter(_serializers, page, const FullType(int)),
      if (size != null) r'size': encodeQueryParameter(_serializers, size, const FullType(int)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    PlatformSchoolPage? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(PlatformSchoolPage),
      ) as PlatformSchoolPage;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<PlatformSchoolPage>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Search approved and draft question-bank items
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [subjectId] 
  /// * [questionType] 
  /// * [difficulty] 
  /// * [page] 
  /// * [size] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [QuestionPage] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<QuestionPage>> listQuestionBankItems({ 
    required int xSchoolId,
    int? subjectId,
    String? questionType,
    String? difficulty,
    int? page = 0,
    int? size = 20,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/question-bank';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (subjectId != null) r'subjectId': encodeQueryParameter(_serializers, subjectId, const FullType(int)),
      if (questionType != null) r'questionType': encodeQueryParameter(_serializers, questionType, const FullType(String)),
      if (difficulty != null) r'difficulty': encodeQueryParameter(_serializers, difficulty, const FullType(String)),
      if (page != null) r'page': encodeQueryParameter(_serializers, page, const FullType(int)),
      if (size != null) r'size': encodeQueryParameter(_serializers, size, const FullType(int)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    QuestionPage? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(QuestionPage),
      ) as QuestionPage;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<QuestionPage>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// List AI generation jobs requested by the current teacher
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [status] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BuiltList<AiJob>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<AiJob>>> listQuestionGenerationJobs({ 
    required int xSchoolId,
    String? status,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/ai/question-generation-jobs';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (status != null) r'status': encodeQueryParameter(_serializers, status, const FullType(String)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    BuiltList<AiJob>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(AiJob)]),
      ) as BuiltList<AiJob>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<AiJob>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// List active students in a section for teacher workflows
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [sectionId] 
  /// * [page] 
  /// * [size] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [StudentPage] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<StudentPage>> listSectionStudents({ 
    required int xSchoolId,
    required int sectionId,
    int? page = 0,
    int? size = 20,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/sections/{sectionId}/students'.replaceAll('{' r'sectionId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, sectionId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (page != null) r'page': encodeQueryParameter(_serializers, page, const FullType(int)),
      if (size != null) r'size': encodeQueryParameter(_serializers, size, const FullType(int)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    StudentPage? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(StudentPage),
      ) as StudentPage;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<StudentPage>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// List the sections of one academic year
  /// Sections of one academic year, ordered by grade displayOrder, then name. Requires ACADEMIC_STRUCTURE_READ. Without &#x60;academicYearId&#x60; the school&#39;s current year is used; if the school has no current year the result is an empty array. An &#x60;academicYearId&#x60; that does not exist or belongs to another school returns 404 NOT_FOUND. &#x60;gradeLevelId&#x60; only filters (an unknown id gives an empty array). Not paged: at most 500 sections are returned.
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [academicYearId] - The academic year; defaults to the school's current year.
  /// * [gradeLevelId] - Only sections of this grade level.
  /// * [status] - Only sections with this status. Omit to list all.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BuiltList<Section>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<Section>>> listSections({ 
    required int xSchoolId,
    int? academicYearId,
    int? gradeLevelId,
    SectionStatus? status,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/sections';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (academicYearId != null) r'academicYearId': encodeQueryParameter(_serializers, academicYearId, const FullType(int)),
      if (gradeLevelId != null) r'gradeLevelId': encodeQueryParameter(_serializers, gradeLevelId, const FullType(int)),
      if (status != null) r'status': encodeQueryParameter(_serializers, status, const FullType(SectionStatus)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    BuiltList<Section>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(Section)]),
      ) as BuiltList<Section>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<Section>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Search staff members
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [q] 
  /// * [page] 
  /// * [size] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [StaffPage] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<StaffPage>> listStaff({ 
    required int xSchoolId,
    String? q,
    int? page = 0,
    int? size = 20,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/staff';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (q != null) r'q': encodeQueryParameter(_serializers, q, const FullType(String)),
      if (page != null) r'page': encodeQueryParameter(_serializers, page, const FullType(int)),
      if (size != null) r'size': encodeQueryParameter(_serializers, size, const FullType(int)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    StaffPage? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(StaffPage),
      ) as StaffPage;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<StaffPage>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// List guardians linked to a student; visible only to authorized staff and linked guardians
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [studentId] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BuiltList<Guardian>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<Guardian>>> listStudentGuardians({ 
    required int xSchoolId,
    required int studentId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/students/{studentId}/guardians'.replaceAll('{' r'studentId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, studentId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    BuiltList<Guardian>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(Guardian)]),
      ) as BuiltList<Guardian>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<Guardian>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Search and list students
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [q] 
  /// * [sectionId] 
  /// * [status] 
  /// * [page] 
  /// * [size] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [StudentPage] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<StudentPage>> listStudents({ 
    required int xSchoolId,
    String? q,
    int? sectionId,
    String? status,
    int? page = 0,
    int? size = 20,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/students';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (q != null) r'q': encodeQueryParameter(_serializers, q, const FullType(String)),
      if (sectionId != null) r'sectionId': encodeQueryParameter(_serializers, sectionId, const FullType(int)),
      if (status != null) r'status': encodeQueryParameter(_serializers, status, const FullType(String)),
      if (page != null) r'page': encodeQueryParameter(_serializers, page, const FullType(int)),
      if (size != null) r'size': encodeQueryParameter(_serializers, size, const FullType(int)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    StudentPage? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(StudentPage),
      ) as StudentPage;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<StudentPage>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// List the school&#39;s subjects
  /// All subjects of the selected school, ordered by code. Requires ACADEMIC_STRUCTURE_READ.
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [status] - Only subjects with this status. Omit to list all.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BuiltList<Subject>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<Subject>>> listSubjects({ 
    required int xSchoolId,
    SubjectStatus? status,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/subjects';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (status != null) r'status': encodeQueryParameter(_serializers, status, const FullType(SubjectStatus)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    BuiltList<Subject>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(Subject)]),
      ) as BuiltList<Subject>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<Subject>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// List school teaching assignments
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [academicYearId] 
  /// * [sectionId] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BuiltList<TeachingAssignment>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<TeachingAssignment>>> listTeachingAssignments({ 
    required int xSchoolId,
    int? academicYearId,
    int? sectionId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/teaching-assignments';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (academicYearId != null) r'academicYearId': encodeQueryParameter(_serializers, academicYearId, const FullType(int)),
      if (sectionId != null) r'sectionId': encodeQueryParameter(_serializers, sectionId, const FullType(int)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    BuiltList<TeachingAssignment>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(TeachingAssignment)]),
      ) as BuiltList<TeachingAssignment>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<TeachingAssignment>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Mark one notification as read
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [notificationId] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future]
  /// Throws [DioException] if API call or serialization fails
  Future<Response<void>> markNotificationRead({ 
    required int xSchoolId,
    required int notificationId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/notifications/{notificationId}/read'.replaceAll('{' r'notificationId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, notificationId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    return _response;
  }

  /// Publish and schedule an assessment
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [assessmentId] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [Assessment] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Assessment>> publishAssessment({ 
    required int xSchoolId,
    required int assessmentId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/assessments/{assessmentId}/publish'.replaceAll('{' r'assessmentId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, assessmentId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Assessment? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(Assessment),
      ) as Assessment;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Assessment>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Register an FCM device token for the authenticated user
  /// 
  ///
  /// Parameters:
  /// * [deviceRegistration] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future]
  /// Throws [DioException] if API call or serialization fails
  Future<Response<void>> registerDevice({ 
    required DeviceRegistration deviceRegistration,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/devices';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(DeviceRegistration);
      _bodyData = _serializers.serialize(deviceRegistration, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    return _response;
  }

  /// Replace guardian links and communication permissions
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [studentId] 
  /// * [studentGuardianLinks] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future]
  /// Throws [DioException] if API call or serialization fails
  Future<Response<void>> replaceStudentGuardians({ 
    required int xSchoolId,
    required int studentId,
    required StudentGuardianLinks studentGuardianLinks,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/students/{studentId}/guardians'.replaceAll('{' r'studentId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, studentId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'PUT',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(StudentGuardianLinks);
      _bodyData = _serializers.serialize(studentGuardianLinks, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    return _response;
  }

  /// Approve, edit or reject generated question candidates
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [jobId] 
  /// * [aiQuestionReview] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AiQuestionReviewResult] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AiQuestionReviewResult>> reviewAiGeneratedQuestions({ 
    required int xSchoolId,
    required int jobId,
    required AiQuestionReview aiQuestionReview,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/ai/jobs/{jobId}/review'.replaceAll('{' r'jobId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, jobId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(AiQuestionReview);
      _bodyData = _serializers.serialize(aiQuestionReview, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AiQuestionReviewResult? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AiQuestionReviewResult),
      ) as AiQuestionReviewResult;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AiQuestionReviewResult>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Teacher grades and provides feedback on a submission
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [assignmentId] 
  /// * [submissionId] 
  /// * [submissionReview] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AssignmentSubmission] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AssignmentSubmission>> reviewAssignmentSubmission({ 
    required int xSchoolId,
    required int assignmentId,
    required int submissionId,
    required SubmissionReview submissionReview,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/assignments/{assignmentId}/submissions/{submissionId}/review'.replaceAll('{' r'assignmentId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, assignmentId, const FullType(int)).toString()),).replaceAll('{' r'submissionId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, submissionId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(SubmissionReview);
      _bodyData = _serializers.serialize(submissionReview, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AssignmentSubmission? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AssignmentSubmission),
      ) as AssignmentSubmission;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AssignmentSubmission>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Revoke the current device token
  /// 
  ///
  /// Parameters:
  /// * [deviceRevocation] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future]
  /// Throws [DioException] if API call or serialization fails
  Future<Response<void>> revokeDevice({ 
    required DeviceRevocation deviceRevocation,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/devices';
    final _options = Options(
      method: r'DELETE',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(DeviceRevocation);
      _bodyData = _serializers.serialize(deviceRevocation, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    return _response;
  }

  /// Make an academic year the school&#39;s current year
  /// Requires ACADEMIC_STRUCTURE_MANAGE. Makes this year current and clears the previous current year in one transaction (at most one current year per school), which also increments the previous year&#39;s version. A PLANNED year becomes ACTIVE; the previous current year keeps its status. Setting an ARCHIVED year current returns 409 ACADEMIC_YEAR_STATE_CONFLICT. If the year is already current, returns it unchanged. A stale &#x60;version&#x60; returns 409 VERSION_CONFLICT; a missing or foreign id returns 404 NOT_FOUND. Returns the whole updated year.
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [academicYearId] 
  /// * [versionedCommand] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AcademicYear] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AcademicYear>> setCurrentAcademicYear({ 
    required int xSchoolId,
    required int academicYearId,
    required VersionedCommand versionedCommand,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/academic-years/{academicYearId}/current'.replaceAll('{' r'academicYearId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, academicYearId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(VersionedCommand);
      _bodyData = _serializers.serialize(versionedCommand, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AcademicYear? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AcademicYear),
      ) as AcademicYear;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AcademicYear>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Start an assessment attempt for the authenticated student
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [assessmentId] 
  /// * [idempotencyKey] - Recommended for retries of bulk or create operations.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AssessmentAttempt] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AssessmentAttempt>> startAssessmentAttempt({ 
    required int xSchoolId,
    required int assessmentId,
    String? idempotencyKey,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/assessments/{assessmentId}/attempts'.replaceAll('{' r'assessmentId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, assessmentId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        if (idempotencyKey != null) r'Idempotency-Key': idempotencyKey,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AssessmentAttempt? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AssessmentAttempt),
      ) as AssessmentAttempt;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AssessmentAttempt>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Submit answers and finalize a student assessment attempt
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [attemptId] 
  /// * [assessmentAttemptSubmit] 
  /// * [idempotencyKey] - Recommended for retries of bulk or create operations.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AssessmentAttempt] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AssessmentAttempt>> submitAssessmentAttempt({ 
    required int xSchoolId,
    required int attemptId,
    required AssessmentAttemptSubmit assessmentAttemptSubmit,
    String? idempotencyKey,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/assessment-attempts/{attemptId}/submit'.replaceAll('{' r'attemptId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, attemptId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        if (idempotencyKey != null) r'Idempotency-Key': idempotencyKey,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(AssessmentAttemptSubmit);
      _bodyData = _serializers.serialize(assessmentAttemptSubmit, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AssessmentAttempt? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AssessmentAttempt),
      ) as AssessmentAttempt;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AssessmentAttempt>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Submit or resubmit assignment work as the authenticated student
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [assignmentId] 
  /// * [assignmentSubmissionCreate] 
  /// * [idempotencyKey] - Recommended for retries of bulk or create operations.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AssignmentSubmission] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AssignmentSubmission>> submitAssignment({ 
    required int xSchoolId,
    required int assignmentId,
    required AssignmentSubmissionCreate assignmentSubmissionCreate,
    String? idempotencyKey,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/assignments/{assignmentId}/submissions'.replaceAll('{' r'assignmentId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, assignmentId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        if (idempotencyKey != null) r'Idempotency-Key': idempotencyKey,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(AssignmentSubmissionCreate);
      _bodyData = _serializers.serialize(assignmentSubmissionCreate, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AssignmentSubmission? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AssignmentSubmission),
      ) as AssignmentSubmission;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AssignmentSubmission>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Update an academic year
  /// JSON merge patch (RFC 7396); requires ACADEMIC_STRUCTURE_MANAGE. The body must carry the &#x60;version&#x60; last read; a stale version returns 409 VERSION_CONFLICT. An id that does not exist or belongs to another school returns the same 404 NOT_FOUND. An ARCHIVED year is read-only: any patch returns 409 ACADEMIC_YEAR_STATE_CONFLICT. The resulting dates must satisfy endsOn &gt; startsOn (400 VALIDATION_FAILED) and must not overlap another non-ARCHIVED year (409 ACADEMIC_YEAR_OVERLAP); a duplicate name returns 409 DUPLICATE_NAME. Returns the whole updated year.
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [academicYearId] 
  /// * [academicYearPatch] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AcademicYear] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AcademicYear>> updateAcademicYear({ 
    required int xSchoolId,
    required int academicYearId,
    required AcademicYearPatch academicYearPatch,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/academic-years/{academicYearId}'.replaceAll('{' r'academicYearId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, academicYearId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'PATCH',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/merge-patch+json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(AcademicYearPatch);
      _bodyData = _serializers.serialize(academicYearPatch, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AcademicYear? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AcademicYear),
      ) as AcademicYear;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AcademicYear>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Update a campus
  /// JSON merge patch (RFC 7396); requires SCHOOL_PROFILE_MANAGE. The body must carry the &#x60;version&#x60; last read; a stale version returns 409 VERSION_CONFLICT. A campus id that does not exist or belongs to another school returns the same 404 NOT_FOUND. State rules return 409 CAMPUS_STATE_CONFLICT: deactivating the default campus, deactivating the last ACTIVE campus, setting &#x60;isDefault: false&#x60; on the default campus (make another campus the default instead), or making an INACTIVE campus the default. Setting &#x60;isDefault: true&#x60; makes this campus the default and clears the previous default in one transaction, which also increments the previous default&#39;s version. Returns the whole updated campus.
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [campusId] 
  /// * [campusPatch] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [Campus] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Campus>> updateCampus({ 
    required int xSchoolId,
    required int campusId,
    required CampusPatch campusPatch,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/campuses/{campusId}'.replaceAll('{' r'campusId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, campusId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'PATCH',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/merge-patch+json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(CampusPatch);
      _bodyData = _serializers.serialize(campusPatch, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Campus? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(Campus),
      ) as Campus;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Campus>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Update a grade level
  /// JSON merge patch (RFC 7396); requires ACADEMIC_STRUCTURE_MANAGE. The body must carry the &#x60;version&#x60; last read; a stale version returns 409 VERSION_CONFLICT. An id that does not exist or belongs to another school returns the same 404 NOT_FOUND. A displayOrder used by another grade returns 409 DUPLICATE_DISPLAY_ORDER. Deactivating a grade does not change its existing sections; new sections need an ACTIVE grade. Returns the whole updated grade level.
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [gradeLevelId] 
  /// * [gradeLevelPatch] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [GradeLevel] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<GradeLevel>> updateGradeLevel({ 
    required int xSchoolId,
    required int gradeLevelId,
    required GradeLevelPatch gradeLevelPatch,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/grade-levels/{gradeLevelId}'.replaceAll('{' r'gradeLevelId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, gradeLevelId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'PATCH',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/merge-patch+json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(GradeLevelPatch);
      _bodyData = _serializers.serialize(gradeLevelPatch, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    GradeLevel? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(GradeLevel),
      ) as GradeLevel;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<GradeLevel>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Update a school&#39;s profile or status (Platform Admin)
  /// Platform operation (ADR-028): does not use school context and ignores X-School-Id if sent; the school is the one in the path. JSON merge patch (RFC 7396); requires the platform permission SCHOOL_UPDATE, and also SCHOOL_STATUS_CHANGE when the body contains &#x60;status&#x60;; any other caller gets 403 PERMISSION_DENIED. The body must carry the &#x60;version&#x60; last read; a stale version returns 409 VERSION_CONFLICT. The version is the school&#39;s, shared with updateSchoolProfile, so an edit by the School Admin also makes this version stale. Profile fields follow the SchoolProfilePatch rules. &#x60;status&#x60; may move only between ACTIVE and SUSPENDED: setting CLOSED, or changing the status of a CLOSED school, returns 409 SCHOOL_STATE_CONFLICT. Suspension takes effect on each member&#39;s next request (ADR-019). One audit row is written per successful change (SCHOOL_PROFILE_UPDATED, SCHOOL_STATUS_CHANGED with &#x60;statusReason&#x60; as its reason). An unknown school id returns 404 NOT_FOUND. Returns the whole updated school with its default campus.
  ///
  /// Parameters:
  /// * [schoolId] 
  /// * [platformSchoolPatch] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [PlatformSchool] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<PlatformSchool>> updatePlatformSchool({ 
    required int schoolId,
    required PlatformSchoolPatch platformSchoolPatch,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/platform/schools/{schoolId}'.replaceAll('{' r'schoolId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, schoolId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'PATCH',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/merge-patch+json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(PlatformSchoolPatch);
      _bodyData = _serializers.serialize(platformSchoolPatch, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    PlatformSchool? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(PlatformSchool),
      ) as PlatformSchool;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<PlatformSchool>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Update a school&#39;s default campus name and address (Platform Admin)
  /// Platform operation (ADR-028): does not use school context and ignores X-School-Id if sent; the school is the one in the path. JSON merge patch (RFC 7396) of the default campus name and address only; requires the platform permission SCHOOL_UPDATE; any other caller gets 403 PERMISSION_DENIED. The body must carry the campus &#x60;version&#x60; last read (PlatformSchool.defaultCampus.version); a stale version returns 409 VERSION_CONFLICT. An unknown school id, or a school without a default campus, returns 404 NOT_FOUND. One CAMPUS_UPDATED audit row is written per successful change. Returns the whole school with its updated default campus.
  ///
  /// Parameters:
  /// * [schoolId] 
  /// * [platformCampusPatch] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [PlatformSchool] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<PlatformSchool>> updatePlatformSchoolDefaultCampus({ 
    required int schoolId,
    required PlatformCampusPatch platformCampusPatch,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/platform/schools/{schoolId}/default-campus'.replaceAll('{' r'schoolId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, schoolId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'PATCH',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/merge-patch+json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(PlatformCampusPatch);
      _bodyData = _serializers.serialize(platformCampusPatch, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    PlatformSchool? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(PlatformSchool),
      ) as PlatformSchool;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<PlatformSchool>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Edit a question-bank item owned by the school
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [questionId] 
  /// * [questionPatch] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [Question] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Question>> updateQuestionBankItem({ 
    required int xSchoolId,
    required int questionId,
    required QuestionPatch questionPatch,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/question-bank/{questionId}'.replaceAll('{' r'questionId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, questionId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'PATCH',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/merge-patch+json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(QuestionPatch);
      _bodyData = _serializers.serialize(questionPatch, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Question? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(Question),
      ) as Question;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Question>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Update the selected school&#39;s editable profile fields
  /// JSON merge patch (RFC 7396) of the editable profile fields; requires SCHOOL_PROFILE_MANAGE (ADR-027). The body must carry the &#x60;version&#x60; last read; a stale version returns 409 VERSION_CONFLICT. Fields that are not sent stay unchanged. See SchoolProfilePatch for clearing, read-only and unknown fields. One audit row is written per successful change. Returns the whole updated profile with its new version.
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [schoolProfilePatch] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [SchoolProfile] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SchoolProfile>> updateSchoolProfile({ 
    required int xSchoolId,
    required SchoolProfilePatch schoolProfilePatch,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/school/profile';
    final _options = Options(
      method: r'PATCH',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/merge-patch+json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(SchoolProfilePatch);
      _bodyData = _serializers.serialize(schoolProfilePatch, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    SchoolProfile? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(SchoolProfile),
      ) as SchoolProfile;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SchoolProfile>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Update a section
  /// JSON merge patch (RFC 7396); requires ACADEMIC_STRUCTURE_MANAGE. The body must carry the &#x60;version&#x60; last read; a stale version returns 409 VERSION_CONFLICT. An id that does not exist or belongs to another school returns the same 404 NOT_FOUND (also for a foreign campusId). An ARCHIVED section, or any section of an ARCHIVED year, is read-only and returns 409 SECTION_STATE_CONFLICT; moving to an INACTIVE campus returns 409 SECTION_STATE_CONFLICT with a fieldErrors entry for &#x60;campusId&#x60;. A duplicate name in the same year and grade returns 409 DUPLICATE_NAME. Returns the whole updated section.
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [sectionId] 
  /// * [sectionPatch] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [Section] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Section>> updateSection({ 
    required int xSchoolId,
    required int sectionId,
    required SectionPatch sectionPatch,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/sections/{sectionId}'.replaceAll('{' r'sectionId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, sectionId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'PATCH',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/merge-patch+json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(SectionPatch);
      _bodyData = _serializers.serialize(sectionPatch, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Section? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(Section),
      ) as Section;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Section>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Update editable student profile fields
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [studentId] 
  /// * [studentPatch] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [Student] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Student>> updateStudent({ 
    required int xSchoolId,
    required int studentId,
    required StudentPatch studentPatch,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/students/{studentId}'.replaceAll('{' r'studentId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, studentId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'PATCH',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/merge-patch+json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(StudentPatch);
      _bodyData = _serializers.serialize(studentPatch, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Student? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(Student),
      ) as Student;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Student>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Update a subject
  /// JSON merge patch (RFC 7396); requires SUBJECT_MANAGE, held by SCHOOL_ADMIN and PRINCIPAL (ADR-031). The body must carry the &#x60;version&#x60; last read; a stale version returns 409 VERSION_CONFLICT. An id that does not exist or belongs to another school returns the same 404 NOT_FOUND. Returns the whole updated subject.
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [subjectId] 
  /// * [subjectPatch] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [Subject] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Subject>> updateSubject({ 
    required int xSchoolId,
    required int subjectId,
    required SubjectPatch subjectPatch,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/subjects/{subjectId}'.replaceAll('{' r'subjectId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, subjectId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'PATCH',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/merge-patch+json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(SubjectPatch);
      _bodyData = _serializers.serialize(subjectPatch, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Subject? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(Subject),
      ) as Subject;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Subject>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Bulk save attendance records; safe to retry with the same idempotency key
  /// 
  ///
  /// Parameters:
  /// * [xSchoolId] - School context selector. Send exactly one X-School-Id header whose value is the canonical positive decimal school id, 1 to 2^53 - 1 (ADR-018). On every request the server checks it against the caller's ACTIVE membership in an ACTIVE school (ADR-019). An absent, empty or repeated header returns 400 with code SCHOOL_CONTEXT_REQUIRED. Any other failure (malformed or non-canonical value, unknown school, another school, inactive school or membership, no usable role) returns 403 with code SCHOOL_ACCESS_DENIED and an identical body whatever the cause.
  /// * [sessionId] 
  /// * [attendanceBulkUpsert] 
  /// * [idempotencyKey] - Recommended for retries of bulk or create operations.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AttendanceBulkResult] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AttendanceBulkResult>> upsertAttendanceRecords({ 
    required int xSchoolId,
    required int sessionId,
    required AttendanceBulkUpsert attendanceBulkUpsert,
    String? idempotencyKey,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/attendance/sessions/{sessionId}/records'.replaceAll('{' r'sessionId' '}', Uri.encodeComponent(encodeQueryParameter(_serializers, sessionId, const FullType(int)).toString()),);
    final _options = Options(
      method: r'PUT',
      headers: <String, dynamic>{
        r'X-School-Id': xSchoolId,
        if (idempotencyKey != null) r'Idempotency-Key': idempotencyKey,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(AttendanceBulkUpsert);
      _bodyData = _serializers.serialize(attendanceBulkUpsert, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AttendanceBulkResult? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AttendanceBulkResult),
      ) as AttendanceBulkResult;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AttendanceBulkResult>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

}
