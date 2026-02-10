import 'package:flutter/material.dart';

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
