import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:medigo/features/home/data/models/doctor_model.dart';
import 'package:medigo/features/home/presentation/widgets/doctor_card.dart';

class DoctorHorizontalList extends StatelessWidget {
  final List<DoctorModel> doctors;
  final int? limit;
  final bool isLarge;

  const DoctorHorizontalList({
    super.key,
    required this.doctors,
    this.limit,
    this.isLarge = false,
  });

  @override
  Widget build(BuildContext context) {
    final displayCount = limit != null && doctors.length > limit! ? limit! : doctors.length;
    
    return SizedBox(
      height: isLarge ? 180.h : 105.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: displayCount,
        separatorBuilder: (context, index) => SizedBox(width: 16.w),
        itemBuilder: (context, index) {
          if (isLarge) {
            return DoctorCard(
              doctor: doctors[index],
              isHorizontal: false,
            );
          }
          return SizedBox(
            width: MediaQuery.of(context).size.width * 0.8,
            child: DoctorCard(
              doctor: doctors[index],
            ),
          );
        },
      ),
    );
  }
}
