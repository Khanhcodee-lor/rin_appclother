import 'package:flutter/material.dart';

// cart
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("Giỏ Hàng (Đang phát triển)")),
    );
  }
}

//// Màn hình Yêu thích/Thông báo tạm
class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("Yêu thích (Đang phát triển)")),
    );
  }
}

// Màn hình Hồ sơ tạm
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text("Hồ sơ (Đang phát triển)")));
  }
}

// chat
class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text("Chat (Đang phát triển)")));
  }
}
