import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/core/utils/app_dialog.dart';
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
  // Nhận dữ liệu từ widget con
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
          /// 1. IMAGE GALLERY
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 0.5.sh,
            child: ProductImageGallery(
              initialImage: product.imageUrl,
              allImages: {product.imageUrl, ...product.images}.toList(),
            ),
          ),

          /// 2. HEADER
          Positioned(
            top: 50.h,
            left: 20.w,
            right: 20.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildCircleButton(icon: Icons.arrow_back, onTap: context.pop),
                _buildCircleButton(
                  icon: FontAwesomeIcons.bagShopping,
                  onTap: () => context.push('/cart_push'),
                ),
              ],
            ),
          ),

          /// 3. MAIN CONTENT
          Positioned.fill(
            top: 0.45.sh,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(36.r)),
                boxShadow: const [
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

                  /// Handle bar
                  Container(
                    width: 40.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),

                  SizedBox(height: 24.h),

                  /// Scroll content
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: EdgeInsets.only(bottom: 20.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ProductInfoSection(product: product),
                          SizedBox(height: 8.h),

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

                  /// Bottom buttons
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: bottomPadding + 10.h,
                      top: 10.h,
                    ),
                    child: SizedBox(
                      height: 56.h,
                      child: Row(
                        children: [
                          _buildChatButton(context),
                          SizedBox(width: 12.w),
                          Expanded(child: _buildAddToCartButton()),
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

  // ================== ADD TO CART ==================

  void _addToCart() {
    final product = widget.product;

    // Check size
    if (product.sizeList.isNotEmpty && _selectedSizeIndex == -1) {
      AppDialog.showError(
        context,
        "Chưa chọn Size",
        "Vui lòng chọn kích thước phù hợp trước khi thêm vào giỏ.",
      );
      return;
    }

    // Check color
    if (product.colors.isNotEmpty && _selectedColorIndex == -1) {
      AppDialog.showError(
        context,
        "Chưa chọn Màu",
        "Vui lòng chọn màu sắc bạn thích trước khi thêm vào giỏ.",
      );
      return;
    }

    final String? sizeToAdd = product.sizeList.isNotEmpty
        ? product.sizeList[_selectedSizeIndex].size
        : null;

    final String? colorToAdd = product.colors.isNotEmpty
        ? product.colors[_selectedColorIndex]
        : null;

    ref
        .read(cartControllerProvider.notifier)
        .addToCart(
          product: product,
          size: sizeToAdd,
          color: colorToAdd,
          quantity: 1,
        );

    AppDialog.showSuccess(
      context,
      "Đã thêm vào giỏ!",
      "Sản phẩm đã nằm trong giỏ hàng. Bạn có muốn xem giỏ hàng ngay không?",
      onPressed: () => context.push('/cart_push'),
    );
  }

  // ================== UI COMPONENTS ==================

  Widget _buildChatButton(BuildContext context) {
    return GestureDetector(
      onTap: () {},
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

  Widget _buildAddToCartButton() {
    return ElevatedButton(
      onPressed: _addToCart,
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
        child: Icon(icon, size: 22.sp, color: AppColors.accentColor),
      ),
    );
  }
}
