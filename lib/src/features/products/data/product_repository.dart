import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rin/src/features/products/domain/product_model.dart';

final productRepositoryProvider = Provider(
  (ref) => ProductRepository(FirebaseFirestore.instance),
);

class ProductRepository {
  final FirebaseFirestore _firestore;

  ProductRepository(this._firestore);

  // Lấy luồng dữ liệu sản phẩm
  Stream<List<ProductModel>> getProducts() {
    return _firestore.collection('products').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        // Fix lỗi id rỗng nếu có
        if (data['id'] == null || data['id'] == "") {
          data['id'] = doc.id;
        }
        return ProductModel.fromJson(data);
      }).toList();
    });
  }

  // --- SỬA HÀM ADD PRODUCT ---
  Future<void> addProduct(ProductModel product) async {
    // 1. Xin ID
    final docRef = _firestore.collection('products').doc();

    // 2. Gán ID vào Model
    final productWithId = product.copyWith(id: docRef.id);

    // 3. Chuyển sang Map (JSON)
    final Map<String, dynamic> data = productWithId.toJson();

    // 🔥 FIX LỖI ĐỎ: Ép buộc chuyển danh sách Size thành JSON
    if (productWithId.sizeList.isNotEmpty) {
      data['sizeList'] = productWithId.sizeList.map((e) => e.toJson()).toList();
    }

    // 4. Lưu
    await docRef.set(data);
  }

  // --- SỬA HÀM UPDATE PRODUCT ---
  Future<void> updateProduct(ProductModel product) async {
    // 1. Chuyển sang Map (JSON)
    final Map<String, dynamic> data = product.toJson();

    // 🔥 FIX LỖI ĐỎ: Ép buộc chuyển danh sách Size thành JSON
    if (product.sizeList.isNotEmpty) {
      data['sizeList'] = product.sizeList.map((e) => e.toJson()).toList();
    }

    // 2. Cập nhật
    await _firestore.collection('products').doc(product.id).update(data);
  }

  // Xóa sản phẩm
  Future<void> deleteProduct(String productId) async {
    await _firestore.collection('products').doc(productId).delete();
  }
}
