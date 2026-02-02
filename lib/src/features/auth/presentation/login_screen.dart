import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/foundation.dart';

// Import các file core
import '../../../core/constants/app_colors.dart';
import 'auth_controller.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  // Controller cho 2 ô nhập liệu
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // Biến để hiện/ẩn mật khẩu
  bool _isObscure = true;
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(authControllerProvider, (previous, next) async {
      // 1. Xử lý khi Đăng nhập thành công
      if (!next.isLoading && !next.hasError) {
        // Kiểm tra xem đang chạy trên Web hay App?
        if (kIsWeb) {
          // --- TRƯỜNG HỢP WEB (Cần kiểm tra quyền Admin) ---
          final user = FirebaseAuth.instance.currentUser;
          if (user != null) {
            // Lấy role từ Firestore
            final userDoc = await FirebaseFirestore.instance
                .collection('users')
                .doc(user.uid)
                .get();
            final role = userDoc.data()?['role'] ?? 'user';

            if (role == 'admin') {
              if (mounted) context.go('/admin'); // Admin thì vào Dashboard
            } else {
              // User thường mà vào Web -> Đuổi ra
              await FirebaseAuth.instance.signOut();
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Bạn không có quyền truy cập Admin Web!'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            }
          }
        } else {
          // --- TRƯỜNG HỢP APP MOBILE ---
          // Trên điện thoại thì auto chuyển sang trang Mua Sắm (Home)
          // Vì Admin vào điện thoại cũng chỉ để mua hàng hoặc xem thôi, giao diện Admin k chạy đc trên đt đâu.
          if (mounted) context.go('/home');
        }
      }
      // 2. Xử lý khi có lỗi
      else if (next is AsyncError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.error.toString()),
            backgroundColor: AppColors.red,
          ),
        );
      }
    });
    // Lấy trạng thái hiện tại để check xem có đang loading không
    final authState = ref.watch(authControllerProvider);
    final isLoading = authState.isLoading;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 60.h),

                // --- HEADER ---
                Center(
                  child: Container(
                    height: 80.h,
                    width: 80.h,
                    decoration: BoxDecoration(
                      color: AppColors.blueText.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.shopping_bag_outlined,
                      size: 40.sp,
                      color: AppColors.blueText,
                    ),
                  ),
                ),
                SizedBox(height: 24.h),
                Center(
                  child: Text(
                    "Fashion Flow",
                    style: TextStyle(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.secondary,
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                Center(
                  child: Text(
                    "Welcome back! Please login to continue.",
                    style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                  ),
                ),
                SizedBox(height: 40.h),

                // --- EMAIL INPUT ---
                Text(
                  "Email",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                  ),
                ),
                SizedBox(height: 8.h),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty)
                      return 'Please enter email';
                    if (!value.contains('@')) return 'Invalid email format';
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: "Enter your email",
                    prefixIcon: const Icon(
                      Icons.email_outlined,
                      color: Colors.grey,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.blueText),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),

                // --- PASSWORD INPUT ---
                Text(
                  "Password",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                  ),
                ),
                SizedBox(height: 8.h),
                TextFormField(
                  controller: _passwordController,
                  obscureText: _isObscure,
                  validator: (value) => (value == null || value.length < 6)
                      ? 'Password too short'
                      : null,
                  decoration: InputDecoration(
                    hintText: "Enter your password",
                    prefixIcon: const Icon(
                      Icons.lock_outline,
                      color: Colors.grey,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isObscure ? Icons.visibility_off : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: () => setState(() => _isObscure = !_isObscure),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.blueText),
                    ),
                  ),
                ),

                // --- FORGOT PASSWORD ---
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {}, // TODO: Làm tính năng này sau
                    child: const Text(
                      "Forgot Password?",
                      style: TextStyle(color: AppColors.blueText),
                    ),
                  ),
                ),
                SizedBox(height: 30.h),

                // --- LOGIN BUTTON ---
                SizedBox(
                  width: double.infinity,
                  height: 50.h,
                  child: ElevatedButton(
                    onPressed: isLoading
                        ? null // Vô hiệu hóa nút khi đang loading
                        : () {
                            if (_formKey.currentState!.validate()) {
                              // Gọi hàm login từ AuthController
                              ref
                                  .read(authControllerProvider.notifier)
                                  .login(
                                    _emailController.text.trim(),
                                    _passwordController.text.trim(),
                                  );
                            }
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.blueText,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: isLoading
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            "Login",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
