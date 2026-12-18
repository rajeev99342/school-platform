import 'package:dio/dio.dart';

import '../tenancy/current_user_repository.dart';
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
