import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medigo/core/constant/app_color.dart';
import 'package:medigo/features/auth/presentation/views/login_screen.dart';
import 'package:medigo/features/appointments/presentation/views/schedule_screen.dart';
import 'package:medigo/features/home/presentation/views/favorite_screen.dart';
import 'package:medigo/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:medigo/features/profile/presentation/manager/profile_cubit/profile_state.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:easy_localization/easy_localization.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        if (state is ProfileLoading) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        
        if (state is ProfileError) {
           return Scaffold(body: Center(child: Text("Error: ${state.message}")));
        }

        if (state is ProfileLoaded) {
          final user = state.user;
          final stats = state.stats;

          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              scrolledUnderElevation: 0,
              surfaceTintColor: Colors.transparent,
              title: Text(
                "profile".tr(),
                style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
              ),
              centerTitle: true,
              actions: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.settings_outlined, color: Colors.black),
                ),
              ],
            ),
            body: RefreshIndicator(
              onRefresh: () => context.read<ProfileCubit>().fetchProfile(),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    // Avatar & Name Section
                    Center(
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColor.primary.withOpacity(0.1),
                                    width: 4,
                                  ),
                                ),
                                child: CircleAvatar(
                                  radius: 54,
                                  backgroundImage: NetworkImage(
                                    "https://ui-avatars.com/api/?name=${Uri.encodeComponent(user['name'] ?? 'User')}&background=0D8ABC&color=fff&size=200",
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: const BoxDecoration(
                                    color: AppColor.primary,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.camera_alt_rounded,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            user['name'] ?? "Mo Hany",
                            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            user['email'] ?? "mohany.dev@gmail.com",
                            style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    // Summary Stats Section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        children: [
                          _buildStatItem("appointments".tr(), stats['appointments_count'].toString(), AppColor.primary),
                          const SizedBox(width: 16),
                          _buildStatItem("favorites".tr(), stats['favorites_count'].toString(), Colors.red),
                          const SizedBox(width: 16),
                          _buildStatItem("reviews".tr(), stats['reviews_count'].toString(), AppColor.yellow),
                        ],
                      ),
                    ),

                    const SizedBox(height: 40),

                    // Menu Section
                    _buildMenuGroup(context, "Account Information", [
                      _buildMenuItem(
                        context,
                        icon: Icons.person_outline_rounded,
                        title: "Personal Data",
                        subtitle: "Email, Phone, Address",
                        color: Colors.blue,
                        onTap: () {},
                      ),
                      _buildMenuItem(
                        context,
                        icon: Icons.calendar_today_rounded,
                        title: "My Appointments",
                        subtitle: "Schedule & History",
                        color: Colors.indigo,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ScheduleScreen(),
                            ),
                          );
                        },
                      ),
                      _buildMenuItem(
                        context,
                        icon: Icons.favorite_border_rounded,
                        title: "My Favorites",
                        subtitle: "Doctors you liked",
                        color: Colors.red,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const FavoriteScreen(),
                            ),
                          );
                        },
                      ),
                    ]),

                    const SizedBox(height: 32),

                    _buildMenuGroup(context, "Help & Support", [
                      _buildMenuItem(
                        context,
                        icon: Icons.language_rounded,
                        title: "language".tr(),
                        color: Colors.orange,
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                            ),
                            builder: (context) {
                              return SafeArea(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 20),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        "change_language".tr(),
                                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                      ),
                                      const SizedBox(height: 20),
                                      ListTile(
                                        leading: const Text("🇺🇸", style: TextStyle(fontSize: 24)),
                                        title: Text("english".tr()),
                                        trailing: context.locale.languageCode == 'en' ? const Icon(Icons.check_circle, color: AppColor.primary) : null,
                                        onTap: () {
                                          context.setLocale(const Locale('en'));
                                          Navigator.pop(context);
                                        },
                                      ),
                                      ListTile(
                                        leading: const Text("🇪🇬", style: TextStyle(fontSize: 24)),
                                        title: Text("arabic".tr()),
                                        trailing: context.locale.languageCode == 'ar' ? const Icon(Icons.check_circle, color: AppColor.primary) : null,
                                        onTap: () {
                                          context.setLocale(const Locale('ar'));
                                          Navigator.pop(context);
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                      _buildMenuItem(
                        context,
                        icon: Icons.help_outline_rounded,
                        title: "FAQ & Support",
                        color: Colors.teal,
                        onTap: () {},
                      ),
                      _buildMenuItem(
                        context,
                        icon: Icons.logout_rounded,
                        title: "logout".tr(),
                        color: Colors.grey,
                        onTap: () {
                          _showLogoutDialog(context);
                        },
                      ),
                    ]),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildStatItem(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.1)),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuGroup(
    BuildContext context,
    String header,
    List<Widget> items,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            header,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ...items,
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.shade100),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: Colors.grey.shade400,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text("Logout"),
            content: const Text("Are you sure you want to logout?"),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel"),
              ),
              TextButton(
                onPressed: () async {
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.remove('jwt_token');
                  if (context.mounted) {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginScreen(),
                      ),
                      (route) => false,
                    );
                  }
                },
                child: const Text(
                  "Logout",
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
    );
  }
}
