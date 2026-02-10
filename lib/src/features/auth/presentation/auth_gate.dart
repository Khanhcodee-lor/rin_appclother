import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rin/src/features/auth/data/auth_repository.dart';
import 'package:rin/src/features/auth/presentation/login_screen.dart';

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateChangesProvider);

    return authState.when(
      data: (user) {
        if (user != null) {
          // QUAN TRỌNG: Nếu đã có User -> Chuyển hướng sang route '/home'
          // Việc này giúp kích hoạt ShellRoute (Thanh Navbar)
          // Dùng addPostFrameCallback để tránh lỗi chuyển trang khi đang build
          WidgetsBinding.instance.addPostFrameCallback((_) {
            context.go('/home');
          });
          // Trong lúc chờ chuyển trang thì hiện loading hoặc màn hình trắng
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else {
          // Nếu chưa có User -> Hiện Login ngay tại route '/'
          return const LoginScreen();
        }
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (err, stack) => Scaffold(body: Center(child: Text("Lỗi: $err"))),
    );
  }
}
