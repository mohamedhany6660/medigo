import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medigo/features/auth/data/repos/auth_repo.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final AuthRepo authRepo;

  ProfileCubit(this.authRepo) : super(ProfileInitial());

  Future<void> fetchProfile() async {
    emit(ProfileLoading());
    
    final userResult = await authRepo.getMe();
    final statsResult = await authRepo.getProfileStats();

    userResult.fold(
      (failure) => emit(ProfileError(failure.errMessage)),
      (userData) {
        statsResult.fold(
          (failure) => emit(ProfileError(failure.errMessage)),
          (statsData) {
            emit(ProfileLoaded(
              user: userData['user'],
              stats: statsData,
            ));
          },
        );
      },
    );
  }
}
