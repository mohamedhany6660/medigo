import 'package:medigo/features/home/data/models/doctor_model.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<DoctorModel> doctors;

  HomeLoaded({required this.doctors});
}

class HomeError extends HomeState {
  final String message;

  HomeError({required this.message});
}
