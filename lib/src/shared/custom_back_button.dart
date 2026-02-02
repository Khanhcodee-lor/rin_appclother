import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rin/src/core/constants/app_colors.dart';

class CustomBackButton extends StatelessWidget {
  final VoidCallback? onPressed; // Cho phép tùy chỉnh hành động nếu muốn
  final Color iconColor;

  const CustomBackButton({
    super.key,
    this.onPressed,
    this.iconColor = Colors.black, // Mặc định màu đen
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // Canh lề trái mặc định để không bị dính sát mép màn hình
      margin: EdgeInsets.only(left: 20.w),

      child: IconButton(
        padding: EdgeInsets.zero, // Xóa padding thừa để icon nằm chính giữa
        // Nếu không truyền hàm onPressed thì mặc định là quay lại (pop)
        onPressed: onPressed ?? () => context.pop(),
        icon: Icon(Icons.arrow_back, color: AppColors.accentColor, size: 26.sp),
      ),
    );
  }
}
