import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medigo/features/auth/data/repos/auth_repo.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo authRepo;

  AuthCubit(this.authRepo) : super(AuthInitial());



  Future<void> signInWithGoogle() async {
    emit(AuthLoading());
    var result = await authRepo.signInWithGoogle();
    result.fold(
      (failure) => emit(AuthFailure(failure.errMessage)), 
      (success) {},
    );
  }

  Future<void> signInWithFacebook() async {
    emit(AuthLoading());
    var result = await authRepo.signInWithFacebook();
    result.fold(
      (failure) => emit(AuthFailure(failure.errMessage)), 
      (success) {},
    );
  }

  Future<void> signIn({required String email, required String password}) async {
    emit(AuthLoading());
    var result = await authRepo.signIn(email: email, password: password);
    result.fold(
      (failure) => emit(AuthFailure(failure.errMessage)),
      (success) => emit(AuthSuccess()),
    );
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    var result = await authRepo.signUp(
      name: name,
      email: email,
      password: password,
    );
    result.fold(
      (failure) => emit(AuthFailure(failure.errMessage)),
      (success) => emit(AuthSuccess()),
    );
  }

  Future<void> logOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('jwt_token');
    emit(AuthInitial());
  }
}
