import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:rin/src/core/constants/app_assets.dart';
import 'package:rin/src/core/utils/device_utils.dart';
import 'package:rin/src/features/auth/presentation/background_video.dart';

class AdaptiveBackground extends StatelessWidget {
  const AdaptiveBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: DeviceUtils.isLowEndDevice(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Container(color: Colors.black);
        }
        final isLowEnd = snapshot.data!;
        return isLowEnd
            ? Image.asset(AppAssets.splashImage, fit: BoxFit.cover)
            : const BackgroundVideo();
      },
    );
  }
}
