import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rin/src/features/cart/data/cart_repository.dart';
import 'package:rin/src/features/products/domain/product_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

// key để lưu trong SharedPrefenrences
const _favoriteKey = 'favorite_data';

class FavoriteController extends StateNotifier<List<ProductModel>> {
  final SharedPreferences prefs;

  FavoriteController(this.prefs) : super([]) {
    _loadFavorites();
  }

  // Lưu danh sách từ máy lên khi mở app
  void _loadFavorites() {
    final jsonString = prefs.getString(_favoriteKey);
    if (jsonString != null) {
      final List<dynamic> mapList = jsonDecode(
        jsonString,
      ); //Chuyển String JSON → object Dart
      state = mapList.map((e) => ProductModel.fromJson(e)).toList();
    }
  }

  // Lưu danh sách xuống máy
  Future<void> _saveFavorites() async {
    final jsonString = jsonEncode(state.map((e) => e.toJson()).toList());
    await prefs.setString(_favoriteKey, jsonString);
  }

  // Hàm thả tym
  void toggleFavorite(ProductModel product) {
    if (isFavorite(product.id)) {
      state = state.where((element) => element.id != product.id).toList();
    } else {
      state = [...state, product];
    }
    _saveFavorites();
  }

  // Kiểm tra
  bool isFavorite(String productId) {
    return state.any((item) => item.id == productId);
  }
}

// Provider
final favoriteControllerProvider =
    StateNotifierProvider<FavoriteController, List<ProductModel>>((ref) {
      // Lấy prefs từ provider chung (đã khai báo bên cart_repository.dart)
      final prefs = ref.watch(sharedPreferencesProvider);
      return FavoriteController(prefs);
    });
