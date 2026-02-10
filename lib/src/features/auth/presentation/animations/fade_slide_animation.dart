import 'dart:async';
import 'package:flutter/material.dart';

class FadeSlideAnimation extends StatefulWidget {
  final Widget child;
  final double delay; // Thời gian trễ (tính bằng giây)
  final Offset beginOffset;
  final Duration duration;

  const FadeSlideAnimation({
    super.key,
    required this.child,
    this.delay = 0, // Mặc định hiện ngay lập tức
    this.beginOffset = const Offset(
      0,
      0.5,
    ), // Mặc định trượt từ dưới lên một chút
    this.duration = const Duration(milliseconds: 800),
  });

  @override
  State<FadeSlideAnimation> createState() => _FadeSlideAnimationState();
}

class _FadeSlideAnimationState extends State<FadeSlideAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    // 1. Khởi tạo Controller
    _controller = AnimationController(vsync: this, duration: widget.duration);

    // 2. Định nghĩa hiệu ứng Fade (Mờ -> Rõ)
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    // 3. Định nghĩa hiệu ứng Slide (Trượt từ beginOffset -> 0)
    _slideAnimation = Tween<Offset>(begin: widget.beginOffset, end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: Curves
                .easeOutCubic, // Dùng easeOutCubic cho cảm giác trượt mượt hơn
          ),
        );

    // 4. Logic Xử lý Delay
    if (widget.delay == 0) {
      _controller.forward();
    } else {
      // Chờ x giây rồi mới chạy animation
      _timer = Timer(Duration(milliseconds: (widget.delay * 1000).toInt()), () {
        if (mounted) {
          _controller.forward();
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel(); // Hủy timer nếu widget bị tắt ngang xương
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(opacity: _fadeAnimation, child: widget.child),
    );
  }
}
