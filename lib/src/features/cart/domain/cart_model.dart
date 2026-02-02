import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rin/src/features/products/domain/product_model.dart';

part 'cart_model.freezed.dart';
part 'cart_model.g.dart';

@freezed
class CartItem with _$CartItem {
  const CartItem._();

  const factory CartItem({
    required String id,
    required ProductModel product,
    required int quantity,
    String? selectedSize,
    String? selectedColor,
    String? imgUrl,
    @Default(true) bool isSelected,
  }) = _CartItem;

  factory CartItem.fromJson(Map<String, dynamic> json) =>
      _$CartItemFromJson(json);

  double get totalItemPrice => product.price * quantity;
}
