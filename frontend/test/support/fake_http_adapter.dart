import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// Canned HTTP response for [FakeHttpAdapter].
class CannedResponse {
  const CannedResponse(this.statusCode, this.body, {String? contentType})
    : contentType = contentType ?? 'application/json';

  final int statusCode;
  final Object body;
  final String contentType;
}

/// Dio adapter that never touches the network: it records each request and
/// answers with the next canned JSON response, so the generated SDK's real
/// deserialization runs.
class FakeHttpAdapter implements HttpClientAdapter {
  FakeHttpAdapter(List<CannedResponse> responses, {this.handler})
    : _responses = List<CannedResponse>.of(responses);

  final List<CannedResponse> _responses;
  final List<RequestOptions> requests = <RequestOptions>[];

  /// The encoded request body of each request (null when there is none),
  /// exactly as it went on the wire.
  final List<String?> bodies = <String?>[];

  /// Optional per-request answer; wins over the queue. May delay or throw
  /// (for example a [DioException] of type connectionError).
  Future<CannedResponse> Function(RequestOptions options)? handler;

  /// Requests whose path ends with [suffix].
  List<RequestOptions> requestsTo(String suffix) => requests
      .where((RequestOptions r) => r.uri.path.endsWith(suffix))
      .toList();

  /// Replaces the queued responses.
  void enqueue(List<CannedResponse> responses) {
    _responses
      ..clear()
      ..addAll(responses);
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    bodies.add(
      requestStream == null
          ? null
          : utf8.decode(
              await requestStream.expand((Uint8List chunk) => chunk).toList(),
            ),
    );
    final Future<CannedResponse> Function(RequestOptions)? answer = handler;
    if (answer != null) {
      final CannedResponse response = await answer(options);
      return ResponseBody.fromString(
        jsonEncode(response.body),
        response.statusCode,
        headers: <String, List<String>>{
          Headers.contentTypeHeader: <String>[response.contentType],
        },
      );
    }
    if (_responses.isEmpty) {
      throw StateError('No canned response for ${options.uri}');
    }
    final CannedResponse next = _responses.length == 1
        ? _responses.first
        : _responses.removeAt(0);
    return ResponseBody.fromString(
      jsonEncode(next.body),
      next.statusCode,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[next.contentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Map<String, Object?> membershipJson(
  int schoolId,
  String schoolName, [
  List<String> roles = const <String>['TEACHER'],
]) => <String, Object?>{
  'schoolId': schoolId,
  'schoolName': schoolName,
  'roles': roles,
  'status': 'ACTIVE',
};

Map<String, Object?> currentUserJson({
  int userId = 7,
  String? fullName = 'Test Teacher',
  bool platformAdmin = false,
  List<Map<String, Object?>> memberships = const <Map<String, Object?>>[],
}) => <String, Object?>{
  'userId': userId,
  'fullName': fullName,
  'platformAdmin': platformAdmin,
  'memberships': memberships,
};

Map<String, Object?> problemJson(
  int status,
  String code, {
  String? detail,
  Map<String, String>? fieldErrors,
}) => <String, Object?>{
  'type': 'about:blank',
  'title': 'Problem',
  'status': status,
  'code': code,
  'detail': ?detail,
  if (fieldErrors != null)
    'fieldErrors': <Map<String, String>>[
      for (final MapEntry<String, String> e in fieldErrors.entries)
        <String, String>{'field': e.key, 'message': e.value},
    ],
};
