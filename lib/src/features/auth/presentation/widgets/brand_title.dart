import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rin/src/core/constants/app_build_texts.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/features/auth/presentation/animations/staggered_text_reveal.dart';

class BrandTitle extends StatelessWidget {
  final double delay;

  const BrandTitle({super.key, this.delay = 0});

  @override
  Widget build(BuildContext context) {
    return StaggeredTextReveal(
      loop: true,
      children: [
        Center(
          child: "Welcome to".h1Custom(
            size: 20.sp,
            fontweight: FontWeight.bold,
            color: AppColors.extraColor,
          ),
        ),
        SizedBox(height: 8.h),
        Center(
          child: "RIN CLOTHER".h1Custom(
            size: 36.sp,
            fontweight: FontWeight.bold,
            color: AppColors.accentColor,
          ),
        ),
      ],
    );
  }
}
