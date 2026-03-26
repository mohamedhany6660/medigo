import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medigo/core/constant/app_color.dart';
import 'package:medigo/features/appointments/presentation/manager/appointment_cubit/appointment_cubit.dart';
import 'package:medigo/features/home/data/models/doctor_model.dart';
import 'package:medigo/features/appointments/presentation/views/patient_details_screen.dart';

class BookingScreen extends StatefulWidget {
  final DoctorModel doctor;

  const BookingScreen({super.key, required this.doctor});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  String _selectedConsultationType = "Hospital";
  String _selectedSlot = "Morning";
  String _selectedTime = "10:00";
  String _selectedFeeType = "Video Call";
  
  // New state for date selection
  DateTime _selectedDate = DateTime(2025, 11, 14);

  final List<Map<String, dynamic>> _consultationTypes = [
    {"name": "Online", "icon": Icons.language_rounded},
    {"name": "Home visit", "icon": Icons.home_rounded},
    {"name": "Hospital", "icon": Icons.local_hospital_rounded},
  ];

  final List<String> _slots = ["Morning", "Afternoon", "Night"];
  final List<String> _times = ["08:00", "09:00", "10:00", "11:00"];
  final List<Map<String, dynamic>> _fees = [
    {"name": "Voice Call", "price": 10, "icon": Icons.call_rounded},
    {"name": "Messaging", "price": 20, "icon": Icons.chat_bubble_rounded},
    {"name": "Video Call", "price": 30, "icon": Icons.videocam_rounded},
  ];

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
          "New Appointment",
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Date Picker (Interactive)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _selectedDate.year == 2025 ? "November, 2025" : "Selected Date",
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                GestureDetector(
                  onTap: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: _selectedDate,
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 365)),
                    );
                    if (date != null) {
                      setState(() {
                        _selectedDate = date;
                      });
                    }
                  },
                  child: const Icon(Icons.keyboard_arrow_down_rounded),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildDateItem(13, "THU", date: DateTime(2025, 11, 13)),
                _buildDateItem(14, "FRI", date: DateTime(2025, 11, 14)),
                _buildDateItem(15, "SAT", date: DateTime(2025, 11, 15)),
                _buildDateItem(16, "SUN", date: DateTime(2025, 11, 16)),
              ],
            ),
            const SizedBox(height: 24),

            // Consultation Type
            const Text(
              "Consultation Type",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children:
                  _consultationTypes.map((type) {
                    final isSelected =
                        _selectedConsultationType == type["name"];
                    return _buildSelectionChip(
                      type["name"],
                      type["icon"],
                      isSelected,
                      () => setState(
                        () => _selectedConsultationType = type["name"],
                      ),
                    );
                  }).toList(),
            ),
            const SizedBox(height: 24),

            // Available Slots
            const Text(
              "Available Slots",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children:
                  _slots.map((slot) {
                    final isSelected = _selectedSlot == slot;
                    return _buildSlotChip(
                      slot,
                      isSelected,
                      () => setState(() => _selectedSlot = slot),
                    );
                  }).toList(),
            ),
            const SizedBox(height: 24),

            // Available Time
            const Text(
              "Available Time",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children:
                  _times.map((time) {
                    final isSelected = _selectedTime == time;
                    return _buildTimeChip(
                      time,
                      isSelected,
                      () => setState(() => _selectedTime = time),
                    );
                  }).toList(),
            ),
            const SizedBox(height: 24),

            // Consultation Fees
            const Text(
              "Consultation Fees",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children:
                  _fees.map((fee) {
                    final isSelected = _selectedFeeType == fee["name"];
                    return _buildFeeCard(
                      fee,
                      isSelected,
                      () => setState(() => _selectedFeeType = fee["name"]),
                    );
                  }).toList(),
            ),
            const SizedBox(height: 32),

            // Book Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final formattedDate = "${_selectedDate.year}-${_selectedDate.month.toString().padLeft(2, '0')}-${_selectedDate.day.toString().padLeft(2, '0')}";
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (innerContext) => BlocProvider.value(
                            value: context.read<AppointmentCubit>(),
                            child: PatientDetailsScreen(
                              doctor: widget.doctor,
                              date: formattedDate,
                              time: _selectedTime,
                            ),
                          ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Book Appointment",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateItem(int day, String weekday, {required DateTime date}) {
    final isSelected = _selectedDate.year == date.year && 
                       _selectedDate.month == date.month && 
                       _selectedDate.day == date.day;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedDate = date;
        });
      },
      child: Container(
        width: 65,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.primary : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: isSelected ? null : Border.all(color: Colors.grey.shade100),
          boxShadow:
              isSelected
                  ? [
                    BoxShadow(
                      color: AppColor.primary.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ]
                  : null,
        ),
        child: Column(
          children: [
            Text(
              "$day",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              weekday,
              style: TextStyle(
                fontSize: 12,
                color: isSelected ? Colors.white : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildSelectionChip(
    String name,
    IconData icon,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.primary.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColor.primary : Colors.grey.shade100,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? AppColor.primary : Colors.grey,
            ),
            const SizedBox(width: 8),
            Text(
              name,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: isSelected ? AppColor.primary : Colors.grey.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSlotChip(String name, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.yellow.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColor.yellow : Colors.grey.shade100,
          ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.wb_sunny_rounded : Icons.wb_sunny_outlined,
              size: 16,
              color: AppColor.yellow,
            ),
            const SizedBox(width: 8),
            Text(
              name,
              style: TextStyle(
                fontSize: 14,
                color: isSelected ? AppColor.yellow : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeChip(String time, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 75,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.primary : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: isSelected ? null : Border.all(color: Colors.grey.shade100),
        ),
        child: Center(
          child: Text(
            time,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: isSelected ? Colors.white : Colors.grey,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeeCard(
    Map<String, dynamic> fee,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColor.primary : Colors.grey.shade100,
          ),
          boxShadow:
              isSelected
                  ? [
                    BoxShadow(
                      color: AppColor.primary.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ]
                  : null,
        ),
        child: Column(
          children: [
            Icon(fee["icon"], color: Colors.grey, size: 24),
            const SizedBox(height: 8),
            Text(
              fee["name"],
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 4),
            Text(
              "\$${fee["price"]}",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
