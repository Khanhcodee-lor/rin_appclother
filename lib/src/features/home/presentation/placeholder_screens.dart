import 'package:flutter/material.dart';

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

// colection Screen
class CollectionScreen extends StatelessWidget {
  const CollectionScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("Collection (Đang phát triển)")),
    );
  }
}

//Thanh toan
class PaymentScreen extends StatelessWidget {
  final double totalPrice;
  const PaymentScreen({super.key, required this.totalPrice});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("Thanh toán (Đang phát triển)")),
    );
  }
}
