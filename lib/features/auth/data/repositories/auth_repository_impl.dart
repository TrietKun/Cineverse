import 'package:cineverse/core/constants/app_constants.dart';
import 'package:cineverse/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:cineverse/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:cineverse/features/auth/data/models/auth_models.dart';
import 'package:cineverse/features/auth/domain/entities/user_entity.dart';
import 'package:cineverse/features/auth/domain/repositories/auth_repository.dart';

/// Concrete implementation of [AuthRepository].
///
/// Orchestrates the multi-step TMDb authentication flow by coordinating
/// the remote API client and local Hive-backed storage.
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;

  AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required AuthLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  @override
  Future<User> login(String username, String password) async {
    try {
      // Step 1: Create a new request token.
      final tokenResponse = await _remoteDataSource.createRequestToken();

      // Step 2: Validate the token with user credentials.
      final validatedToken = await _remoteDataSource.validateWithLogin(
        LoginRequest(
          username: username,
          password: password,
          requestToken: tokenResponse.requestToken,
        ),
      );

      // Step 3: Create a session from the validated token.
      final sessionResponse = await _remoteDataSource.createSession(
        SessionRequest(requestToken: validatedToken.requestToken),
      );

      // Step 4: Persist the session ID locally.
      await _localDataSource.saveSessionId(sessionResponse.sessionId);

      // Step 5: Fetch account details using the new session.
      final account = await _remoteDataSource.getAccountDetails(
        sessionResponse.sessionId,
      );

      // Step 6: Persist account details locally.
      await _localDataSource.saveAccount(account);

      // Map to domain entity and return.
      return _mapAccountToUser(account);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    try {
      final sessionId = _localDataSource.getSessionId();
      if (sessionId != null) {
        await _remoteDataSource.deleteSession(
          DeleteSessionRequest(sessionId: sessionId),
        );
      }
    } catch (_) {
      // Even if the remote call fails, clear local data so the user
      // is logged out on this device.
    } finally {
      await _localDataSource.clearAll();
    }
  }

  @override
  String? getSessionId() {
    return _localDataSource.getSessionId();
  }

  @override
  User? getAccount() {
    final account = _localDataSource.getAccount();
    if (account == null) return null;
    return _mapAccountToUser(account);
  }

  @override
  bool isLoggedIn() {
    return _localDataSource.isLoggedIn();
  }

  @override
  Future<void> createGuestSession() async {
    try {
      final response = await _remoteDataSource.createGuestSession();
      await _localDataSource.saveGuestSessionId(response.guestSessionId);
    } catch (e) {
      rethrow;
    }
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  /// Map an [AccountResponse] to a domain [User] entity.
  User _mapAccountToUser(AccountResponse account) {
    String? avatarUrl;

    // Prefer the TMDb avatar if available, fall back to Gravatar.
    if (account.avatar.tmdb.avatarPath != null) {
      avatarUrl =
          'https://image.tmdb.org/t/p/w200${account.avatar.tmdb.avatarPath}';
    } else if (account.avatar.gravatar.hash.isNotEmpty) {
      avatarUrl =
          'https://www.gravatar.com/avatar/${account.avatar.gravatar.hash}';
    }

    return User(
      id: account.id,
      name: account.name.isNotEmpty ? account.name : account.username,
      username: account.username,
      avatarUrl: avatarUrl,
    );
  }
}
