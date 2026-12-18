import 'package:dio/dio.dart';

import '../errors/api_problem.dart';

/// Handles `403 SCHOOL_ACCESS_DENIED` centrally (ADR-022).
///
/// It reads the request's `X-School-Id` header (it never sets it; there is
/// still one header source, ADR-020) and calls [onDenied] only when that id
/// equals the current selection. It never retries the request: the error
/// still reaches the caller.
class SchoolAccessDeniedInterceptor extends Interceptor {
  SchoolAccessDeniedInterceptor({
    required this._currentSchoolId,
    required this._onDenied,
  });

  final int? Function() _currentSchoolId;
  final void Function(int schoolId) _onDenied;

  static const String schoolHeader = 'X-School-Id';

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 403 &&
        apiProblemCode(err) == 'SCHOOL_ACCESS_DENIED') {
      final int? requested = _headerSchoolId(err.requestOptions);
      if (requested != null && requested == _currentSchoolId()) {
        _onDenied(requested);
      }
    }
    handler.next(err);
  }

  static int? _headerSchoolId(RequestOptions options) {
    for (final MapEntry<String, dynamic> entry in options.headers.entries) {
      if (entry.key.toLowerCase() == schoolHeader.toLowerCase()) {
        final Object? value = entry.value;
        return value is int ? value : int.tryParse('$value');
      }
    }
    return null;
  }
}
