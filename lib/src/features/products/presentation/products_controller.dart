import 'package:firebase_storage/firebase_storage.dart';
import 'package:rin/src/features/products/data/product_repository.dart';
import 'package:rin/src/features/products/domain/product_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'dart:typed_data';

part 'products_controller.g.dart';

@riverpod
Stream<List<ProductModel>> productsStream(ProductsStreamRef ref) {
  final repo = ref.watch(productRepositoryProvider);
  return repo.getProducts();
}

@riverpod
class ProductsController extends _$ProductsController {
  @override
  FutureOr<void> build() {}

  // 1. Hàm upload 1 ảnh
  Future<String> _uploadImage(Uint8List? fileBytes, String path) async {
    if (fileBytes == null) return '';
    try {
      final storageRef = FirebaseStorage.instance.ref().child(path);
      final uploadTask = await storageRef.putData(
        fileBytes,
        SettableMetadata(contentType: 'image/jpeg'),
      );
      return await uploadTask.ref.getDownloadURL();
    } catch (e) {
      print("Upload Error: $e");
      return '';
    }
  }

  // 2. Hàm upload danh sách ảnh (Album)
  Future<List<String>> _uploadListImages(
    List<Uint8List> files,
    String folderName,
  ) async {
    List<String> urls = [];
    for (var i = 0; i < files.length; i++) {
      // Đặt tên file có số thứ tự để không trùng
      String path = 'products/${folderName}_extra_$i';
      String url = await _uploadImage(files[i], path);
      if (url.isNotEmpty) {
        urls.add(url);
      }
    }
    return urls;
  }

  // HÀM THÊM SẢN PHẨM (NÂNG CẤP)

  Future<void> addProductWithImage({
    required String name,
    required double price,
    double? originalPrice,
    required String desc,
    required String category,
    required String subCategory,
    required List<ProductSize> sizeList,
    required List<String> colors,
    bool isBanner = false,

    required String imageName, // Dùng làm tên định danh cho folder ảnh
    // 1. Ảnh đại diện (Bắt buộc)
    required Uint8List? mainImageBytes,

    // 2. Album ảnh phụ (Có thể rỗng)
    required List<Uint8List> extraImageBytes,

    // 3. Ảnh bảng size (Tùy chọn)
    Uint8List? sizeGuideBytes,
  }) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      // A. Upload Ảnh chính
      String mainImageUrl = await _uploadImage(
        mainImageBytes,
        'products/$imageName',
      );

      // B. Upload Album ảnh phụ
      List<String> extraUrls = await _uploadListImages(
        extraImageBytes,
        imageName,
      );

      // C. Gộp thành danh sách images hoàn chỉnh [Ảnh chính, ...Ảnh phụ]
      // Để khi hiển thị Slider thì ảnh chính hiện đầu tiên
      List<String> allImages = [];
      if (mainImageUrl.isNotEmpty) {
        allImages.add(mainImageUrl);
      }
      allImages.addAll(extraUrls);

      // D. Upload Ảnh bảng size
      String sizeGuideUrl = '';
      if (sizeGuideBytes != null) {
        sizeGuideUrl = await _uploadImage(
          sizeGuideBytes,
          'products/${imageName}_size_guide',
        );
      }

      // E. Tính tổng tồn kho từ các size
      int calculatedTotalStock = sizeList.fold(
        0,
        (sum, item) => sum + item.stock,
      );

      final repo = ref.read(productRepositoryProvider);
      final newProduct = ProductModel(
        id: "",
        name: name,
        description: desc,
        price: price,
        originalPrice: originalPrice,
        imageUrl: mainImageUrl, // Ảnh đại diện
        images: allImages, // Album ảnh
        sizeGuideUrl: sizeGuideUrl, // Ảnh bảng size
        category: category,
        subCategory: subCategory,
        sizeList: sizeList,
        colors: colors,
        totalStock: calculatedTotalStock,
        isBanner: isBanner,
        createdAt: DateTime.now(),
        isRecommended: false,
      );

      await repo.addProduct(newProduct);
    });
  }

  // HÀM SỬA SẢN PHẨM (GIỮ NGUYÊN ALBUM CŨ)

  Future<void> editProduct({
    required String id,
    required String name,
    required double price,
    double? originalPrice,
    required String desc,
    required String category,
    required String subCategory,
    required List<ProductSize> sizeList,
    required List<String> colors,
    bool isBanner = false,
    required DateTime createdAt,

    required String imageName,

    // Ảnh chính (Có thể thay đổi)
    Uint8List? newImageBytes,
    required String oldImageUrl,

    // Danh sách ảnh cũ (Để không bị mất khi update)
    required List<String> currentImages,

    // Ảnh bảng size (Có thể thay đổi)
    Uint8List? newSizeGuideBytes,
    required String oldSizeGuideUrl,
  }) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      // 1. Xử lý ảnh chính
      String finalImageUrl = oldImageUrl;
      if (newImageBytes != null) {
        finalImageUrl = await _uploadImage(
          newImageBytes,
          'products/$imageName',
        );
      }

      // 2. Xử lý danh sách ảnh (Logic đơn giản: Nếu đổi ảnh chính thì cập nhật lại phần tử đầu tiên)
      // (Lưu ý: Logic sửa album phức tạp hơn, tạm thời ta giữ nguyên list cũ và chỉ update ảnh chính nếu có)
      List<String> finalImages = [...currentImages];
      if (newImageBytes != null && finalImages.isNotEmpty) {
        // Nếu có ảnh mới, thay thế ảnh đại diện cũ trong list (thường là phần tử đầu)
        // Hoặc an toàn nhất là xóa list cũ thay bằng list mới chứa ảnh đại diện mới
        // Ở đây mình chọn cách an toàn: Giữ nguyên các ảnh phụ, chỉ thay ảnh đầu
        if (finalImages.contains(oldImageUrl)) {
          final int index = finalImages.indexOf(oldImageUrl);
          finalImages[index] = finalImageUrl;
        } else {
          // Nếu không tìm thấy ảnh cũ, chèn ảnh mới vào đầu
          finalImages.insert(0, finalImageUrl);
        }
      } else if (newImageBytes != null && finalImages.isEmpty) {
        finalImages.add(finalImageUrl);
      }

      // 3. Xử lý ảnh bảng size
      String finalSizeGuideUrl = oldSizeGuideUrl;
      if (newSizeGuideBytes != null) {
        finalSizeGuideUrl = await _uploadImage(
          newSizeGuideBytes,
          'products/${imageName}_size_guide',
        );
      }

      int calculatedTotalStock = sizeList.fold(
        0,
        (sum, item) => sum + item.stock,
      );

      final updatedProduct = ProductModel(
        id: id,
        name: name,
        description: desc,
        price: price,
        originalPrice: originalPrice,
        imageUrl: finalImageUrl,
        images: finalImages, // <--- Quan trọng: Lưu lại danh sách ảnh
        sizeGuideUrl: finalSizeGuideUrl,
        category: category,
        subCategory: subCategory,
        sizeList: sizeList,
        colors: colors,
        totalStock: calculatedTotalStock,
        isBanner: isBanner,
        createdAt: createdAt,
        updatedAt: DateTime.now(),
      );

      await ref.read(productRepositoryProvider).updateProduct(updatedProduct);
    });
  }

  // 3. HÀM XÓA
  Future<void> deleteProduct(String productId) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(productRepositoryProvider).deleteProduct(productId);
    });
  }
}
