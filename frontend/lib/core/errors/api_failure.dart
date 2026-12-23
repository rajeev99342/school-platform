import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:school_api_client/school_api_client.dart';

import 'api_problem.dart';

/// What went wrong with an API call, from the problem `code` (ADR-027) or
/// the transport failure. Unknown codes map to [unknown].
enum ApiFailureKind {
  /// 400 `VALIDATION_FAILED`, with [ApiFailure.fieldErrors].
  validation,

  /// 400 `INVALID_REQUEST` (malformed body).
  invalidRequest,

  /// 403 `PERMISSION_DENIED`.
  permissionDenied,

  /// 403 `SCHOOL_ACCESS_DENIED` (handled centrally by the HTTP layer too).
  schoolAccessDenied,

  /// 404 `NOT_FOUND`.
  notFound,

  /// 409 `VERSION_CONFLICT`: re-read and retry.
  versionConflict,

  /// 409 `DUPLICATE_CODE`, with a field error for `code`.
  duplicateCode,

  /// 409 `DUPLICATE_NAME`, with a field error for `name`.
  duplicateName,

  /// 409 `DUPLICATE_DISPLAY_ORDER`, with a field error for `displayOrder`.
  duplicateDisplayOrder,

  /// 409 `ACADEMIC_YEAR_OVERLAP`, with field errors for `startsOn` and
  /// `endsOn`.
  academicYearOverlap,

  /// 409 `CAMPUS_STATE_CONFLICT` or another `<THING>_STATE_CONFLICT`.
  stateConflict,

  /// The server could not be reached.
  network,

  /// Anything else.
  unknown,
}

/// A failed API call, mapped once in the repository so view models never
/// look at Dio or raw problem bodies.
@immutable
class ApiFailure implements Exception {
  const ApiFailure(
    this.kind, {
    this.code,
    this.detail,
    this.fieldErrors = const <String, String>{},
  });

  /// Maps any error thrown by a generated-client call.
  factory ApiFailure.from(Object error) {
    if (error is ApiFailure) {
      return error;
    }
    if (error is! DioException) {
      return const ApiFailure(ApiFailureKind.unknown);
    }
    switch (error.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.transformTimeout:
        return const ApiFailure(ApiFailureKind.network);
      case DioExceptionType.badResponse:
      case DioExceptionType.badCertificate:
      case DioExceptionType.cancel:
      case DioExceptionType.unknown:
        break;
    }
    final Problem? problem = _problemOf(error);
    final String? code = problem?.code ?? apiProblemCode(error);
    final Map<String, String> fields = <String, String>{
      for (final ProblemFieldErrorsInner e
          in problem?.fieldErrors ?? const <ProblemFieldErrorsInner>[])
        e.field: e.message,
    };
    return ApiFailure(
      _kindOf(code),
      code: code,
      detail: problem?.detail,
      fieldErrors: Map<String, String>.unmodifiable(fields),
    );
  }

  final ApiFailureKind kind;
  final String? code;

  /// The problem `detail`, kept for diagnostics only. Never shown to users
  /// (ADR-022): messages are chosen from [kind] and the client's state.
  final String? detail;

  /// Field errors keyed by the request-body path (`address.pinCode`).
  final Map<String, String> fieldErrors;

  static ApiFailureKind _kindOf(String? code) {
    switch (code) {
      case 'VALIDATION_FAILED':
        return ApiFailureKind.validation;
      case 'INVALID_REQUEST':
        return ApiFailureKind.invalidRequest;
      case 'PERMISSION_DENIED':
        return ApiFailureKind.permissionDenied;
      case 'SCHOOL_ACCESS_DENIED':
        return ApiFailureKind.schoolAccessDenied;
      case 'NOT_FOUND':
        return ApiFailureKind.notFound;
      case 'VERSION_CONFLICT':
        return ApiFailureKind.versionConflict;
      case 'DUPLICATE_CODE':
        return ApiFailureKind.duplicateCode;
      case 'DUPLICATE_NAME':
        return ApiFailureKind.duplicateName;
      case 'DUPLICATE_DISPLAY_ORDER':
        return ApiFailureKind.duplicateDisplayOrder;
      case 'ACADEMIC_YEAR_OVERLAP':
        return ApiFailureKind.academicYearOverlap;
    }
    if (code != null && code.endsWith('_STATE_CONFLICT')) {
      return ApiFailureKind.stateConflict;
    }
    return ApiFailureKind.unknown;
  }

  static Problem? _problemOf(DioException error) {
    Object? body = error.response?.data;
    if (body is String) {
      try {
        body = jsonDecode(body);
      } on FormatException {
        return null;
      }
    }
    if (body is! Map) {
      return null;
    }
    try {
      return standardSerializers.deserializeWith(Problem.serializer, body);
    } on Object {
      return null; // Not a full Problem; the code alone is still read.
    }
  }

  @override
  String toString() => 'ApiFailure($kind, $code)';
}
