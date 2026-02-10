import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart'; // Thêm gói này cho icon đẹp
import 'package:rin/src/core/constants/app_build_texts.dart';
import 'package:rin/src/features/profile/presentation/profile_controller.dart';
import 'package:rin/src/features/profile/presentation/profile_header.dart';
import 'package:rin/src/features/profile/presentation/profile_menu_item.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(profileControllerProvider);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: "Profile".h1Custom(size: 20.sp),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {}, // Mở cài đặt chung
            icon: const Icon(Icons.settings_outlined, color: Colors.black),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: 100.h), // Trừa chỗ cho Navbar
        child: Column(
          children: [
            SizedBox(height: 20.h),

            // 1. Header (Avatar + Tên)
            profileState.when(
              loading: () => const CircularProgressIndicator(),
              error: (err, _) => Text('Lỗi: $err'),
              data: (state) =>
                  ProfileHeader(user: state.user), // 👇 Lấy user từ state
            ),

            SizedBox(height: 30.h),

            // 2. Thanh trạng thái đơn hàng (Order Status Bar)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 15.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildOrderStatusItem(FontAwesomeIcons.box, "To Pay"),
                    _buildOrderStatusItem(
                      FontAwesomeIcons.truckFast,
                      "To Ship",
                    ),
                    _buildOrderStatusItem(
                      FontAwesomeIcons.boxOpen,
                      "To Receive",
                    ),
                    _buildOrderStatusItem(FontAwesomeIcons.star, "To Rate"),
                  ],
                ),
              ),
            ),

            SizedBox(height: 30.h),

            // 3. Menu List
            ProfileMenuItem(
              title: "Edit Profile",
              icon: FontAwesomeIcons.userPen,
              onTap: () {},
            ),
            ProfileMenuItem(
              title: "Shipping Address",
              icon: FontAwesomeIcons.locationDot,
              onTap: () {},
            ),
            ProfileMenuItem(
              title: "Payment Method",
              icon: FontAwesomeIcons.creditCard,
              onTap: () {},
            ),
            ProfileMenuItem(
              title: "My Reviews",
              icon: FontAwesomeIcons.solidStar,
              onTap: () {},
            ),

            Divider(height: 40.h, thickness: 1, indent: 20.w, endIndent: 20.w),

            // 4. Logout
            ProfileMenuItem(
              title: "Log Out",
              icon: FontAwesomeIcons.rightFromBracket,
              isDestructive: true,
              onTap: () {
                // Xử lý đăng xuất ở đây (VD: Gọi AuthController.logout)
                context.go('/login'); // Ví dụ chuyển về login
              },
            ),
          ],
        ),
      ),
    );
  }

  // Widget con: Item trạng thái đơn hàng (Chỉ dùng nội bộ ở đây)
  Widget _buildOrderStatusItem(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, size: 24.sp, color: Colors.black87),
        SizedBox(height: 8.h),
        Text(
          label,
          style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
