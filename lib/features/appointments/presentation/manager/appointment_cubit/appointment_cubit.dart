import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medigo/features/appointments/data/models/appointment_model.dart';
import 'package:medigo/features/appointments/domain/repos/appointment_repo.dart';
import 'package:medigo/features/home/data/datasource/home_datasource.dart';
import 'package:medigo/features/home/data/models/doctor_model.dart';

abstract class AppointmentState {}

class AppointmentInitial extends AppointmentState {}

class AppointmentLoading extends AppointmentState {}

class AppointmentLoaded extends AppointmentState {
  final List<AppointmentModel> upcomingAppointments;
  final List<AppointmentModel> completedAppointments;
  final List<AppointmentModel> cancelledAppointments;
  final List<DoctorModel> doctorsCache;

  AppointmentLoaded({
    required this.upcomingAppointments,
    required this.completedAppointments,
    required this.cancelledAppointments,
    required this.doctorsCache,
  });
}

class AppointmentActionSuccess extends AppointmentState {
  final String message;
  AppointmentActionSuccess(this.message);
}

class AppointmentError extends AppointmentState {
  final String message;
  AppointmentError({required this.message});
}

class AppointmentCubit extends Cubit<AppointmentState> {
  final AppointmentRepository repository;
  final HomeDataSource _homeDataSource;

  AppointmentCubit(this.repository, this._homeDataSource) : super(AppointmentInitial());

  Future<void> fetchAppointments() async {
    emit(AppointmentLoading());
    try {
      final appointments = await repository.getUserAppointments();
      
      // Categorize appointments
      final upcoming = appointments.where((a) => a.status == 'upcoming').toList();
      final completed = appointments.where((a) => a.status == 'completed').toList();
      final cancelled = appointments.where((a) => a.status == 'cancelled').toList();

      // Fetch doctors so UI has access to doctor profiles from IDs
      // Typically we'd have a specialized API or join, but we reuse existing HomeDataSource for simplicity
      final doctors = await _homeDataSource.getDoctors();

      emit(AppointmentLoaded(
        upcomingAppointments: upcoming,
        completedAppointments: completed,
        cancelledAppointments: cancelled,
        doctorsCache: doctors,
      ));
    } catch (e) {
      emit(AppointmentError(message: e.toString()));
    }
  }

  Future<void> createAppointment({
    required int doctorId,
    required String date,
    required String time,
    String? patientName,
    String? patientEmail,
    String? patientPhone,
    String? patientGender,
    String? patientAge,
    String? patientDetails,
  }) async {
    try {
      await repository.createAppointment(
        doctorId: doctorId,
        date: date,
        time: time,
        patientName: patientName,
        patientEmail: patientEmail,
        patientPhone: patientPhone,
        patientGender: patientGender,
        patientAge: patientAge,
        patientDetails: patientDetails,
      );
      print('SUCCESS: Appointment created successfully');
      emit(AppointmentActionSuccess('Appointment created successfully'));
      fetchAppointments();
    } catch (e) {
      print('ERROR: Failed to create appointment: $e');
      emit(AppointmentError(message: e.toString()));
    }
  }

  Future<void> cancelAppointment(int id) async {
    try {
      await repository.deleteAppointment(id);
      print('SUCCESS: Appointment cancelled successfully');
      emit(AppointmentActionSuccess('Appointment cancelled successfully'));
      fetchAppointments();
    } catch (e) {
      print('ERROR: Failed to cancel appointment: $e');
      emit(AppointmentError(message: e.toString()));
    }
  }
}
