import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:medigo/features/home/data/datasource/home_datasource.dart';
import 'package:medigo/features/home/presentation/widgets/specialty_card.dart';
import 'package:medigo/features/home/presentation/views/doctor_list_screen.dart';

class SpecialtiesList extends StatelessWidget {
  const SpecialtiesList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: HomeDataSource.specialties.length,
        separatorBuilder: (context, index) => SizedBox(width: 18.w),
        itemBuilder: (context, index) {
          final specialty = HomeDataSource.specialties[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DoctorListScreen(
                    specialty: specialty.title,
                  ),
                ),
              );
            },
            child: SpecialtyCard(specialty: specialty),
          );
        },
      ),
    );
  }
}
