class AppointmentModel {
  final int id;
  final int userId;
  final int doctorId;
  final String? patientName;
  final String? patientEmail;
  final String? patientPhone;
  final String? patientGender;
  final String? patientAge;
  final String? patientDetails;
  final String date;
  final String time;
  final String status;

  AppointmentModel({
    required this.id,
    required this.userId,
    required this.doctorId,
    this.patientName,
    this.patientEmail,
    this.patientPhone,
    this.patientGender,
    this.patientAge,
    this.patientDetails,
    required this.date,
    required this.time,
    this.status = 'upcoming',
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      id: json['id'],
      userId: json['user_id'],
      doctorId: json['doctor_id'],
      patientName: json['patient_name'],
      patientEmail: json['patient_email'],
      patientPhone: json['patient_phone'],
      patientGender: json['patient_gender'],
      patientAge: json['patient_age'],
      patientDetails: json['patient_details'],
      date: json['date'],
      time: json['time'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'doctor_id': doctorId,
      'patient_name': patientName,
      'patient_email': patientEmail,
      'patient_phone': patientPhone,
      'patient_gender': patientGender,
      'patient_age': patientAge,
      'patient_details': patientDetails,
      'date': date,
      'time': time,
      'status': status,
    };
  }
}
