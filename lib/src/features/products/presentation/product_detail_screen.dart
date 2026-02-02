import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/features/cart/presentation/cart_controller.dart';
import 'package:rin/src/features/products/domain/product_model.dart';
import 'package:rin/src/features/products/presentation/widget/product_description.dart';
import 'package:rin/src/features/products/presentation/widget/product_image_gallery.dart';
import 'package:rin/src/features/products/presentation/widget/product_info_section.dart';
import 'package:rin/src/features/products/presentation/widget/product_selector.dart';

class ProductDetailScreen extends ConsumerStatefulWidget {
  final ProductModel product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  ConsumerState<ProductDetailScreen> createState() =>
      _ProductDetailScreenState();
}

class _ProductDetailScreenState extends ConsumerState<ProductDetailScreen> {
  // Biến để hứng dữ liệu từ widget con truyền lên
  int _selectedSizeIndex = -1;
  int _selectedColorIndex = -1;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 1. ẢNH TO + LIST ẢNH
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 0.5.sh,
            child: ProductImageGallery(
              initialImage: product.imageUrl,
              allImages: [product.imageUrl, ...product.images].toSet().toList(),
            ),
          ),

          // 2. HEADER
          Positioned(
            top: 50.h,
            left: 20.w,
            right: 20.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildCircleButton(
                  icon: Icons.arrow_back,
                  onTap: () => context.pop(),
                ),
                _buildCircleButton(
                  icon: FontAwesomeIcons.bagShopping,
                  onTap: () {
                    context.push("/cart_push");
                  },
                ),
              ],
            ),
          ),

          // 3. KHUNG THÔNG TIN CHÍNH
          Positioned.fill(
            top: 0.45.sh,
            child: Container(
              padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(36.r)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 20,
                    offset: Offset(0, -5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  SizedBox(height: 16.h),
                  // Handle bar
                  Center(
                    child: Container(
                      width: 40.w,
                      height: 4.h,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  SizedBox(height: 24.h),

                  // NỘI DUNG CUỘN
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: EdgeInsets.only(bottom: 20.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Widget Thông tin (Tên, Giá, Mô tả)
                          ProductInfoSection(product: product),

                          SizedBox(height: 8.h),

                          // Widget Chọn Size & Màu
                          ProductSelector(
                            product: product,
                            onChanged: (sizeIndex, colorIndex) {
                              setState(() {
                                _selectedSizeIndex = sizeIndex;
                                _selectedColorIndex = colorIndex;
                              });
                            },
                          ),

                          SizedBox(height: 8.h),
                          ProductDescription(product: product),
                        ],
                      ),
                    ),
                  ),

                  // THANH NÚT BẤM CỐ ĐỊNH
                  Padding(
                    padding: EdgeInsets.only(
                      top: 10.h,
                      bottom: bottomPadding + 10.h,
                    ),
                    child: SizedBox(
                      height: 56.h,
                      child: Row(
                        children: [
                          _buildChatButton(context),
                          SizedBox(width: 12.w),
                          Expanded(child: _buildAddToCartButton(context)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- CÁC NÚT BẤM (Đã tách hàm cho gọn) ---

  Widget _buildChatButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Tính năng Chat đang phát triển")),
        );
      },
      child: Container(
        width: 56.h,
        height: 56.h,
        decoration: BoxDecoration(
          color: Colors.green.shade50,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.green),
        ),
        child: const Icon(
          FontAwesomeIcons.solidMessage,
          color: AppColors.accentColor,
        ),
      ),
    );
  }

  Widget _buildAddToCartButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () => _handleAddToCart(context),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.accentColor,
        minimumSize: Size(double.infinity, 56.h),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 0,
        padding: EdgeInsets.zero,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.shopping_bag, color: Colors.white),
          SizedBox(width: 8.w),
          const Text(
            "Thêm Vào Giỏ",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // widget. là cầu nối để state truy cập dữ liệu vào widget
  //Khi ở trong State và muốn truy cập dữ liệu được truyền vào
  //StatefulWidget → phải dùng widget.
  void _handleAddToCart(BuildContext context) {
    if (widget.product.sizeList.isNotEmpty && _selectedSizeIndex == -1) {
      _showError("Vui lòng chọn Size/Màu sắc!");
      return;
    }
    if (widget.product.colors.isNotEmpty && _selectedColorIndex == -1) {
      _showError("Vui lòng chọn Màu sắc!");
      return;
    }
    final selectedSize = widget.product.sizeList.isNotEmpty
        ? widget.product.sizeList[_selectedSizeIndex].size
        : null;

    final selectedColor = widget.product.colors.isNotEmpty
        ? widget.product.colors[_selectedColorIndex]
        : null;

    ref
        .read(cartControllerProvider.notifier)
        .addToCart(
          product: widget.product,
          size: selectedSize,
          color: selectedColor,
          quantity: 1,
        );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Đã thêm vào giỏ hàng thành công!"),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.red));
  }

  Widget _buildCircleButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(icon, color: AppColors.accentColor, size: 22.sp),
      ),
    );
  }
}
