abstract class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final Map<String, dynamic> user;
  final Map<String, dynamic> stats;
  ProfileLoaded({required this.user, required this.stats});
}

class ProfileError extends ProfileState {
  final String message;
  ProfileError(this.message);
}
