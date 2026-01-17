import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rin/src/features/admin/dashboard/admin_dashboard_screen.dart';
import 'package:rin/src/features/auth/presentation/login_screen.dart';
import 'package:rin/src/features/home/presentation/home_screen.dart';

// Import các màn hình thật của bạn sau này vào đây
// Hiện tại dùng Placeholder để test luồng chạy

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/login', // Mặc định vào Login
    routes: [
      // 1. Màn hình Login (Chung)
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),

      // 2. Nhánh Admin (Web)
      GoRoute(
        path: '/admin',
        builder: (context, state) => const AdminDashboardScreen(),
      ),

      // 3. Nhánh Client (Mobile)
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
        routes: [
          GoRoute(
            path: 'detail/:id', // URL: /home/detail/sp001
            builder: (context, state) {
              final id = state.pathParameters['id'];
              return Scaffold(body: Center(child: Text("Product Detail: $id")));
            },
          ),
        ],
      ),
    ],
  );
}
