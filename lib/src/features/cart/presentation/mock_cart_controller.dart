import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rin/src/features/cart/presentation/mock_cart_data.dart';

class MockCartController extends StateNotifier<List<MockCartItem>> {
  // Dùng StateNotifier để xử lý tăng giảm số lượng
  //Nạp danh sách giả vào bộ nhớ
  MockCartController() : super(mockCartItems);

  //Tăng giảm số lượng sản phẩm
  void addQuantity(String itemId, int change) {
    // lưu các sản phẩm vào state mới
    state = state.map((item) {
      if (item.id == itemId) {
        // check xem có phải sản phẩm cần tăng ko
        final newQuantity = item.quantity + change;
        return item.copyWith(quantity: newQuantity > 0 ? newQuantity : 1);
      }
      return item; // những sản phẩm không bị thay đổi
    }).toList();
  }

  // selec sanpham
  void toggleSelection(String itemId) {
    state = state.map((item) {
      if (item.id == itemId) {
        return item.copyWith(isSelected: !item.isSelected);
      }
      return item;
    }).toList();
  }

  // Xóa sp
  void removeItem(String itemId) {
    state = state.where((item) => item.id != itemId).toList();
  }
}

//map() trả về Iterable – có thể lặp, nhưng không phải List, và chỉ chạy khi được duyệt
final mockCartProvider =
    StateNotifierProvider<MockCartController, List<MockCartItem>>((ref) {
      return MockCartController();
    });
//MockCartItem là state UI sẽ lắng nghe
//MockCartController → class xử lý logic
