import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rin/firebase_options.dart';
import 'package:rin/src/app.dart';
import 'package:rin/src/features/cart/data/cart_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  // Đảm bảo các binding của Flutter được khởi tạo trước khi gọi code bất đồng bộ
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  // Khởi tạo Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    ProviderScope(
      // 2. Bơm biến prefs vào hệ thống Provider
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      child: const MyApp(),
    ),
  );
}
