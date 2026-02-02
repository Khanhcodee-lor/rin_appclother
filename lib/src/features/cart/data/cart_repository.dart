import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:rin/src/features/cart/domain/cart_model.dart';

class CartRepository {
  final SharedPreferences prefs;

  CartRepository(this.prefs);

  static const _cartKey = 'cart_data';

  // Hàm Đọc giỏ hàng từ máy lên
  List<CartItem> fetchCart() {
    // Lấy chuỗi JSON đã lưu
    final jsonString = prefs.getString(_cartKey);
    if (jsonString == null) return [];

    // Giải mã: String -> List<Map> -> List<CartItem>
    final List<dynamic> mapList = jsonDecode(jsonString);
    return mapList.map((e) => CartItem.fromJson(e)).toList();
  }

  // Hàm Lưu giỏ hàng xuống máy
  Future<void> saveCart(List<CartItem> cartList) async {
    // Mã hóa: List<CartItem> -> List<Map> -> String
    final jsonString = jsonEncode(cartList.map((e) => e.toJson()).toList());
    await prefs.setString(_cartKey, jsonString);
  }
}

// 2. Provider cho Repository (Cần setup override ở main.dart)
// Chúng ta tạo một provider chờ, sẽ được bơm giá trị thật ở main.dart
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError(); // Sẽ được override ở main
});

final cartRepositoryProvider = Provider<CartRepository>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return CartRepository(prefs);
});
