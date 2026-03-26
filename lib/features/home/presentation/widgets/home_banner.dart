import 'package:flutter/material.dart';
import 'package:medigo/core/config.dart';
import 'package:medigo/core/constant/app_color.dart';
import 'package:medigo/core/constant/app_image.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeBanner extends StatelessWidget {
  const HomeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: EdgeInsets.symmetric(horizontal: Config.spacing15.w),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15.r),
        child: AspectRatio(
          aspectRatio: 300/ 140,
          child: Image.asset(AppImage.imagesCover1),
        ),
      ),
    );
  }
}
