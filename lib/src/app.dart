import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// Import các file cấu hình của dự án Fashion
import 'core/constants/app_colors.dart';
import 'core/router/app_router.dart';

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Lấy config router từ GoRouter (Đã setup ở bước trước)
    // Nếu bạn dùng Provider cho Router thì dùng: ref.watch(routerProvider)
    // Nếu dùng static thì dùng: AppRouter.router
    final routerConfig = AppRouter.router;

    return ScreenUtilInit(
      // Kích thước thiết kế chuẩn (iPhone X/11/12/13/14 Pro)
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,

      // Builder này giúp app scale theo mọi màn hình
      builder: (context, child) {
        return MaterialApp.router(
          title: 'Rin', // Tên App hiển thị khi đa nhiệm
          debugShowCheckedModeBanner: false,

          // --- CẤU HÌNH ROUTER ---
          routerConfig: routerConfig,

          // --- CẤU HÌNH THEME (GIAO DIỆN) ---
          theme: ThemeData(
            useMaterial3: true,

            // Màu sắc chủ đạo (Lấy từ AppColors)
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.blueText,
              primary: AppColors.blueText,
              secondary: AppColors.secondary,
              surface: AppColors.white,
              // ignore: deprecated_member_use
              background: AppColors.background,
              error: AppColors.red,
            ),

            scaffoldBackgroundColor: AppColors.background,

            // Font chữ mặc định (Nên dùng Google Fonts nếu cần)
            fontFamily: 'Roboto',

            // Style cho AppBar (Thanh tiêu đề)
            appBarTheme: const AppBarTheme(
              centerTitle: true,
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.transparent, // Bỏ hiệu ứng tint của M3
              elevation: 0, // Phẳng, không bóng
              iconTheme: IconThemeData(
                color: AppColors.secondary,
              ), // Icon màu đen/xanh đậm
              titleTextStyle: TextStyle(
                color: AppColors.secondary,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            // Style cho Button (Nút bấm chính)
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.blueText,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8), // Bo góc nhẹ hiện đại
                ),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Style cho Input (Ô nhập liệu)
            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: AppColors.blueText,
                  width: 2,
                ),
              ),
            ),

            // Style cho Bottom Navigation (Thanh menu dưới)
            bottomNavigationBarTheme: const BottomNavigationBarThemeData(
              backgroundColor: Colors.white,
              elevation: 10,
              type: BottomNavigationBarType.fixed, // Cố định vị trí icon
              selectedItemColor: AppColors.blueText,
              unselectedItemColor: Colors.grey,
              selectedLabelStyle: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
              unselectedLabelStyle: TextStyle(fontSize: 12),
            ),
          ),
        );
      },
    );
  }
}
/*
Chuẩn bị Responsive: Code 1 lần chạy đẹp trên mọi màn hình.

Chuẩn bị Điều hướng: Sẵn sàng cho Deep link và chuyển trang phức tạp.

Đồng bộ Giao diện: Mọi nút bấm, ô nhập liệu, màu sắc trong app sẽ tự động tuân
 theo quy chuẩn này mà không cần code lại style ở từng màn hình.
 */