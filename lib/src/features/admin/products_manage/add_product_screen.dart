import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:go_router/go_router.dart';
import '../../products/presentation/products_controller.dart';
import '../../products/domain/product_model.dart';
import '../../../core/constants/category_data.dart'; // Đảm bảo bạn có file này

class AddProductScreen extends ConsumerStatefulWidget {
  const AddProductScreen({super.key});

  @override
  ConsumerState<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends ConsumerState<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers cho Text
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _originalPriceController = TextEditingController();
  final _descController = TextEditingController();

  // Controllers cho Màu
  final _colorController = TextEditingController();

  // Dropdown
  String? _selectedCategory;
  String? _selectedSubCategory;

  // Cờ hiệu
  bool _isBanner = false;

  // QUẢN LÝ ẢNH
  Uint8List? _mainImageBytes; // Ảnh chính (Bắt buộc)
  List<Uint8List> _extraImages = []; // Album ảnh phụ (Tùy chọn)
  Uint8List? _sizeGuideBytes; // Ảnh bảng size (Tùy chọn)

  // QUẢN LÝ MÀU SẮC
  final List<String> _colors = [];

  // QUẢN LÝ SIZE (Chỉ có Size và Stock)
  List<Map<String, TextEditingController>> _sizeRows = [];

  @override
  void initState() {
    super.initState();
    _addSizeRow(); // Mặc định có 1 dòng size
  }

  // --- LOGIC SIZE ---
  void _addSizeRow() {
    setState(() {
      _sizeRows.add({
        'size': TextEditingController(),
        'stock': TextEditingController(),
      });
    });
  }

  void _removeSizeRow(int index) {
    if (_sizeRows.length > 1) {
      setState(() => _sizeRows.removeAt(index));
    }
  }

  // --- LOGIC MÀU SẮC ---
  void _addColor() {
    final text = _colorController.text.trim();
    if (text.isNotEmpty && !_colors.contains(text)) {
      setState(() {
        _colors.add(text);
        _colorController.clear();
      });
    }
  }

  // --- LOGIC ẢNH ---
  Future<void> _pickSingleImage({required bool isMain}) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      var f = await image.readAsBytes();
      setState(() {
        if (isMain) {
          _mainImageBytes = f;
        } else {
          _sizeGuideBytes = f;
        }
      });
    }
  }

  Future<void> _pickMultiImages() async {
    final ImagePicker picker = ImagePicker();
    final List<XFile> images = await picker.pickMultiImage();
    if (images.isNotEmpty) {
      for (var img in images) {
        var f = await img.readAsBytes();
        setState(() {
          _extraImages.add(f);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(productsControllerProvider).isLoading;

    ref.listen(productsControllerProvider, (previous, next) {
      if (!next.isLoading && !next.hasError) {
        context.pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Đăng sản phẩm thành công!'),
            backgroundColor: Colors.green,
          ),
        );
      } else if (next is AsyncError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Lỗi: ${next.error}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text("Đăng Sản Phẩm")),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 800),
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- 1. ẢNH ĐẠI DIỆN & BẢNG SIZE ---
                  Row(
                    children: [
                      _buildImagePicker(
                        label: "Ảnh Đại Diện\n(Bắt buộc)",
                        bytes: _mainImageBytes,
                        onTap: () => _pickSingleImage(isMain: true),
                      ),
                      const SizedBox(width: 20),
                      _buildImagePicker(
                        label: "Ảnh Bảng Size\n(Tùy chọn)",
                        bytes: _sizeGuideBytes,
                        onTap: () => _pickSingleImage(isMain: false),
                        icon: Icons.table_chart,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // --- 2. ALBUM ẢNH CHI TIẾT ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Album ảnh chi tiết (${_extraImages.length} ảnh)",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextButton.icon(
                        onPressed: _pickMultiImages,
                        icon: const Icon(Icons.add_photo_alternate),
                        label: const Text("Chọn nhiều ảnh"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (_extraImages.isNotEmpty)
                    SizedBox(
                      height: 100,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _extraImages.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          return Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.memory(
                                  _extraImages[index],
                                  width: 100,
                                  height: 100,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                right: 0,
                                top: 0,
                                child: GestureDetector(
                                  onTap: () => setState(
                                    () => _extraImages.removeAt(index),
                                  ),
                                  child: Container(
                                    decoration: const BoxDecoration(
                                      color: Colors.black54,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.close,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    )
                  else
                    Container(
                      height: 60,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: Text(
                          "Chưa có ảnh chi tiết nào (Tùy chọn)",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ),

                  const SizedBox(height: 20),

                  // --- 3. THÔNG TIN CƠ BẢN ---
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: "Tên sản phẩm",
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => v!.isEmpty ? "Vui lòng nhập tên" : null,
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _priceController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: "Giá Bán",
                            suffixText: "đ",
                            border: OutlineInputBorder(),
                          ),
                          validator: (v) => v!.isEmpty ? "Nhập giá" : null,
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: TextFormField(
                          controller: _originalPriceController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: "Giá Gốc (Để gạch)",
                            suffixText: "đ",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // --- 4. DANH MỤC ---
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          decoration: const InputDecoration(
                            labelText: "Danh mục",
                            border: OutlineInputBorder(),
                          ),
                          value: _selectedCategory,
                          items: appCategories.keys
                              .map(
                                (e) =>
                                    DropdownMenuItem(value: e, child: Text(e)),
                              )
                              .toList(),
                          onChanged: (val) {
                            setState(() {
                              _selectedCategory = val;
                              _selectedSubCategory = null;
                            });
                          },
                          validator: (v) => v == null ? "Chọn danh mục" : null,
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          decoration: const InputDecoration(
                            labelText: "Loại chi tiết",
                            border: OutlineInputBorder(),
                          ),
                          value: _selectedSubCategory,
                          items: _selectedCategory == null
                              ? []
                              : appCategories[_selectedCategory]!
                                    .map(
                                      (e) => DropdownMenuItem(
                                        value: e,
                                        child: Text(e),
                                      ),
                                    )
                                    .toList(),
                          onChanged: (val) =>
                              setState(() => _selectedSubCategory = val),
                          validator: (v) => v == null ? "Chọn loại" : null,
                        ),
                      ),
                    ],
                  ),

                  // --- 5. MÀU SẮC (MỚI) ---
                  const SizedBox(height: 20),
                  const Text(
                    "Màu sắc",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _colorController,
                          decoration: const InputDecoration(
                            labelText: "Nhập màu (VD: Đen, Kem, Xanh...)",
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                          ),
                          onFieldSubmitted: (_) => _addColor(),
                        ),
                      ),
                      const SizedBox(width: 10),
                      IconButton.filled(
                        onPressed: _addColor,
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    children: _colors
                        .map(
                          (color) => Chip(
                            label: Text(color),
                            deleteIcon: const Icon(Icons.close, size: 18),
                            onDeleted: () =>
                                setState(() => _colors.remove(color)),
                          ),
                        )
                        .toList(),
                  ),

                  const Divider(height: 30),

                  // --- 6. QUẢN LÝ SIZE (RÚT GỌN) ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Quản lý Size & Kho",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: _addSizeRow,
                        icon: const Icon(Icons.add),
                        label: const Text("Thêm Size"),
                      ),
                    ],
                  ),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _sizeRows.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      return Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _sizeRows[index]['size'],
                              decoration: const InputDecoration(
                                labelText: "Size (S,M..)",
                                border: OutlineInputBorder(),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                              ),
                              validator: (v) => v!.isEmpty ? "!" : null,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextFormField(
                              controller: _sizeRows[index]['stock'],
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: "Số lượng",
                                border: OutlineInputBorder(),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                              ),
                              validator: (v) => v!.isEmpty ? "!" : null,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _removeSizeRow(index),
                          ),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 20),
                  SwitchListTile(
                    title: const Text("Đặt làm Banner?"),
                    value: _isBanner,
                    onChanged: (val) => setState(() => _isBanner = val),
                  ),
                  const SizedBox(height: 20),

                  // --- 7. MÔ TẢ & SUBMIT ---
                  TextFormField(
                    controller: _descController,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      labelText: "Mô tả sản phẩm",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : _submitForm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      child: isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              "ĐĂNG SẢN PHẨM",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImagePicker({
    required String label,
    Uint8List? bytes,
    required VoidCallback onTap,
    IconData icon = Icons.add_a_photo,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 150,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            border: Border.all(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(12),
          ),
          child: bytes != null
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.memory(bytes, fit: BoxFit.cover),
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icon, size: 40, color: Colors.grey),
                    const SizedBox(height: 8),
                    Text(
                      label,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  void _submitForm() {
    if (_mainImageBytes == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Thiếu ảnh đại diện!')));
      return;
    }
    if (_formKey.currentState!.validate()) {
      List<ProductSize> finalSizeList = [];
      for (var row in _sizeRows) {
        finalSizeList.add(
          ProductSize(
            size: row['size']!.text,
            stock: int.tryParse(row['stock']!.text) ?? 0,
            suggestion: '', // Rỗng vì đã bỏ gợi ý
          ),
        );
      }

      ref
          .read(productsControllerProvider.notifier)
          .addProductWithImage(
            name: _nameController.text,
            price: double.tryParse(_priceController.text) ?? 0,
            originalPrice: double.tryParse(_originalPriceController.text),
            desc: _descController.text,
            category: _selectedCategory!,
            subCategory: _selectedSubCategory!,
            sizeList: finalSizeList,
            colors: _colors, // Truyền màu
            isBanner: _isBanner,
            mainImageBytes: _mainImageBytes, // Ảnh chính
            extraImageBytes: _extraImages, // Album ảnh
            imageName: '${DateTime.now().millisecondsSinceEpoch}.jpg',
            sizeGuideBytes: _sizeGuideBytes,
          );
    }
  }
}
