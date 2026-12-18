import 'package:dio/dio.dart';

import '../auth/auth_controller.dart';
import '../auth/oidc_client.dart';

/// True when [uri] targets the API: same scheme, host and port as [apiBase]
/// and a path equal to or below its base path. Nothing else gets a bearer
/// token (not the issuer, not another host, port or scheme) (ADR-021).
bool isApiRequest(Uri uri, Uri apiBase) {
  if (uri.scheme != apiBase.scheme ||
      uri.host.toLowerCase() != apiBase.host.toLowerCase() ||
      uri.port != apiBase.port ||
      uri.userInfo.isNotEmpty) {
    return false;
  }
  String base = apiBase.path;
  while (base.endsWith('/')) {
    base = base.substring(0, base.length - 1);
  }
  return uri.path == base || uri.path.startsWith('$base/');
}

/// Marks a request that was already retried once after a 401.
const String authRetriedKey = 'authRetried';

/// The session generation a request was sent under.
const String authGenerationKey = 'authGeneration';

/// Attaches `Authorization: Bearer` to API requests and handles 401 with one
/// shared refresh and one retry (ADR-021).
///
/// It is a plain [Interceptor], not a `QueuedInterceptor`: the retry runs
/// through the same Dio, and a queued error handler would deadlock on a
/// second 401. Single-flight refresh lives in [AuthSession].
///
/// - 401: one refresh (shared by concurrent requests) and one retry of the
///   same request (same headers, so the same `Idempotency-Key`). A second
///   401, or a refused refresh, expires the session.
/// - Provider unreachable during refresh: the request fails, the session
///   stays.
/// - 403 never refreshes.
/// - Responses that belong to an ended session are dropped.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this._apiBase,
    required this._session,
    required this._retryClient,
  });

  final Uri _apiBase;
  final AuthSession _session;
  final Dio Function() _retryClient;

  static const String _authorization = 'Authorization';

  bool _isStale(RequestOptions options) {
    final Object? generation = options.extra[authGenerationKey];
    return generation is int && generation != _session.generation;
  }

  DioException _dropped(RequestOptions options) => DioException(
    requestOptions: options,
    type: DioExceptionType.cancel,
    error: 'session ended',
  );

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    _removeAuthorization(options);
    if (!isApiRequest(options.uri, _apiBase)) {
      handler.next(options);
      return;
    }
    // A request already stamped by an ended session (e.g. a retry or a
    // copied RequestOptions) is never re-stamped for the new one (S6-08).
    if (_isStale(options)) {
      handler.reject(_dropped(options));
      return;
    }
    final int generation = _session.generation;
    options.extra[authGenerationKey] = generation;
    options.cancelToken ??= _session.cancelToken;
    final String? token = await _session.validAccessToken();
    if (token == null || generation != _session.generation) {
      handler.reject(_dropped(options));
      return;
    }
    options.headers[_authorization] = 'Bearer $token';
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    if (_isStale(response.requestOptions)) {
      handler.reject(_dropped(response.requestOptions));
      return;
    }
    if (isApiRequest(response.requestOptions.uri, _apiBase)) {
      _session.markAuthenticatedResponse();
    }
    handler.next(response);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final RequestOptions options = err.requestOptions;
    if (_isStale(options)) {
      handler.reject(_dropped(options));
      return;
    }
    if (err.response?.statusCode != 401 ||
        !isApiRequest(options.uri, _apiBase)) {
      handler.next(err);
      return;
    }
    if (options.extra[authRetriedKey] == true) {
      await _session.expire();
      handler.next(err);
      return;
    }
    final String? used = _bearerOf(options);
    final String? fresh;
    try {
      fresh = await _session.refreshAfterUnauthorized(used);
    } on OidcNetworkFailure {
      handler.next(err);
      return;
    }
    if (fresh == null || _isStale(options)) {
      handler.next(err);
      return;
    }
    final RequestOptions retry = options.copyWith(
      extra: <String, dynamic>{...options.extra, authRetriedKey: true},
    );
    try {
      handler.resolve(await _retryClient().fetch<dynamic>(retry));
    } on DioException catch (retryError) {
      // The retry already went through every interceptor.
      handler.reject(retryError);
    }
  }

  static void _removeAuthorization(RequestOptions options) {
    options.headers.removeWhere(
      (String key, dynamic _) => key.toLowerCase() == 'authorization',
    );
  }

  static String? _bearerOf(RequestOptions options) {
    final Object? value = options.headers[_authorization];
    if (value is String && value.startsWith('Bearer ')) {
      return value.substring('Bearer '.length);
    }
    return null;
  }
}
