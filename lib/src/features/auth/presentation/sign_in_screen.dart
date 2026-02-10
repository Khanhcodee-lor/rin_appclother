import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:rin/src/core/constants/app_build_texts.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/core/utils/app_dialog.dart'; // [MỚI] Import Dialog
import 'package:rin/src/features/auth/presentation/auth_controller.dart';
import 'package:rin/src/features/auth/presentation/widgets/custom_text_field.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  //  HÀM XỬ LÝ LOGIC LOGIN MỚI
  void _onSignIn() {
    // 1. Validate: Kiểm tra rỗng trước
    if (_emailController.text.trim().isEmpty ||
        _passwordController.text.trim().isEmpty) {
      AppDialog.showError(
        context,
        "Thiếu thông tin",
        "Vui lòng nhập đầy đủ Email và Mật khẩu để tiếp tục.",
      );
      return;
    }

    // 2. Gọi API đăng nhập
    ref
        .read(authControllerProvider.notifier)
        .login(_emailController.text.trim(), _passwordController.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(authControllerProvider).isLoading;

    // LẮNG NGHE KẾT QUẢ
    ref.listen(authControllerProvider, (_, state) {
      if (state.hasError) {
        // Lỗi -> Hiện Dialog Báo Lỗi
        String errorMsg = state.error.toString().replaceAll("Exception: ", "");
        AppDialog.showError(context, "Đăng nhập thất bại", errorMsg);
      } else if (!state.isLoading && state.hasValue) {
        // Thành công -> Chuyển vào Home ngay
        // (Login thường không cần hiện Dialog chúc mừng để đỡ tốn thời gian user)
        context.go('/home');
      }
    });

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 30.h),

              // Tiêu đề
              "Sign in".h1Custom(size: 24.sp, color: AppColors.textColor),
              SizedBox(height: 40.h),

              // Form Nhập liệu
              CustomTextField(
                label: "Email",
                hintText: "Enter your email",
                prefixIcon: Icons.email_outlined,
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
              ),

              SizedBox(height: 20.h),

              CustomTextField(
                label: "Password",
                hintText: "Password",
                prefixIcon: Icons.lock_outline,
                isPassword: true,
                controller: _passwordController,
              ),

              SizedBox(height: 15.h),

              // Remember Me & Forgot Password
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        height: 24.h,
                        width: 24.w,
                        child: Checkbox(
                          value: _rememberMe,
                          activeColor: AppColors.accentColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          onChanged: (val) {
                            setState(() => _rememberMe = val!);
                          },
                        ),
                      ),
                      SizedBox(width: 8.w),
                      "Remember me".bodyCustom(
                        size: 13.sp,
                        color: AppColors.textColor,
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () {},
                    child: "Forgot password?".bodyCustom(
                      size: 13.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 24.h),

              // Nút Sign In
              SizedBox(
                width: double.infinity,
                height: 52.h,
                child: ElevatedButton(
                  onPressed: isLoading ? null : _onSignIn,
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
                          "Sign in",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),

              SizedBox(height: 30.h),

              // Divider "Or Login with"
              Row(
                children: [
                  const Expanded(child: Divider(color: Colors.grey)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Text(
                      "Or Login with",
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 13.sp,
                      ),
                    ),
                  ),
                  const Expanded(child: Divider(color: Colors.grey)),
                ],
              ),

              SizedBox(height: 24.h),

              // Social Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSocialBtn(FontAwesomeIcons.facebook, Colors.blue[800]!),
                  _buildSocialBtn(FontAwesomeIcons.google, Colors.red),
                  _buildSocialBtn(FontAwesomeIcons.apple, Colors.black),
                ],
              ),

              SizedBox(height: 40.h),

              // Footer Sign Up
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account? ",
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  GestureDetector(
                    onTap: () => context.pushReplacement('/register'),
                    child: const Text(
                      "Sign up",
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

  // Widget con: Nút Social
  Widget _buildSocialBtn(IconData icon, Color color) {
    return Container(
      width: 90.w,
      height: 50.h,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.accentColor),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Center(
        child: Icon(icon, color: color, size: 22.sp),
      ),
    );
  }
}
