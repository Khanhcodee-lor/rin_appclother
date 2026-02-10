import 'package:flutter/material.dart';
import 'package:rin/src/core/constants/app_assets.dart';
import 'package:video_player/video_player.dart';

class BackgroundVideo extends StatefulWidget {
  final double speed;
  const BackgroundVideo({super.key, this.speed = 1.6});

  @override
  State<BackgroundVideo> createState() => _BackgroundVideoState();
}

class _BackgroundVideoState extends State<BackgroundVideo> {
  late VideoPlayerController _controller;

  @override
  // Khởi tạo video
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(AppAssets.splashVideo)
      ..initialize().then((_) {
        if (!mounted) return;
        _controller.setVolume(0); // Tắt tiếng
        _controller.setLooping(true); // Lặp vô tận
        _controller.play(); // Tự động chạy
        _controller.setPlaybackSpeed(widget.speed); // Tốc độ
        setState(() {}); // Rebuild để hiện video
      });
  }

  //Giải phóng bộ nhớ
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_controller.value.isInitialized) {
      return Container(color: Colors.black);
    }

    // Dùng SizedBox.expand + FittedBox để video phủ kín màn hình (Cover)
    return SizedBox.expand(
      child: FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: _controller.value.size.width,
          height: _controller.value.size.height,
          child: VideoPlayer(_controller),
        ),
      ),
    );
  }
}
