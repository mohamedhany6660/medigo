import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medigo/core/constant/app_color.dart';
import 'package:medigo/features/appointments/data/models/appointment_model.dart';
import 'package:medigo/features/appointments/presentation/manager/appointment_cubit/appointment_cubit.dart';
import 'package:medigo/features/home/data/models/doctor_model.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          surfaceTintColor: Colors.transparent,
          title: const Text(
            "Schedule",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          bottom: const TabBar(
            labelColor: AppColor.primary,
            unselectedLabelColor: Colors.grey,
            indicatorColor: AppColor.primary,
            indicatorSize: TabBarIndicatorSize.label,
            tabs: [
              Tab(text: "Upcoming"),
              Tab(text: "Completed"),
              Tab(text: "Cancelled"),
            ],
          ),
        ),
        body: BlocBuilder<AppointmentCubit, AppointmentState>(
          builder: (context, state) {
            if (state is AppointmentLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is AppointmentError) {
              return Center(child: Text(state.message));
            } else if (state is AppointmentLoaded) {
              return TabBarView(
                children: [
                  _buildAppointmentList(
                    context,
                    state.upcomingAppointments,
                    state.doctorsCache,
                    true,
                  ),
                  _buildAppointmentList(
                    context,
                    state.completedAppointments,
                    state.doctorsCache,
                    false,
                  ),
                  _buildAppointmentList(
                    context,
                    state.cancelledAppointments,
                    state.doctorsCache,
                    false,
                    isCancelled: true,
                  ),
                ],
              );
            }
            return const Center(child: Text("No appointments yet"));
          },
        ),
      ),
    );
  }

  Widget _buildAppointmentList(
    BuildContext context,
    List<AppointmentModel> appointments,
    List<DoctorModel> doctors,
    bool isUpcoming, {
    bool isCancelled = false,
  }) {
    if (appointments.isEmpty) {
      return const Center(
        child: Text(
          "No appointments found",
          style: TextStyle(color: Colors.grey),
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(24),
      itemCount: appointments.length,
      separatorBuilder: (context, index) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final appointment = appointments[index];
        final doctor = doctors.firstWhere(
          (d) => d.id == appointment.doctorId,
          orElse: () => DoctorModel(
            id: appointment.doctorId,
            name: "Unknown Doctor",
            specialty: "Medical",
            image: "assets/images/doctor1.png",
            rating: 0,
            reviews: 0,
            price: 0,
          ),
        );
        return _buildAppointmentCard(context, appointment, doctor, isUpcoming, isCancelled);
      },
    );
  }

  Widget _buildAppointmentCard(
    BuildContext context,
    AppointmentModel appointment,
    DoctorModel doctor,
    bool isUpcoming,
    bool isCancelled,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  doctor.image,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, size: 60),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctor.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      doctor.specialty,
                      style: const TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.videocam_rounded,
                color: AppColor.primary,
                size: 24,
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(height: 1),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(
                Icons.calendar_month_rounded,
                color: Colors.grey,
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                appointment.date,
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
              const Spacer(),
              const Icon(
                Icons.access_time_rounded,
                color: Colors.grey,
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                appointment.time,
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ],
          ),
          if (!isCancelled) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: isUpcoming
                        ? () {
                            context.read<AppointmentCubit>().cancelAppointment(appointment.id);
                          }
                        : null,
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: Text(isUpcoming ? "Cancel" : "Re-book"),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isUpcoming ? AppColor.primary : AppColor.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: Text(
                      isUpcoming ? "Reschedule" : "Leave Review",
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

