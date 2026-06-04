import '../entities/user.dart';

abstract class AuthRepository {
  Future<User> signUp(String email, String password, String displayName, UserRole role);
  Future<User> signIn(String email, String password);
  Future<void> signOut();
  Future<User?> getCurrentUser();
  Future<bool> isUserAuthenticated();
  Stream<User?> authStateChanges();
}
