import 'package:dio/dio.dart';

import 'package:cineverse/features/auth/data/models/auth_models.dart';

class AuthRemoteDataSource {
  final Dio _dio;

  AuthRemoteDataSource(this._dio);

  /// Step 1: Create a new request token.
  Future<RequestTokenResponse> createRequestToken() async {
    final response = await _dio.get('/authentication/token/new');
    return RequestTokenResponse.fromJson(response.data as Map<String, dynamic>);
  }

  /// Step 2: Validate request token with user credentials.
  Future<RequestTokenResponse> validateWithLogin(LoginRequest body) async {
    final response = await _dio.post(
      '/authentication/token/validate_with_login',
      data: body.toJson(),
    );
    return RequestTokenResponse.fromJson(response.data as Map<String, dynamic>);
  }

  /// Step 3: Create a new session from a validated request token.
  Future<SessionResponse> createSession(SessionRequest body) async {
    final response = await _dio.post(
      '/authentication/session/new',
      data: body.toJson(),
    );
    return SessionResponse.fromJson(response.data as Map<String, dynamic>);
  }

  /// Delete (logout) an existing session.
  Future<void> deleteSession(DeleteSessionRequest body) async {
    await _dio.delete(
      '/authentication/session',
      data: body.toJson(),
    );
  }

  /// Fetch account details for the current session.
  Future<AccountResponse> getAccountDetails(String sessionId) async {
    final response = await _dio.get(
      '/account',
      queryParameters: {'session_id': sessionId},
    );
    return AccountResponse.fromJson(response.data as Map<String, dynamic>);
  }

  /// Create a guest session (no credentials required).
  Future<GuestSessionResponse> createGuestSession() async {
    final response = await _dio.get('/authentication/guest_session/new');
    return GuestSessionResponse.fromJson(
      response.data as Map<String, dynamic>,
    );
  }
}
