import 'package:dartz/dartz.dart';
import 'package:medigo/core/errors/failure.dart';

abstract class AuthRepo {
  Future<Either<Failure, bool>> signInWithGoogle();
  Future<Either<Failure, bool>> signInWithFacebook();
  Future<Either<Failure, void>> signIn({
    required String email,
    required String password,
  });
  Future<Either<Failure, void>> signUp({
    required String name,
    required String email,
    required String password,
  });
  Future<Either<Failure, Map<String, dynamic>>> getMe();
  Future<Either<Failure, Map<String, dynamic>>> getProfileStats();
}
