import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// --- IMPORT CÁC MÀN HÌNH ---
import 'package:rin/src/features/admin/dashboard/admin_dashboard_screen.dart';
import 'package:rin/src/features/auth/presentation/auth_gate.dart';
import 'package:rin/src/features/auth/presentation/login_screen.dart';
import 'package:rin/src/features/auth/presentation/register_screen.dart';
import 'package:rin/src/features/auth/presentation/sign_in_screen.dart'; // [MỚI] Import màn hình đăng nhập
import 'package:rin/src/features/cart/presentation/cart_screen.dart';
import 'package:rin/src/features/collection/presentation/collection_screen.dart';
import 'package:rin/src/features/favorite/presentation/favorite_screen.dart';
import 'package:rin/src/features/home/presentation/home_screen.dart';
import 'package:rin/src/features/home/presentation/placeholder_screens.dart';
import 'package:rin/src/features/home/presentation/scaffold_with_navbar.dart';
import 'package:rin/src/features/products/domain/product_model.dart';
import 'package:rin/src/features/products/presentation/product_detail_screen.dart';
import 'package:rin/src/features/profile/presentation/profile_screen.dart';

// Keys quản lý Navigator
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
    initialLocation: '/',

    routes: [
      // 1. CỔNG CHÀO (Kiểm tra đăng nhập)
      // Nếu chưa đăng nhập -> AuthGate trả về LoginScreen (Màn hình Video)
      GoRoute(path: '/', builder: (context, state) => const AuthGate()),

      // 2. NHÓM AUTH
      // Màn hình Landing (Video nền)
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),

      // [MỚI] Form Đăng nhập (Từ Landing bấm Login -> vào đây)
      GoRoute(
        path: '/login_form',
        builder: (context, state) => const SignInScreen(),
      ),

      // Màn hình Đăng ký
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),

      // 3. ADMIN
      GoRoute(
        path: '/admin',
        builder: (context, state) => const AdminDashboardScreen(),
      ),

      // 4. CÁC MÀN HÌNH PHỤ (Full màn hình, che lấp Navbar)
      GoRoute(
        path: '/payment',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final double amount = (state.extra as double?) ?? 0.0;
          return PaymentScreen(totalPrice: amount);
        },
      ),
      GoRoute(
        path: '/cart_push',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const CartScreen(),
      ),

      // 5. APP CHÍNH (Có thanh Navbar bên dưới)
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
                  GoRoute(
                    path: 'detail/:id',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) {
                      final product = state.extra as ProductModel?;
                      final id = state.pathParameters['id'];
                      if (product == null) {
                        return Scaffold(
                          appBar: AppBar(),
                          body: Center(child: Text("Không tìm thấy SP: $id")),
                        );
                      }
                      return ProductDetailScreen(product: product);
                    },
                  ),
                ],
              ),
            ],
          ),

          // Nhánh 2: Bộ sưu tập
          StatefulShellBranch(
            navigatorKey: _shellNavigatorCartKey,
            routes: [
              GoRoute(
                path: '/colection',
                builder: (context, state) => const CollectionScreen(),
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
