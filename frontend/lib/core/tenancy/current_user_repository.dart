import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_api_client/school_api_client.dart';

import '../auth/auth_controller.dart';
import '../auth/auth_state.dart';
import '../errors/api_problem.dart';
import '../network/api_client_provider.dart';

/// Thrown when `GET /me` returns 403 `ACCOUNT_INACTIVE` (locked or disabled
/// account; the server does not say which).
class AccountInactiveException implements Exception {
  const AccountInactiveException();

  @override
  String toString() => 'AccountInactiveException';
}

/// Reads the signed-in user and the schools they can use (`GET /me`).
///
/// `/me` takes no school context: no `X-School-Id` header is ever sent.
class CurrentUserRepository {
  CurrentUserRepository(this._api);

  final DefaultApi _api;

  /// Fetches the current user. Throws [AccountInactiveException] for 403
  /// `ACCOUNT_INACTIVE`; any other failure is rethrown as the [DioException].
  Future<CurrentUser> fetch() async {
    final Response<CurrentUser> response;
    try {
      response = await _api.getCurrentUser();
    } on DioException catch (error) {
      if (error.response?.statusCode == 403 &&
          apiProblemCode(error) == 'ACCOUNT_INACTIVE') {
        throw const AccountInactiveException();
      }
      rethrow;
    }
    final CurrentUser? user = response.data;
    if (user == null) {
      throw const FormatException('GET /me returned an empty body');
    }
    return user;
  }
}

final Provider<CurrentUserRepository> currentUserRepositoryProvider =
    Provider<CurrentUserRepository>(
      (Ref ref) => CurrentUserRepository(
        ref.watch(schoolApiClientProvider).getDefaultApi(),
      ),
    );

/// Thrown instead of calling `/me` when nobody is signed in.
class NotSignedInException implements Exception {
  const NotSignedInException();

  @override
  String toString() => 'NotSignedInException';
}

/// `GET /me` for one session, kept in memory only.
///
/// Keyed by [SessionKey]: a new session (sign-out, expiry, another subject)
/// is a new provider instance, so a previous user's value can never show
/// while the new one loads (Riverpod keeps the old value during a reload of
/// the same instance). Refresh with `ref.invalidate(currentUserProvider)`.
final currentUserProvider = FutureProvider.autoDispose
    .family<CurrentUser, SessionKey>(
      (Ref ref, SessionKey key) =>
          ref.watch(currentUserRepositoryProvider).fetch(),
    );

/// `/me` of the current session, or null when not signed in (no HTTP call).
final Provider<AsyncValue<CurrentUser>?> currentUserStateProvider =
    Provider<AsyncValue<CurrentUser>?>((Ref ref) {
      final SessionKey? key = ref.watch(sessionKeyProvider);
      return key == null ? null : ref.watch(currentUserProvider(key));
    });

/// Loads `/me` for the current session (tests and imperative callers).
Future<CurrentUser> loadCurrentUser(Ref ref) {
  final SessionKey? key = ref.read(sessionKeyProvider);
  if (key == null) {
    return Future<CurrentUser>.error(const NotSignedInException());
  }
  return ref.read(currentUserProvider(key).future);
}
