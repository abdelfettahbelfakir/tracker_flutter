import 'dart:async';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';

class FakeAuthRepository implements AuthRepository {
  final StreamController<User?> _authStateController = StreamController<User?>.broadcast();
  final List<_FakeAccount> _accounts = [];
  User? _currentUser;

  FakeAuthRepository() {
    _accounts.addAll(AppConstants.demoAccounts.map((account) {
      return _FakeAccount(
        email: account['email']!,
        password: account['password']!,
        displayName: account['email']!.split('@').first,
        role: UserRoleExtension.fromString(account['role']!),
      );
    }));

    _authStateController.add(null);
  }

  @override
  Future<User> signIn(String email, String password) async {
    Logger.info('Fake sign in user: $email');
    await Future.delayed(const Duration(milliseconds: 250));

    final account = _accounts.firstWhere(
      (account) => account.email.toLowerCase() == email.toLowerCase() && account.password == password,
      orElse: () => throw Exception('Identifiants invalides'),
    );

    _currentUser = User(
      id: email.toLowerCase(),
      email: account.email,
      displayName: account.displayName,
      role: account.role,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    _authStateController.add(_currentUser);
    Logger.success('Fake user signed in: $email');
    return _currentUser!;
  }

  @override
  Future<User> signUp(String email, String password, String displayName, UserRole role) async {
    Logger.info('Fake sign up user: $email');
    await Future.delayed(const Duration(milliseconds: 250));

    final exists = _accounts.any((account) => account.email.toLowerCase() == email.toLowerCase());
    if (exists) {
      throw Exception('Un compte avec cet email existe déjà');
    }

    final user = User(
      id: email.toLowerCase(),
      email: email,
      displayName: displayName,
      role: role,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    _accounts.add(_FakeAccount(
      email: email,
      password: password,
      displayName: displayName,
      role: role,
    ));

    _currentUser = user;
    _authStateController.add(_currentUser);
    Logger.success('Fake user signed up: $email');
    return user;
  }

  @override
  Future<void> signOut() async {
    Logger.info('Fake sign out');
    _currentUser = null;
    _authStateController.add(null);
    return;
  }

  @override
  Future<User?> getCurrentUser() async {
    return _currentUser;
  }

  @override
  Future<bool> isUserAuthenticated() async {
    return _currentUser != null;
  }

  @override
  Stream<User?> authStateChanges() {
    return _authStateController.stream;
  }
}

class _FakeAccount {
  final String email;
  final String password;
  final String displayName;
  final UserRole role;

  _FakeAccount({
    required this.email,
    required this.password,
    required this.displayName,
    required this.role,
  });
}
