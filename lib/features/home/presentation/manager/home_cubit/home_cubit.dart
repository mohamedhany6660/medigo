import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medigo/features/home/data/datasource/home_datasource.dart';
import 'package:medigo/features/home/data/models/doctor_model.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeDataSource dataSource;

  HomeCubit(this.dataSource) : super(HomeInitial());

  Future<void> getDoctors({
    String? name,
    String? specialty,
    double? minPrice,
    double? maxPrice,
    double? minRating,
    int? availability,
    int? consultationType,
    int? experience,
    int? gender,
  }) async {
    emit(HomeLoading());
    try {
      final doctors = await dataSource.getDoctors(
        name: name,
        specialty: specialty,
        minPrice: minPrice,
        maxPrice: maxPrice,
        minRating: minRating,
        availability: availability,
        consultationType: consultationType,
        experience: experience,
        gender: gender,
      );
      emit(HomeLoaded(doctors: doctors));
    } catch (e) {
      emit(HomeError(message: e.toString()));
    }
  }
  Future<void> toggleFavorite(DoctorModel doctor) async {
    if (state is HomeLoaded) {
      final doctors = (state as HomeLoaded).doctors;
      final index = doctors.indexWhere((d) => d.id == doctor.id);
      if (index != -1) {
        // Optimistic update
        final oldState = doctors[index].isFavorite;
        doctors[index].isFavorite = !oldState;
        emit(HomeLoaded(doctors: List.from(doctors)));

        // Sync with backend
        final success = await dataSource.toggleFavorite(doctor.id);
        if (!success) {
          // Revert if failed
          doctors[index].isFavorite = oldState;
          emit(HomeLoaded(doctors: List.from(doctors)));
        }
      }
    }
  }
}
