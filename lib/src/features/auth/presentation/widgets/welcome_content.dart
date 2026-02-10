import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rin/src/core/constants/app_build_texts.dart';
import 'package:rin/src/features/auth/presentation/widgets/brand_title.dart';

class WelcomeContent extends StatelessWidget {
  const WelcomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // 1. Logo động (Staggered Text)
        const BrandTitle(delay: 0.5),

        SizedBox(height: 24.h),

        // 2. Slogan chính
        Text(
          "Style That\nSpeaks For You",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 40.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            height: 1.1,
            fontFamily: 'Serif', // Font có chân tạo cảm giác sang trọng
            shadows: [
              Shadow(
                color: Colors.black45,
                offset: const Offset(0, 4),
                blurRadius: 10,
              ),
            ],
          ),
        ),

        SizedBox(height: 16.h),

        // 3. Mô tả phụ
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child:
              "Khám phá bộ sưu tập thời trang cao cấp dành riêng cho gu thẩm mỹ độc bản của bạn."
                  .labelCustom(
                    color: Colors.white70,
                    size: 14.sp,
                    align: TextAlign.center,
                  ),
        ),
      ],
    );
  }
}
