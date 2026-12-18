import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../domain/entity/auth_entity/auth_failure_type.dart';
import '../../../domain/base_repository/auth_base_repository/auth_base_repository.dart';

class AuthRepository implements AuthBaseRepository {
  AuthRepository({FirebaseAuth? firebaseAuth})
      : _auth = firebaseAuth ?? FirebaseAuth.instance;

  final FirebaseAuth _auth;

  @override
  bool get isLoggedIn => _auth.currentUser != null;

  @override
  String? get currentUserId => _auth.currentUser?.uid;

  @override
  Stream<String?> get userIdChanges =>
      _auth.authStateChanges().map((user) => user?.uid).distinct();

  @override
  Future<Either<AuthFailureType, Unit>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return const Right(unit);
    } on FirebaseAuthException catch (exception) {
      return Left(_mapError(exception.code));
    }
  }

  @override
  Future<Either<AuthFailureType, Unit>> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await credential.user?.updateDisplayName(name);
      return const Right(unit);
    } on FirebaseAuthException catch (exception) {
      return Left(_mapError(exception.code));
    }
  }

  @override
  Future<void> signOut() => _auth.signOut();

  AuthFailureType _mapError(String code) {
    switch (code) {
      case 'invalid-credential':
      case 'invalid-login-credentials':
      case 'wrong-password':
      case 'user-not-found':
        return AuthFailureType.wrongCredentials;
      case 'email-already-in-use':
        return AuthFailureType.accountExists;
      case 'weak-password':
        return AuthFailureType.weakPassword;
      case 'invalid-email':
        return AuthFailureType.invalidEmail;
      case 'network-request-failed':
        return AuthFailureType.network;
      case 'too-many-requests':
        return AuthFailureType.tooManyRequests;
      default:
        return AuthFailureType.unknown;
    }
  }
}
