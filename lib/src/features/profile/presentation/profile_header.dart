import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rin/src/core/constants/app_build_texts.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/features/auth/domain/user_model.dart';

class ProfileHeader extends StatelessWidget {
  final UserModel user;
  const ProfileHeader({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            // Avatar
            Container(
              width: 100.w,
              height: 100.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.accentColor, width: 2),
                image: const DecorationImage(
                  // Thay bằng ảnh thật của user sau này
                  image: NetworkImage("https://i.pravatar.cc/300"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            // Nút Camera nhỏ để đổi ảnh
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: EdgeInsets.all(6.w),
                decoration: BoxDecoration(
                  color: AppColors.accentColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Icon(Icons.camera_alt, color: Colors.white, size: 16.sp),
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        // Tên User
        user.name.h2Custom(size: 20.sp, fontweight: FontWeight.bold),
        SizedBox(height: 4.h),
        // Email hoặc SĐT
        "khanhnguyen@gmail.com".labelCustom(color: Colors.grey),
      ],
    );
  }
}
