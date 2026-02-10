import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rin/src/features/auth/presentation/animations/fade_slide_animation.dart';
import 'package:rin/src/features/auth/presentation/widgets/glass_action_panel.dart';
import 'package:rin/src/features/auth/presentation/widgets/login_background.dart';
import 'package:rin/src/features/auth/presentation/widgets/welcome_content.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 1. NỀN (Video + Gradient)
          const LoginBackground(),

          // 2. NỘI DUNG (SafeArea để tránh tai thỏ)
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  const Spacer(), // Đẩy nội dung xuống dưới
                  // 3. LOGO & TEXT (Xuất hiện trước)
                  const WelcomeContent(),

                  SizedBox(height: 40.h),

                  // 4. BẢNG ĐIỀU KHIỂN (Xuất hiện sau 1.2s)
                  FadeSlideAnimation(
                    delay: 1.2, // Trễ 1 chút để Text hiện xong mới hiện nút
                    beginOffset: const Offset(0, 0.2), // Trượt nhẹ từ dưới lên
                    child: const GlassActionPanel(), // Widget bảng điều khiển
                  ),

                  SizedBox(height: 30.h), // Khoảng cách đáy
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
