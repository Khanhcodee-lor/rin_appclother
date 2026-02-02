import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

class StringToDoubleConverter implements JsonConverter<double, dynamic> {
  const StringToDoubleConverter();
  @override
  double fromJson(dynamic json) {
    if (json is num) return json.toDouble();
    if (json is String) return double.tryParse(json) ?? 0.0;
    return 0.0;
  }

  @override
  dynamic toJson(double object) => object;
}

// 1. Class quản lý từng Size riêng biệt
@freezed
class ProductSize with _$ProductSize {
  const factory ProductSize({
    required String size, // Tên size: S, M, L, 29, 30...
    required int stock, // Tồn kho của riêng size này
    @Default('') String suggestion, // Gợi ý: "1m70, 60kg"
  }) = _ProductSize;

  factory ProductSize.fromJson(Map<String, dynamic> json) =>
      _$ProductSizeFromJson(json);
}

// 2. Class Sản phẩm chính (Đã nâng cấp)
@freezed
class ProductModel with _$ProductModel {
  const ProductModel._();
  const factory ProductModel({
    required String id,
    required String name,
    required String description,

    @Default(0) int quantity,
    // giá bán
    @StringToDoubleConverter() required double price,

    // giá gốc
    @StringToDoubleConverter() double? originalPrice,

    // ảnh chính
    @Default('') String imageUrl,
    // ảnh list sp
    @Default([]) List<String> images,

    @Default('active') String status, // active/inactive
    // --- CÁC TRƯỜNG MỚI CHO PHÂN LOẠI ---
    @Default('Khác') String category, // Cấp 1: Áo, Quần...
    @Default('Khác') String subCategory, // Cấp 2: Áo Polo, Quần Jean...
    // color
    @Default([]) List<String> colors,

    // --- CÁC TRƯỜNG MỚI CHO SIZE & TỒN KHO ---
    @Default([]) List<ProductSize> sizeList, // Danh sách các size
    @Default(0) int totalStock, // Tổng tồn kho (Sẽ tự cộng dồn từ sizeList)
    // image size
    @Default('') String sizeGuideUrl,
    // Sản phẩm đưa lên banner
    @Default(false) bool isBanner,
    // Sản phẩm có hot hay không
    @Default(false) bool isRecommended,

    // time
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  int get actualStock {
    // Nếu không có size -> Lấy số lượng chung
    if (sizeList.isEmpty) return quantity;

    // Nếu có size -> Cộng tổng cột 'stock' của các size lại
    return sizeList.fold(0, (sum, item) => sum + item.stock);
  }

  // hàm tính discount
  int get discountPercent {
    if (originalPrice == null || originalPrice! <= 0) return 0;
    if (price >= originalPrice!) return 0;
    final percent = ((originalPrice! - price) / originalPrice!) * 100;
    return percent.round();
  }
}
