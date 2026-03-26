import 'package:medigo/core/network/api_client.dart';
import 'package:medigo/features/appointments/data/models/appointment_model.dart';

class AppointmentDataSource {
  final ApiClient apiClient;

  AppointmentDataSource({required this.apiClient});


  Future<List<AppointmentModel>> getUserAppointments() async {
    final response = await apiClient.dio.get('/appointments');
    if (response.statusCode == 200) {
      final List<dynamic> data = response.data;
      return data.map((json) => AppointmentModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load appointments');
    }
  }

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
    final response = await apiClient.dio.post('/appointments', data: {
      'doctor_id': doctorId,
      'date': date,
      'time': time,
      'patient_name': patientName,
      'patient_email': patientEmail,
      'patient_phone': patientPhone,
      'patient_gender': patientGender,
      'patient_age': patientAge,
      'patient_details': patientDetails,
    });

    if (response.statusCode == 200 || response.statusCode == 201) {
      return AppointmentModel.fromJson(response.data['appointment'] ?? response.data);
    } else {
      throw Exception('Failed to create appointment');
    }
  }

  Future<void> deleteAppointment(int id) async {
    final response = await apiClient.dio.delete('/appointments/$id');
    if (response.statusCode != 200) {
      throw Exception('Failed to cancel appointment');
    }
  }
}
