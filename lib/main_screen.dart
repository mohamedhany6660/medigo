import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medigo/core/constant/app_color.dart';
import 'package:medigo/core/network/api_client.dart';
import 'package:medigo/features/appointments/data/datasource/appointment_datasource.dart';
import 'package:medigo/features/appointments/data/repos/appointment_repo_impl.dart';
import 'package:medigo/features/appointments/presentation/manager/appointment_cubit/appointment_cubit.dart';
import 'package:medigo/features/appointments/presentation/views/schedule_screen.dart';
import 'package:medigo/features/home/data/datasource/home_datasource.dart';
import 'package:medigo/features/home/presentation/manager/home_cubit/home_cubit.dart';
import 'package:medigo/features/home/presentation/views/favorite_screen.dart';
import 'package:medigo/features/home/presentation/views/home_screen.dart';
import 'package:medigo/features/profile/presentation/views/profile_screen.dart';

import 'package:medigo/features/auth/data/repos/auth_repo_impl.dart';
import 'package:medigo/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:easy_localization/easy_localization.dart';

class MainScreen extends StatefulWidget {
  final int initialIndex;
  const MainScreen({super.key, this.initialIndex = 0});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  final List<Widget> _screens = [
    const HomeScreen(),
    const FavoriteScreen(),
    const ScheduleScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final apiClient = ApiClient();
    final homeDataSource = HomeDataSource(apiClient: apiClient);
    final authRepo = AuthRepoImpl(apiClient: apiClient);
    final appointmentRepo = AppointmentRepoImpl(AppointmentDataSource(apiClient: apiClient));

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => HomeCubit(homeDataSource)..getDoctors(),
        ),
        BlocProvider(
          create: (context) => AppointmentCubit(appointmentRepo, homeDataSource)..fetchAppointments(),
        ),
        BlocProvider(
          create: (context) => ProfileCubit(authRepo)..fetchProfile(),
        ),
      ],
      child: Scaffold(
        body: _screens[_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppColor.primary,
          unselectedItemColor: Colors.grey,
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.home_filled),
              label: 'home'.tr(),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.favorite_rounded),
              label: 'favorites'.tr(),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.calendar_month_rounded),
              label: 'appointments'.tr(),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.person_outline_rounded),
              label: 'profile'.tr(),
            ),
          ],
        ),
      ),
    );
  }
}
