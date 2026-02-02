import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rin/src/features/cart/data/cart_repository.dart'; // Import Repository
import 'package:rin/src/features/cart/domain/cart_model.dart';
import 'package:rin/src/features/products/domain/product_model.dart';

class CartController extends StateNotifier<List<CartItem>> {
  final CartRepository repository;

  // Constructor: Nhận Repository và tự động load dữ liệu cũ lên
  CartController(this.repository) : super([]) {
    _loadCart();
  }

  void _loadCart() {
    state = repository.fetchCart();
  }

  // Hàm thêm vào giỏ (Sửa lại: thêm xong thì lưu ngay)
  void addToCart({
    required ProductModel product,
    String? size,
    String? color,
    int quantity = 1,
  }) {
    final index = state.indexWhere(
      (item) =>
          item.product.id == product.id &&
          item.selectedSize == size &&
          item.selectedColor == color,
    );

    if (index != -1) {
      final oldItem = state[index];
      final newItem = oldItem.copyWith(quantity: oldItem.quantity + quantity);
      state = [
        ...state.sublist(0, index),
        newItem,
        ...state.sublist(index + 1),
      ];
    } else {
      final newItem = CartItem(
        id: DateTime.now().toString(),
        product: product,
        quantity: quantity,
        selectedSize: size,
        selectedColor: color,
      );
      state = [newItem, ...state];
    }
    // LƯU XUỐNG MÁY
    repository.saveCart(state);
  }

  void removeFromCart(String itemId) {
    state = state.where((item) => item.id != itemId).toList();
    repository.saveCart(state); // Lưu
  }

  void updateQuantity(String itemId, int change) {
    state = state.map((item) {
      if (item.id == itemId) {
        final newQuantity = item.quantity + change;
        return item.copyWith(quantity: newQuantity > 0 ? newQuantity : 1);
      }
      return item;
    }).toList();
    repository.saveCart(state); // Lưu
  }

  void clearCart() {
    state = [];
    repository.saveCart(state); // Lưu
  }

  void toggleSelection(String itemId) {
    state = state.map((item) {
      if (item.id == itemId) {
        return item.copyWith(isSelected: !item.isSelected);
      }
      return item;
    }).toList();
  }
}

// Cập nhật Provider chính
final cartControllerProvider =
    StateNotifierProvider<CartController, List<CartItem>>((ref) {
      // Lấy repository từ provider
      final repo = ref.watch(cartRepositoryProvider);
      return CartController(repo);
    });

// Giữ nguyên các provider tính toán khác (count, total price...)
final cartItemCountProvider = Provider<int>((ref) {
  final cartList = ref.watch(cartControllerProvider);
  return cartList.fold(0, (sum, item) => sum + item.quantity);
});

final cartTotalPriceProvider = Provider<double>((ref) {
  final cartList = ref.watch(cartControllerProvider);
  return cartList.fold(0, (sum, item) => sum + item.totalItemPrice);
});
