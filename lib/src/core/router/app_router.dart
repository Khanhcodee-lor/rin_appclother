import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rin/src/features/admin/dashboard/admin_dashboard_screen.dart';
import 'package:rin/src/features/auth/presentation/login_screen.dart';
import 'package:rin/src/features/home/presentation/home_screen.dart';
import 'package:rin/src/features/home/presentation/placeholder_screens.dart';
import 'package:rin/src/features/home/presentation/scaffold_with_navbar.dart';

// Import các màn hình thật của bạn sau này vào đây
// Hiện tại dùng Placeholder để test luồng chạy
final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorHomeKey = GlobalKey<NavigatorState>(
  debugLabel: 'shellHome',
);
final _shellNavigatorCartKey = GlobalKey<NavigatorState>(
  debugLabel: 'shellCart',
);
final _shellNavigatorFavKey = GlobalKey<NavigatorState>(debugLabel: 'shellFav');
final _shellNavigatorProfileKey = GlobalKey<NavigatorState>(
  debugLabel: 'shellProfile',
);

class AppRouter {
  static final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/login', // Mặc định vào Login

    routes: [
      // 1. Màn hình Login (Full màn hình)
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),

      // 2. Nhánh Admin (Full màn hình)
      GoRoute(
        path: '/admin',
        builder: (context, state) => const AdminDashboardScreen(),
      ),

      // 3. Nhánh Client (CÓ THANH ĐIỀU HƯỚNG)
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithNavbar(navigationShell: navigationShell);
        },
        branches: [
          // Nhánh 1: Trang chủ
          StatefulShellBranch(
            navigatorKey: _shellNavigatorHomeKey,
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomeScreen(),
                routes: [
                  // Các màn hình con của Home (VD: Chi tiết sản phẩm)
                  // Nó sẽ che lấp cả thanh Navbar (nếu muốn) hoặc nằm trong Navbar tùy cấu hình
                  GoRoute(
                    path: 'detail/:id',
                    parentNavigatorKey:
                        _rootNavigatorKey, // Thêm dòng này nếu muốn che lấp Navbar khi vào chi tiết
                    builder: (context, state) {
                      final id = state.pathParameters['id'];
                      return Scaffold(
                        appBar: AppBar(title: Text("Chi tiết $id")),
                        body: Center(child: Text("Sản phẩm: $id")),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),

          // Nhánh 2: Giỏ hàng
          StatefulShellBranch(
            navigatorKey: _shellNavigatorCartKey,
            routes: [
              GoRoute(
                path: '/cart',
                builder: (context, state) => const CartScreen(),
              ),
            ],
          ),

          // Nhánh 3: Yêu thích
          StatefulShellBranch(
            navigatorKey: _shellNavigatorFavKey,
            routes: [
              GoRoute(
                path: '/favorite',
                builder: (context, state) => const FavoriteScreen(),
              ),
            ],
          ),

          // Nhánh 4: Hồ sơ
          StatefulShellBranch(
            navigatorKey: _shellNavigatorProfileKey,
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
