import 'package:dio/dio.dart';

import '../tenancy/current_user_repository.dart';
import '../l10n/strings.dart';
import 'api_failure.dart';
import 'api_problem.dart';

/// Stable error kinds shown to users. Chosen from the problem `code` (or
/// the transport failure) only; the server's `detail`, `title` and any
/// exception text are never shown (ADR-022).
enum UserErrorKind { network, accountInactive, schoolAccessDenied, generic }

UserErrorKind userErrorKind(Object? error) {
  if (error is AccountInactiveException) {
    return UserErrorKind.accountInactive;
  }
  if (error is DioException) {
    switch (error.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.transformTimeout:
        return UserErrorKind.network;
      case DioExceptionType.badResponse:
      case DioExceptionType.badCertificate:
      case DioExceptionType.cancel:
      case DioExceptionType.unknown:
        break;
    }
    return switch (apiProblemCode(error)) {
      'ACCOUNT_INACTIVE' => UserErrorKind.accountInactive,
      'SCHOOL_ACCESS_DENIED' => UserErrorKind.schoolAccessDenied,
      _ => UserErrorKind.generic,
    };
  }
  return UserErrorKind.generic;
}

/// Localized message for [kind].
String userErrorMessage(UserErrorKind kind) => switch (kind) {
  UserErrorKind.network =>
    "We couldn't reach the server. Check your connection and try again.",
  UserErrorKind.accountInactive => 'Please contact your school for help.',
  UserErrorKind.schoolAccessDenied =>
    "You can't use this school right now. Choose another school.",
  UserErrorKind.generic => 'Something went wrong. Please try again.',
};

/// Form-level message for a failed configuration write or read (ADR-027).
/// Only a state conflict shows the server's `detail` (it explains which
/// rule applies), as plain text and capped in length; every other kind uses
/// a fixed string.
String apiFailureMessage(ApiFailure failure) => switch (failure.kind) {
  ApiFailureKind.versionConflict => Strings.errVersionConflict,
  ApiFailureKind.duplicateCode => Strings.errDuplicateCode,
  ApiFailureKind.permissionDenied => Strings.errPermissionDenied,
  ApiFailureKind.notFound => Strings.errNotFound,
  ApiFailureKind.validation => Strings.errValidation,
  ApiFailureKind.invalidRequest => Strings.errInvalidRequest,
  ApiFailureKind.stateConflict => _detailOr(
    failure.detail,
    Strings.errStateConflict,
  ),
  ApiFailureKind.network => Strings.errNetwork,
  ApiFailureKind.schoolAccessDenied => Strings.errSchoolAccess,
  ApiFailureKind.unknown => Strings.errGeneric,
};

String _detailOr(String? detail, String fallback) {
  if (detail == null || detail.trim().isEmpty) {
    return fallback;
  }
  return detail.length > 300 ? '${detail.substring(0, 300)}…' : detail;
}
