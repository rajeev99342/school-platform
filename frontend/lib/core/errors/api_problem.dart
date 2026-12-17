import 'dart:convert';

import 'package:dio/dio.dart';

/// Stable machine-readable `code` of an RFC 7807 `Problem` error body, or
/// null when [error] carries no response or the body has no `code`.
///
/// The contract defines `code` as an open set: callers must tolerate codes
/// they do not know.
String? apiProblemCode(DioException error) {
  Object? body = error.response?.data;
  if (body is String) {
    try {
      body = jsonDecode(body);
    } on FormatException {
      return null;
    }
  }
  if (body is Map) {
    final Object? code = body['code'];
    return code is String ? code : null;
  }
  return null;
}
