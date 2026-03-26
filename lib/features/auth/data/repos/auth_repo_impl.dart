import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:medigo/core/errors/failure.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/network/api_client.dart';
import 'auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  final ApiClient apiClient;

  AuthRepoImpl({required this.apiClient});

  @override
  Future<Either<Failure, bool>> signInWithGoogle() async {
    return Left(ServerFailure('Google sign-in is not supported on the local backend yet.'));
  }

  @override
  Future<Either<Failure, bool>> signInWithFacebook() async {
    return Left(ServerFailure('Facebook sign-in is not supported on the local backend yet.'));
  }

  @override
  Future<Either<Failure, void>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await apiClient.dio.post(
        '/auth/login',
        data: {
          'email': email,
          'password': password,
        },
      );

      final token = response.data['token'] as String;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('jwt_token', token);

      return const Right(null);
    } on DioException catch (e) {
      if (e.response != null && e.response?.data != null) {
         final errorMap = e.response!.data as Map<String, dynamic>;
         return Left(ServerFailure(errorMap['error'] ?? 'Authentication failed'));
      }
      return Left(ServerFailure(e.message ?? 'Unknown error occurred.'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await apiClient.dio.post(
        '/auth/register',
        data: {
          'name': name,
          'email': email,
          'password': password,
        },
      );

      final token = response.data['token'] as String;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('jwt_token', token);

      return const Right(null);
    } on DioException catch (e) {
      if (e.response != null && e.response?.data != null) {
         final errorMap = e.response!.data as Map<String, dynamic>;
         return Left(ServerFailure(errorMap['error'] ?? 'Registration failed'));
      }
      return Left(ServerFailure(e.message ?? 'Unknown error occurred.'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getMe() async {
    try {
      final response = await apiClient.dio.get('/auth/me');
      return Right(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to fetch user info.'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getProfileStats() async {
    try {
      final response = await apiClient.dio.get('/profile/stats');
      return Right(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to fetch profile stats.'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
