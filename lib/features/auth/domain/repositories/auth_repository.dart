import 'package:cineverse/features/auth/domain/entities/user_entity.dart';

/// Contract for authentication operations.
///
/// Implementations coordinate between remote and local data sources
/// to carry out the full TMDb authentication flow.
abstract class AuthRepository {
  /// Execute the full TMDb login flow:
  /// 1. Create request token
  /// 2. Validate with credentials
  /// 3. Create session
  /// 4. Fetch account details
  /// 5. Persist session + account locally
  Future<User> login(String username, String password);

  /// Delete the remote session and clear local auth data.
  Future<void> logout();

  /// Return the stored session ID, or `null` if not authenticated.
  String? getSessionId();

  /// Return the locally cached account as a [User], or `null`.
  User? getAccount();

  /// Whether the user currently has an active session.
  bool isLoggedIn();

  /// Create a TMDb guest session and persist it locally.
  Future<void> createGuestSession();
}
