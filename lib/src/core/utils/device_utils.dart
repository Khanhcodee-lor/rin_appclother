import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';

class DeviceUtils {
  static Future<bool> isLowEndDevice() async {
    if (!Platform.isAndroid) return false;

    final info = await DeviceInfoPlugin().androidInfo;
    final model = info.model.toLowerCase();
    final sdk = info.version.sdkInt;

    return model.contains('a20') ||
        model.contains('a10') ||
        sdk <= 29; // Android 10 trở xuống
  }
}
