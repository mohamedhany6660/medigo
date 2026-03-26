import 'package:medigo/features/appointments/data/models/appointment_model.dart';

abstract class AppointmentRepository {
  Future<List<AppointmentModel>> getUserAppointments();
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
  });
  Future<void> deleteAppointment(int id);
}
