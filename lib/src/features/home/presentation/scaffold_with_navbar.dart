import 'dart:ui'; // Cần import thư viện này để dùng ImageFilter
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/core/constants/app_text_styles.dart';

class ScaffoldWithNavbar extends StatelessWidget {
  const ScaffoldWithNavbar({super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;

  void _goBranch(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. Cho phép nội dung tràn xuống đáy (quan trọng khi làm thanh nav nổi)
      extendBody: true,

      body: navigationShell,

      // 2. Tạo khung chứa để làm thanh Nav nổi lên
      bottomNavigationBar: Container(
        // Cách lề để tạo cảm giác treo lơ lửng
        margin: EdgeInsets.fromLTRB(20.w, 0, 20.w, 20.h),
        decoration: BoxDecoration(
          color: Colors.transparent, // Để trong suốt để xử lý bóng đổ
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1), // Đổ bóng nhẹ
              blurRadius: 20.r,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        // Cắt bo tròn cho toàn bộ khối (bao gồm cả hiệu ứng mờ)
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30.r),
          child: BackdropFilter(
            // 3. Tạo hiệu ứng kính mờ (Blur)
            filter: ImageFilter.blur(sigmaX: 15.0, sigmaY: 15.0),
            child: Container(
              // Màu nền kính (Trắng đục 85%)
              color: Colors.white.withOpacity(0.85),
              child: NavigationBarTheme(
                data: NavigationBarThemeData(
                  backgroundColor: Colors.transparent, // Phải trong suốt
                  indicatorColor: AppColors.accentColor.withOpacity(0.15),

                  // Style cho chữ (Label)
                  labelTextStyle: WidgetStateProperty.resolveWith((states) {
                    final baseStyle = AppTextStyles.h1;
                    if (states.contains(WidgetState.selected)) {
                      return baseStyle.copyWith(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.accentColor,
                      );
                    }
                    return baseStyle.copyWith(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.accentColor,
                    );
                  }),

                  // Style cho Icon
                  iconTheme: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) {
                      return IconThemeData(
                        size: 24.sp,
                        color: AppColors.accentColor,
                      );
                    }
                    return const IconThemeData(size: 20, color: Colors.grey);
                  }),
                ),

                child: NavigationBar(
                  height: 60.h,
                  elevation: 0,
                  backgroundColor: Colors.transparent, // Phải trong suốt
                  selectedIndex: navigationShell.currentIndex,
                  onDestinationSelected: _goBranch,
                  labelBehavior:
                      NavigationDestinationLabelBehavior.onlyShowSelected,
                  destinations: const [
                    NavigationDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home_rounded),
                      label: 'Home',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.shopping_bag_outlined),
                      selectedIcon: Icon(Icons.shopping_bag_rounded),
                      label: 'Collection',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.favorite_border_rounded),
                      selectedIcon: Icon(Icons.favorite_rounded),
                      label: 'Favorite',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.person_outline_rounded),
                      selectedIcon: Icon(Icons.person_rounded),
                      label: 'Me',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
