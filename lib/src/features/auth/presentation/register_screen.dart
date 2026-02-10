import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rin/src/core/utils/app_dialog.dart'; // [MỚI] Import Dialog
import 'package:rin/src/features/auth/presentation/auth_controller.dart';
import 'package:rin/src/features/auth/presentation/widgets/custom_text_field.dart';

import '../../../core/constants/app_build_texts.dart';
import '../../../core/constants/app_colors.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  // Controller
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Hàm xử lý khi bấm nút Đăng ký
  void _onSignUp() {
    // 1. Kiểm tra dữ liệu đầu vào (Validate Client-side)
    if (_nameController.text.trim().isEmpty ||
        _emailController.text.trim().isEmpty ||
        _phoneController.text.trim().isEmpty ||
        _passwordController.text.trim().isEmpty) {
      // Hiện Dialog báo thiếu thông tin
      AppDialog.showError(
        context,
        "Thiếu thông tin",
        "Vui lòng nhập đầy đủ Tên, Email, SĐT và Mật khẩu.",
      );
      return;
    }

    // 2. Gọi Controller để xử lý đăng ký
    ref
        .read(authControllerProvider.notifier)
        .register(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
          name: _nameController.text.trim(),
          phone: _phoneController.text.trim(),
        );
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(authControllerProvider).isLoading;

    // LẮNG NGHE TRẠNG THÁI ĐỂ HIỆN DIALOG
    ref.listen(authControllerProvider, (_, state) {
      if (state.hasError) {
        // Trường hợp LỖI -> Hiện Dialog Báo Lỗi
        String errorMsg = state.error.toString().replaceAll("Exception: ", "");
        AppDialog.showError(context, "Đăng ký thất bại", errorMsg);
      } else if (!state.isLoading && state.hasValue) {
        // Trường hợp THÀNH CÔNG -> Hiện Dialog Chúc Mừng
        AppDialog.showSuccess(
          context,
          "Thành công!",
          "Tài khoản đã được tạo. Hãy đăng nhập ngay để trải nghiệm.",
          onPressed: () {
            // Bấm OK thì chuyển về trang Login
            context.pushReplacement('/login_form');
          },
        );
      }
    });

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              "Sign up".h1Custom(size: 24.sp, color: AppColors.textColor),
              SizedBox(height: 30.h),

              // Form Nhập liệu
              CustomTextField(
                label: "Full Name",
                hintText: "Enter your name",
                prefixIcon: Icons.person_outline,
                controller: _nameController,
              ),
              SizedBox(height: 20.h),

              CustomTextField(
                label: "Email",
                hintText: "Enter your email",
                prefixIcon: Icons.email_outlined,
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 20.h),

              CustomTextField(
                label: "Phone Number",
                hintText: "Enter your phone",
                prefixIcon: Icons.phone_android_outlined,
                controller: _phoneController,
                keyboardType: TextInputType.phone,
              ),
              SizedBox(height: 20.h),

              CustomTextField(
                label: "Password",
                hintText: "Create a password",
                prefixIcon: Icons.lock_outline,
                isPassword: true,
                controller: _passwordController,
              ),

              SizedBox(height: 30.h),

              // Nút Đăng ký
              SizedBox(
                width: double.infinity,
                height: 52.h,
                child: ElevatedButton(
                  onPressed: isLoading ? null : _onSignUp, // Gọi hàm validate
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accentColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25.r),
                    ),
                    elevation: 0,
                  ),
                  child: isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(
                          "Sign up",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),

              SizedBox(height: 30.h),

              // Footer chuyển sang Login
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account? ",
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  GestureDetector(
                    onTap: () => context.pushReplacement('/login_form'),
                    child: const Text(
                      "Sign in",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}
