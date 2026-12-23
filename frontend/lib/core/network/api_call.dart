import 'package:dio/dio.dart';

import '../errors/api_failure.dart';

/// Runs a generated-client [request] and returns its body. Every failure is
/// thrown as an [ApiFailure]; a missing body is an [ApiFailureKind.unknown]
/// failure naming [operation] (diagnostics only).
Future<T> callApi<T>(
  Future<Response<T>> Function() request,
  String operation,
) async {
  final Response<T> response;
  try {
    response = await request();
  } on DioException catch (error) {
    throw ApiFailure.from(error);
  }
  final T? data = response.data;
  if (data == null) {
    throw ApiFailure(ApiFailureKind.unknown, detail: '$operation: no body');
  }
  return data;
}
