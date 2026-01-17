import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:go_router/go_router.dart';
import '../../products/presentation/products_controller.dart';
import '../../products/domain/product_model.dart';
import '../../../core/constants/category_data.dart';

class EditProductScreen extends ConsumerStatefulWidget {
  final ProductModel product;
  const EditProductScreen({super.key, required this.product});

  @override
  ConsumerState<EditProductScreen> createState() => _EditProductScreenState();
}

class _EditProductScreenState extends ConsumerState<EditProductScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _priceController;
  late TextEditingController _originalPriceController;
  late TextEditingController _descController;
  late TextEditingController _colorController; // Controller cho ô nhập màu

  String? _selectedCategory;
  String? _selectedSubCategory;
  bool _isBanner = false;

  // Ảnh
  Uint8List? _newMainImageBytes;
  String _mainImageName = '';
  Uint8List? _newSizeGuideBytes;
  String _sizeGuideName = '';

  // Dữ liệu
  List<Map<String, TextEditingController>> _sizeRows = [];
  List<String> _colors = [];

  @override
  void initState() {
    super.initState();
    // 1. Điền dữ liệu cũ
    _nameController = TextEditingController(text: widget.product.name);
    _priceController = TextEditingController(
      text: widget.product.price.toStringAsFixed(0),
    );
    _originalPriceController = TextEditingController(
      text: widget.product.originalPrice != null
          ? widget.product.originalPrice!.toStringAsFixed(0)
          : '',
    );
    _descController = TextEditingController(text: widget.product.description);
    _colorController = TextEditingController();
    _isBanner = widget.product.isBanner;

    // Load màu cũ
    _colors = List.from(widget.product.colors);

    // Load Size cũ (Bỏ cột Suggestion)
    if (widget.product.sizeList.isNotEmpty) {
      for (var s in widget.product.sizeList) {
        _sizeRows.add({
          'size': TextEditingController(text: s.size),
          'stock': TextEditingController(text: s.stock.toString()),
        });
      }
    } else {
      _addSizeRow();
    }

    // Load Danh mục
    _selectedCategory = appCategories.containsKey(widget.product.category)
        ? widget.product.category
        : null;
    if (_selectedCategory != null &&
        appCategories[_selectedCategory]!.contains(
          widget.product.subCategory,
        )) {
      _selectedSubCategory = widget.product.subCategory;
    }
  }

  void _addSizeRow() {
    setState(
      () => _sizeRows.add({
        'size': TextEditingController(),
        'stock': TextEditingController(),
      }),
    );
  }

  void _removeSizeRow(int index) {
    if (_sizeRows.length > 1) {
      setState(() => _sizeRows.removeAt(index));
    }
  }

  void _addColor() {
    final text = _colorController.text.trim();
    if (text.isNotEmpty && !_colors.contains(text)) {
      setState(() {
        _colors.add(text);
        _colorController.clear();
      });
    }
  }

  Future<void> _pickImage({required bool isMainImage}) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      var f = await image.readAsBytes();
      setState(() {
        if (isMainImage) {
          _newMainImageBytes = f;
          _mainImageName = image.name;
        } else {
          _newSizeGuideBytes = f;
          _sizeGuideName = image.name;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(productsControllerProvider).isLoading;

    ref.listen(productsControllerProvider, (previous, next) {
      if (!next.isLoading && !next.hasError) {
        context.pop();
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Cập nhật thành công!')));
      }
    });

    return Scaffold(
      appBar: AppBar(title: Text("Sửa: ${widget.product.name}")),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 900),
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _buildImageDisplay(
                        label: "Ảnh sản phẩm",
                        newBytes: _newMainImageBytes,
                        oldUrl: widget.product.imageUrl,
                        onTap: () => _pickImage(isMainImage: true),
                      ),
                      const SizedBox(width: 20),
                      _buildImageDisplay(
                        label: "Ảnh bảng size",
                        newBytes: _newSizeGuideBytes,
                        oldUrl: widget.product.sizeGuideUrl,
                        onTap: () => _pickImage(isMainImage: false),
                        icon: Icons.table_chart,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: "Tên sản phẩm",
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => v!.isEmpty ? "Trống" : null,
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
                          validator: (v) => v!.isEmpty ? "Trống" : null,
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: TextFormField(
                          controller: _originalPriceController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: "Giá Gốc",
                            suffixText: "đ",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _selectedCategory,
                          decoration: const InputDecoration(
                            labelText: "Danh mục",
                            border: OutlineInputBorder(),
                          ),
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
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _selectedSubCategory,
                          decoration: const InputDecoration(
                            labelText: "Loại chi tiết",
                            border: OutlineInputBorder(),
                          ),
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
                        ),
                      ),
                    ],
                  ),

                  // --- MÀU SẮC ---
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
                            labelText: "Nhập màu",
                            border: OutlineInputBorder(),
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
                          (c) => Chip(
                            label: Text(c),
                            deleteIcon: const Icon(Icons.close, size: 18),
                            onDeleted: () => setState(() => _colors.remove(c)),
                          ),
                        )
                        .toList(),
                  ),

                  const Divider(height: 30),

                  // --- SIZE ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Quản lý Size",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: _addSizeRow,
                        icon: const Icon(Icons.add),
                        label: const Text("Thêm"),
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
                                labelText: "Size",
                                border: OutlineInputBorder(),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                              ),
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

                  TextFormField(
                    controller: _descController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: "Mô tả",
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
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                      ),
                      child: isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              "LƯU THAY ĐỔI",
                              style: TextStyle(fontSize: 18),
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

  Widget _buildImageDisplay({
    required String label,
    Uint8List? newBytes,
    required String oldUrl,
    required VoidCallback onTap,
    IconData icon = Icons.image,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 150,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(10),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: newBytes != null
                ? Image.memory(newBytes, fit: BoxFit.cover)
                : (oldUrl.isNotEmpty
                      ? Image.network(
                          oldUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              const Icon(Icons.broken_image),
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(icon, color: Colors.grey),
                            Text(
                              label,
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        )),
          ),
        ),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      List<ProductSize> finalSizeList = [];
      for (var row in _sizeRows) {
        finalSizeList.add(
          ProductSize(
            size: row['size']!.text,
            stock: int.tryParse(row['stock']!.text) ?? 0,
            suggestion: '', // Bỏ gợi ý
          ),
        );
      }

      ref
          .read(productsControllerProvider.notifier)
          .editProduct(
            id: widget.product.id,
            name: _nameController.text,
            price: double.tryParse(_priceController.text) ?? 0,
            originalPrice: double.tryParse(_originalPriceController.text),
            desc: _descController.text,
            category: _selectedCategory ?? 'Khác',
            subCategory: _selectedSubCategory ?? 'Khác',
            sizeList: finalSizeList,
            colors: _colors, // Cập nhật màu
            isBanner: _isBanner,
            createdAt: widget.product.createdAt ?? DateTime.now(),

            oldImageUrl: widget.product.imageUrl,
            newImageBytes: _newMainImageBytes,
            imageName: _mainImageName.isEmpty
                ? '${DateTime.now().millisecondsSinceEpoch}.jpg'
                : _mainImageName,

            oldSizeGuideUrl: widget.product.sizeGuideUrl,
            newSizeGuideBytes: _newSizeGuideBytes,
            currentImages: widget.product.images, // Giữ album ảnh cũ
          );
    }
  }
}
