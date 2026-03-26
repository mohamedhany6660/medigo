import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medigo/core/constant/app_color.dart';
import 'package:medigo/core/widgets/custom_text_field.dart';
import 'package:medigo/features/appointments/presentation/manager/appointment_cubit/appointment_cubit.dart';
import 'package:medigo/features/home/data/models/doctor_model.dart';
import 'package:medigo/features/appointments/presentation/views/booking_success_screen.dart';

class PatientDetailsScreen extends StatefulWidget {
  final DoctorModel doctor;
  final String date;
  final String time;

  const PatientDetailsScreen({
    super.key,
    required this.doctor,
    required this.date,
    required this.time,
  });

  @override
  State<PatientDetailsScreen> createState() => _PatientDetailsScreenState();
}

class _PatientDetailsScreenState extends State<PatientDetailsScreen> {
  String? _selectedGender;
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _ageController = TextEditingController();
  final _detailsController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _ageController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.black,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Patient's details",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(
              label: "Full Name",
              hintText: "Patient Name",
              controller: _nameController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter patient's name";
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: "Email",
              hintText: "user@mail.com",
              controller: _emailController,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: "Phone number",
              hintText: "+216",
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter phone number";
                }
                return null;
              },
            ),
            const SizedBox(height: 20),

            // Gender Dropdown
            const Text(
              "Gender",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade100),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedGender,
                  hint: const Text(
                    "Choose patient's gender",
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                  isExpanded: true,
                  items:
                      ["Male", "Female"].map((gender) {
                        return DropdownMenuItem(
                          value: gender,
                          child: Text(gender),
                        );
                      }).toList(),
                  onChanged: (value) => setState(() => _selectedGender = value),
                ),
              ),
            ),
            const SizedBox(height: 20),

            CustomTextField(
              label: "Age",
              hintText: "Patient age",
              controller: _ageController,
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter patient's age";
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: "Detail",
              hintText: "Patient details",
              maxLines: 4,
              controller: _detailsController,
            ),

            const SizedBox(height: 32),

            // Book Button
            SizedBox(
              width: double.infinity,
              child: BlocConsumer<AppointmentCubit, AppointmentState>(
                listener: (context, state) {
                  if (state is AppointmentActionSuccess) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BookingSuccessScreen(doctor: widget.doctor),
                      ),
                    );
                  } else if (state is AppointmentError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.message)),
                    );
                  }
                },
                builder: (context, state) {
                  final isLoading = state is AppointmentLoading;
                  return ElevatedButton(
                    onPressed: isLoading
                        ? null
                        : () {
                            if (_formKey.currentState!.validate()) {
                              context.read<AppointmentCubit>().createAppointment(
                                    doctorId: widget.doctor.id,
                                    date: widget.date,
                                    time: widget.time,
                                    patientName: _nameController.text,
                                    patientEmail: _emailController.text,
                                    patientPhone: _phoneController.text,
                                    patientGender: _selectedGender,
                                    patientAge: _ageController.text,
                                    patientDetails: _detailsController.text,
                                  );
                            }
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.primary,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(color: Colors.white),
                          )
                        : const Text(
                            "Book Appointment",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

}
