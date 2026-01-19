import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rin/src/core/constants/app_colors.dart';

class FavoriteButton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback? onTap;
  final double iconSize;
  final Color? backgroundColor;

  const FavoriteButton({
    super.key,
    this.isFavorite = false,
    this.onTap,
    this.iconSize = 20, // Kích thước mặc định
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(8.w), // Padding chuẩn
        decoration: BoxDecoration(
          color:
              backgroundColor ??
              AppColors.background.withOpacity(0.3), // Mặc định nền trắng
          shape: BoxShape.circle,
          boxShadow: [
            // Thêm bóng nhẹ cho nút nổi lên (tùy chọn)
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          size: iconSize.sp,

          // Nếu đã like thì màu đỏ, chưa like thì màu đen/xám
          color: isFavorite ? const Color(0xFFFF4C4C) : AppColors.accentColor,
        ),
      ),
    );
  }
}
