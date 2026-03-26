import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medigo/core/constant/app_color.dart';
import 'package:medigo/features/home/data/models/doctor_model.dart';
import 'package:medigo/features/home/presentation/manager/home_cubit/home_cubit.dart';
import 'package:medigo/features/appointments/presentation/manager/appointment_cubit/appointment_cubit.dart';
import 'package:medigo/features/appointments/presentation/views/doctor_detail_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorCard extends StatefulWidget {
  final DoctorModel doctor;
  final bool isHorizontal;

  const DoctorCard({super.key, required this.doctor, this.isHorizontal = true});

  @override
  State<DoctorCard> createState() => _DoctorCardState();
}

class _DoctorCardState extends State<DoctorCard> {
  @override
  Widget build(BuildContext context) {
    if (widget.isHorizontal) {
      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (innerContext) => MultiBlocProvider(
                providers: [
                  BlocProvider.value(value: context.read<HomeCubit>()),
                  BlocProvider.value(value: context.read<AppointmentCubit>()),
                ],
                child: DoctorDetailScreen(doctor: widget.doctor),
              ),
            ),
          );
        },
        child: Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.grey.shade100),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Image.asset(
                  widget.doctor.image,
                  width: 75.w,
                  height: 75.w,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.doctor.name,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            context.read<HomeCubit>().toggleFavorite(widget.doctor);
                          },
                          child: Icon(
                            widget.doctor.isFavorite
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            color: Colors.red,
                            size: 20.sp,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      widget.doctor.specialty,
                      style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        Icon(
                          Icons.star_rounded,
                          color: AppColor.yellow,
                          size: 18.sp,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          "${widget.doctor.rating} (${widget.doctor.reviews} Reviews)",
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: Colors.grey,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          "\$${widget.doctor.price}/hr",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColor.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    } else {
      // Vertical card with overlay (for Available Doctors list)
      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (innerContext) => MultiBlocProvider(
                providers: [
                  BlocProvider.value(value: context.read<HomeCubit>()),
                  BlocProvider.value(value: context.read<AppointmentCubit>()),
                ],
                child: DoctorDetailScreen(doctor: widget.doctor),
              ),
            ),
          );
        },
        child: Container(
          width: 140.w,
          margin: EdgeInsets.only(right: 16.w),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: Stack(
              children: [
                Image.asset(
                  widget.doctor.image,
                  width: 140.w,
                  height: 180.h,
                  fit: BoxFit.cover,
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.1),
                          Colors.black.withOpacity(0.7),
                        ],
                        stops: const [0.6, 0.8, 1.0],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 12.h,
                  left: 12.w,
                  right: 12.w,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.doctor.name,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        widget.doctor.specialty,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12.sp,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 8.h,
                  right: 8.w,
                  child: GestureDetector(
                    onTap: () {
                      context.read<HomeCubit>().toggleFavorite(widget.doctor);
                    },
                    child: Icon(
                      widget.doctor.isFavorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color:
                          widget.doctor.isFavorite ? Colors.red : Colors.white,
                      size: 20.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }
}
