import 'package:cineverse/features/auth/domain/repositories/auth_repository.dart';

/// Encapsulates the logout business rule.
///
/// Delegates to [AuthRepository] which deletes the remote session
/// and clears locally persisted auth data.
class LogoutUseCase {
  final AuthRepository _repository;

  const LogoutUseCase(this._repository);

  /// Execute the logout flow.
  ///
  /// Always clears local data even if the remote deletion fails.
  Future<void> execute() {
    return _repository.logout();
  }
}
