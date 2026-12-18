import 'dart:async';

import 'package:dartz/dartz.dart';

import '../../entity/auth_entity/auth_failure_type.dart';

abstract class AuthBaseRepository {
  bool get isLoggedIn;


  String? get currentUserId;


  Stream<String?> get userIdChanges;

  Future<Either<AuthFailureType, Unit>> signIn({
    required String email,
    required String password,
  });

  Future<Either<AuthFailureType, Unit>> signUp({
    required String name,
    required String email,
    required String password,
  });

  Future<void> signOut();
}
