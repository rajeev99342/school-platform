import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_api_client/school_api_client.dart';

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

/// The current user, kept in memory only. Refresh with
/// `ref.invalidate(currentUserProvider)`.
final FutureProvider<CurrentUser> currentUserProvider =
    FutureProvider<CurrentUser>(
      (Ref ref) => ref.watch(currentUserRepositoryProvider).fetch(),
    );
