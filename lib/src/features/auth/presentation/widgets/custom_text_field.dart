import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rin/src/core/constants/app_colors.dart';

import '../../../../core/constants/app_build_texts.dart';

class CustomTextField extends StatefulWidget {
  final String label;
  final String hintText;
  final IconData prefixIcon;
  final bool isPassword;
  final TextEditingController controller;
  final TextInputType? keyboardType;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hintText,
    required this.prefixIcon,
    required this.controller,
    this.isPassword = false,
    this.keyboardType,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = true;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isFocused = _focusNode.hasFocus;
    final currentColor = isFocused ? AppColors.accentColor : Colors.grey[500];

    // Bán kính bo góc
    final borderRadius = BorderRadius.circular(12.r);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.label.labelCustom(
          size: 13.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.textColor,
        ),
        SizedBox(height: 8.h),

        // LỚP 1: Container chịu trách nhiệm vẽ Viền và Màu nền
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: AppColors.extraColor.withOpacity(0.3), // Màu nền
            borderRadius: borderRadius, // Bo góc
            border: Border.all(
              // Viền
              color: isFocused ? AppColors.accentColor : Colors.transparent,
              width: 1.5,
            ),
          ),
          // ❌ BỎ clipBehavior ở đây đi, nó là thủ phạm cắt mất viền

          // LỚP 2: ClipRRect chịu trách nhiệm cắt nội dung bên trong cho gọn
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            // Nhỏ hơn bên ngoài một chút để không đè lên viền
            child: Theme(
              data: Theme.of(context).copyWith(
                textSelectionTheme: TextSelectionThemeData(
                  cursorColor: AppColors.accentColor,
                  selectionColor: AppColors.accentColor.withOpacity(0.3),
                  selectionHandleColor: AppColors.accentColor,
                ),
              ),
              child: TextField(
                controller: widget.controller,
                focusNode: _focusNode,
                obscureText: widget.isPassword ? _obscureText : false,
                keyboardType: widget.keyboardType,
                cursorColor: AppColors.accentColor,
                style: TextStyle(fontSize: 14.sp, color: Colors.black),

                decoration: InputDecoration(
                  // Đảm bảo TextField trong suốt để thấy màu nền của Container
                  filled: true,
                  fillColor: Colors.transparent,

                  // Tắt hết border mặc định
                  border: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,

                  contentPadding: EdgeInsets.symmetric(
                    vertical: 16.h,
                    horizontal: 16.w,
                  ),
                  hintText: widget.hintText,
                  hintStyle: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 14.sp,
                  ),
                  prefixIcon: Icon(
                    widget.prefixIcon,
                    color: currentColor,
                    size: 20.sp,
                  ),
                  suffixIcon: widget.isPassword
                      ? IconButton(
                          icon: Icon(
                            _obscureText
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: currentColor,
                            size: 20.sp,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscureText = !_obscureText;
                            });
                          },
                        )
                      : null,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
