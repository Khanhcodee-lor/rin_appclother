import 'package:flutter/material.dart';
import 'package:rin/src/features/auth/presentation/widgets/adaptive_background.dart';

class LoginBackground extends StatelessWidget {
  const LoginBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 1. Video hoặc Ảnh (Tự động thích ứng thiết bị yếu/mạnh)
        const Positioned.fill(child: AdaptiveBackground()),

        // 2. Lớp phủ Gradient (Để chữ trắng nổi bật trên mọi nền video)
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.3), // Trên cùng tối nhẹ
                  Colors.black.withOpacity(0.5), // Giữa
                  Colors.black.withOpacity(0.8), // Dưới cùng tối hẳn để rõ nút
                  Colors.black,
                ],
                stops: const [0.0, 0.4, 0.8, 1.0],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
