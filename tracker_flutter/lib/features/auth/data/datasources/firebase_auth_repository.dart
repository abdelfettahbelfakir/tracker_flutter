import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../../../core/utils/logger.dart';

class FirebaseAuthRepository implements AuthRepository {
  final firebase_auth.FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  FirebaseAuthRepository({
    required firebase_auth.FirebaseAuth firebaseAuth,
    required FirebaseFirestore firestore,
  })  : _firebaseAuth = firebaseAuth,
        _firestore = firestore;

  @override
  Future<User> signUp(String email, String password, String displayName, UserRole role) async {
    try {
      Logger.info('Signing up user: $email with role: ${role.name}');

      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = User(
        id: userCredential.user!.uid,
        email: email,
        displayName: displayName,
        role: role,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await _firestore.collection('users').doc(user.id).set(user.toMap());

      Logger.success('User signed up: $email');
      return user;
    } on firebase_auth.FirebaseAuthException catch (e) {
      Logger.error('Sign up error: ${e.message}');
      throw Exception(e.message);
    }
  }

  UserRole _defaultRoleForEmail(String email) {
    final normalizedEmail = email.toLowerCase();
    if (normalizedEmail == 'admin@tracker.com') {
      return UserRole.admin;
    }
    if (normalizedEmail == 'manager@tracker.com') {
      return UserRole.manager;
    }
    return UserRole.user;
  }

  String _defaultDisplayName(String email) {
    return email.split('@').first;
  }

  @override
  Future<User> signIn(String email, String password) async {
    try {
      Logger.info('Signing in user: $email');

      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final userDoc = await _firestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .get();

      if (!userDoc.exists || userDoc.data() == null) {
        Logger.warning('Firestore user document not found for $email; creating default profile.');
        final user = User(
          id: userCredential.user!.uid,
          email: email,
          displayName: _defaultDisplayName(email),
          role: _defaultRoleForEmail(email),
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        await _firestore.collection('users').doc(user.id).set(user.toMap());
        Logger.success('Default Firestore profile created for $email');
        return user;
      }

      final userMap = userDoc.data() as Map<String, dynamic>;
      Logger.success('User signed in: $email');
      return User.fromMap(userMap);
    } on firebase_auth.FirebaseAuthException catch (e) {
      Logger.error('Sign in error: ${e.code} - ${e.message}');
      throw Exception(e.message ?? 'Erreur de connexion. Vérifiez vos identifiants.');
    } catch (e, stackTrace) {
      Logger.error('Sign in error: $e', stackTrace);
      throw Exception('Erreur de connexion. Veuillez réessayer plus tard.');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      Logger.info('Signing out user');
      await _firebaseAuth.signOut();
      Logger.success('User signed out');
    } catch (e) {
      Logger.error('Sign out error: $e');
      throw Exception('Failed to sign out');
    }
  }

  @override
  Future<User?> getCurrentUser() async {
    try {
      final firebaseUser = _firebaseAuth.currentUser;
      if (firebaseUser == null) return null;

      final userDoc = await _firestore
          .collection('users')
          .doc(firebaseUser.uid)
          .get();

      if (!userDoc.exists) return null;

      return User.fromMap(userDoc.data()!);
    } catch (e) {
      Logger.error('Get current user error: $e');
      return null;
    }
  }

  @override
  Future<bool> isUserAuthenticated() async {
    return _firebaseAuth.currentUser != null;
  }

  @override
  Stream<User?> authStateChanges() {
    return _firebaseAuth.authStateChanges().asyncMap((firebaseUser) async {
      if (firebaseUser == null) return null;

      try {
        final userDoc = await _firestore
            .collection('users')
            .doc(firebaseUser.uid)
            .get();

        if (!userDoc.exists) return null;

        return User.fromMap(userDoc.data()!);
      } catch (e) {
        Logger.error('Auth state changes error: $e');
        return null;
      }
    });
  }
}
