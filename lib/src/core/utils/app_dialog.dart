import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rin/src/core/constants/app_build_texts.dart';

import '../constants/app_colors.dart';

enum DialogType { success, error, warning, info }

class AppDialog {
  static void showSuccess(
    BuildContext context,
    String title,
    String message, {
    VoidCallback? onPressed,
  }) {
    _show(
      context,
      type: DialogType.success,
      title: title,
      message: message,
      onConfirm: onPressed,
    );
  }

  static void showError(BuildContext context, String title, String message) {
    _show(context, type: DialogType.error, title: title, message: message);
  }

  static void showConfirm(
    BuildContext context, {
    required String title,
    required String message,
    required VoidCallback onConfirm,
    String confirmText = "Confirm",
    String cancelText = "Cancel",
  }) {
    _show(
      context,
      type: DialogType.warning,
      title: title,
      message: message,
      onConfirm: onConfirm,
      hasCancel: true,
      confirmText: confirmText,
      cancelText: cancelText,
    );
  }

  static void _show(
    BuildContext context, {
    required DialogType type,
    required String title,
    required String message,
    VoidCallback? onConfirm,
    bool hasCancel = false,
    String confirmText = "OK",
    String cancelText = "Cancel",
  }) {
    // Xác định màu sắc và Icon dựa theo Type
    Color color;
    IconData icon;
    switch (type) {
      case DialogType.success:
        color = const Color(0xFF10B981); // Xanh lá
        icon = Icons.check_circle_outline;
        break;
      case DialogType.error:
        color = const Color(0xFFEF4444); // Đỏ
        icon = Icons.error_outline;
        break;
      case DialogType.warning:
        color = const Color(0xFFF59E0B); // Vàng cam
        icon = Icons.warning_amber_rounded;
        break;
      case DialogType.info:
      default:
        color = AppColors.accentColor; // Xanh Navy của App
        icon = Icons.info_outline;
        break;
    }
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "",
      barrierColor: Colors.black.withOpacity(0.5),
      transitionDuration: const Duration(milliseconds: 200),
      // Hiệu ứng Scale từ nhỏ ra to
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return ScaleTransition(
          scale: CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
          child: child,
        );
      },
      pageBuilder: (context, animation, secondaryAnimation) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          elevation: 0,
          child: Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.all(15.w),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 35.sp, color: color),
                ),
                SizedBox(height: 16.h),
                // tieu de
                title.h2Custom(
                  size: 18.sp,
                  fontweight: FontWeight.bold,
                  color: AppColors.textColor,
                ),
                SizedBox(height: 8.h),
                message.h2Custom(size: 14.sp, color: AppColors.textColor),
                SizedBox(height: 24.h),
                Row(
                  children: [
                    if (hasCancel) ...[
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => context.pop(),
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: Colors.grey[300]!),
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                          ),
                          child: cancelText.labelCustom(
                            size: 14.sp,
                            color: AppColors.textColor,
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                    ],
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          context.pop(); // Đóng dialog trước
                          if (onConfirm != null) onConfirm(); // Gọi hàm xử lý
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: color, // Màu nút theo loại dialog
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                        ),
                        child: Text(
                          confirmText,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
