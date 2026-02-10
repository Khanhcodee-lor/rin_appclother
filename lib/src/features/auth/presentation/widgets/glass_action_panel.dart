import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

class GlassActionPanel extends StatelessWidget {
  const GlassActionPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10), // Độ mờ kính
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.08), // Nền trong suốt 8%
            borderRadius: BorderRadius.circular(30.r),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Nút Login (Nổi bật nhất)
              _buildMainButton(
                context,
                text: "Login",
                bgColor: Colors.white,
                textColor: Colors.black,
                onPressed: () {
                  context.push('/login_form');
                },
              ),

              SizedBox(height: 12.h),

              // Nút Register (Viền trắng)
              _buildMainButton(
                context,
                text: "Create Account",
                bgColor: Colors.transparent,
                textColor: Colors.white,
                isOutlined: true,
                onPressed: () => context.push('/register'),
              ),

              SizedBox(height: 24.h),

              // Divider
              Row(
                children: [
                  const Expanded(child: Divider(color: Colors.white24)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: Text(
                      "Or connect with",
                      style: TextStyle(color: Colors.white60, fontSize: 12.sp),
                    ),
                  ),
                  const Expanded(child: Divider(color: Colors.white24)),
                ],
              ),

              SizedBox(height: 20.h),

              // Social Icons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildSocialBtn(FontAwesomeIcons.google, Colors.red),
                  _buildSocialBtn(FontAwesomeIcons.facebook, Colors.blue),
                  _buildSocialBtn(FontAwesomeIcons.apple, Colors.white),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget con: Nút Chính (Login/Register)
  Widget _buildMainButton(
    BuildContext context, {
    required String text,
    required Color bgColor,
    required Color textColor,
    required VoidCallback onPressed,
    bool isOutlined = false,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 52.h,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          foregroundColor: textColor,
          elevation: 0,
          side: isOutlined
              ? BorderSide(color: Colors.white.withOpacity(0.5))
              : BorderSide.none,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // Widget con: Nút Social Tròn
  Widget _buildSocialBtn(IconData icon, Color color) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(50),
      child: Container(
        width: 50.w,
        height: 50.w,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white24),
        ),
        alignment: Alignment.center,
        child: FaIcon(icon, color: Colors.white, size: 20.sp),
      ),
    );
  }
}
