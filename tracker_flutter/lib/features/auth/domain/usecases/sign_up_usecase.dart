import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class SignUpUseCase {
  final AuthRepository _repository;

  SignUpUseCase(this._repository);

  Future<User> execute(String email, String password, String displayName, UserRole role) {
    return _repository.signUp(email, password, displayName, role);
  }
}
