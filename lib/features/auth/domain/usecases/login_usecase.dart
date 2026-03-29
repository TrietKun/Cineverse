import 'package:cineverse/features/auth/domain/entities/user_entity.dart';
import 'package:cineverse/features/auth/domain/repositories/auth_repository.dart';

/// Encapsulates the login business rule.
///
/// Delegates to [AuthRepository] which coordinates the full TMDb
/// multi-step authentication flow.
class LoginUseCase {
  final AuthRepository _repository;

  const LoginUseCase(this._repository);

  /// Execute the login flow and return the authenticated [User].
  ///
  /// Throws if credentials are invalid or any network step fails.
  Future<User> execute(String username, String password) {
    return _repository.login(username, password);
  }
}
