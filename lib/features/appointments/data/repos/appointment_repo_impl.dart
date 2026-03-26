import 'package:medigo/features/appointments/data/datasource/appointment_datasource.dart';
import 'package:medigo/features/appointments/data/models/appointment_model.dart';
import 'package:medigo/features/appointments/domain/repos/appointment_repo.dart';

class AppointmentRepoImpl implements AppointmentRepository {
  final AppointmentDataSource dataSource;

  AppointmentRepoImpl(this.dataSource);

  @override
  Future<List<AppointmentModel>> getUserAppointments() async {
    return await dataSource.getUserAppointments();
  }

  @override
  Future<AppointmentModel> createAppointment({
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
    return await dataSource.createAppointment(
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
  }

  @override
  Future<void> deleteAppointment(int id) async {
    return await dataSource.deleteAppointment(id);
  }
}
