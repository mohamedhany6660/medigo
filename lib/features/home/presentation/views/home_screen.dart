import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medigo/features/home/presentation/manager/home_cubit/home_cubit.dart';
import 'package:medigo/features/home/presentation/manager/home_cubit/home_state.dart';
import 'package:medigo/features/home/presentation/widgets/custom_search_bar.dart';
import 'package:medigo/features/home/presentation/widgets/home_banner.dart';
import 'package:medigo/features/home/presentation/widgets/home_header.dart';
import 'package:medigo/features/home/presentation/widgets/section_title.dart';
import 'package:medigo/features/home/presentation/widgets/specialties_list.dart';
import 'package:medigo/features/home/presentation/widgets/doctor_horizontal_list.dart';
import 'package:medigo/features/home/presentation/views/doctor_list_screen.dart';
import 'package:medigo/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:medigo/features/profile/presentation/manager/profile_cubit/profile_state.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 16.h),
                BlocBuilder<ProfileCubit, ProfileState>(
                  builder: (context, state) {
                    String name = "User";
                    if (state is ProfileLoaded) {
                      name = state.user['name'] ?? "User";
                    }
                    return HomeHeader(userName: name);
                  },
                ),
                SizedBox(height: 24.h),
                CustomSearchBar(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DoctorListScreen(),
                      ),
                    );
                  },
                ),
                SizedBox(height: 20.h),
                const HomeBanner(),
                SizedBox(height: 7.h),

                SectionTitle(
                  title: "specialties".tr(),
                  onSeeAll: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DoctorListScreen(),
                      ),
                    );
                  },
                ),
                SizedBox(height: 7.h),
                const SpecialtiesList(),

                SizedBox(height: 2.h),
                SectionTitle(
                  title: "top_doctors".tr(),
                  onSeeAll: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DoctorListScreen(),
                      ),
                    );
                  },
                ),
                SizedBox(height: 6.h),
                BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    if (state is HomeLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is HomeError) {
                      return const Center(child: Text("Error loading doctors."));
                    } else if (state is HomeLoaded) {
                      if (state.doctors.isEmpty) return const Text("No doctors available.");
                      return DoctorHorizontalList(doctors: state.doctors, limit: 5);
                    }
                    return const SizedBox.shrink();
                  },
                ),

                SectionTitle(
                  title: "doctors".tr(),
                  onSeeAll: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DoctorListScreen(),
                      ),
                    );
                  },
                ),
                SizedBox(height: 6.h),
                BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    if (state is HomeLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is HomeError) {
                      return Center(child: Text(state.message));
                    } else if (state is HomeLoaded) {
                      if (state.doctors.isEmpty) return const Text("No doctors available.");
                      return DoctorHorizontalList(doctors: state.doctors, isLarge: true);
                    }
                    return const SizedBox.shrink();
                  },
                ),
                SizedBox(height: 32.h),
              ],
            ),
          ),
        ),
    );
  }
}
