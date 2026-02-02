import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rin/src/core/constants/app_build_texts.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/features/products/domain/product_model.dart';

class ProductSelector extends StatefulWidget {
  final ProductModel product;
  final Function(int sizeIndex, int colorIndex) onChanged;

  const ProductSelector({
    super.key,
    required this.product,
    required this.onChanged,
  });

  @override
  State<ProductSelector> createState() => _ProductSelectorState();
}

class _ProductSelectorState extends State<ProductSelector> {
  int _selectedSizeIndex = -1;
  int _selectedColorIndex = -1;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    // Tính toán số lượng tồn kho hiển thị
    int currentStock = 0;
    if (product.sizeList.isEmpty) {
      currentStock = product.quantity;
    } else if (_selectedSizeIndex != -1) {
      currentStock = product.sizeList[_selectedSizeIndex].stock;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                "Kích thước (Size)".labelCustom(
                  size: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textColor,
                ),
                InkWell(
                  onTap: () {},
                  child: Padding(
                    // Thêm padding để vùng bấm rộng hơn một chút cho dễ ấn
                    padding: const EdgeInsets.all(4.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        "Bảng size".labelCustom(
                          size: 12,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.blueText,
                          color: AppColors.blueText,
                        ),

                        const Icon(
                          Icons.arrow_forward,
                          color: AppColors.blueText,
                          size: 14,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            "Còn lại: $currentStock".labelCustom(
              size: 12,
              fontWeight: FontWeight.normal,
              color: AppColors.textColor.withOpacity(0.4),
            ),
          ],
        ),
        SizedBox(height: 12.h),

        if (product.sizeList.isNotEmpty)
          Wrap(
            spacing: 12.w,
            runSpacing: 12.h,
            children: List.generate(product.sizeList.length, (index) {
              final sizeItem = product.sizeList[index];
              final isSelected = _selectedSizeIndex == index;
              final isOutOfStock = sizeItem.stock <= 0;

              return GestureDetector(
                onTap: isOutOfStock
                    ? null
                    : () {
                        setState(() => _selectedSizeIndex = index);
                        widget.onChanged(
                          _selectedSizeIndex,
                          _selectedColorIndex,
                        );
                      },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: EdgeInsets.symmetric(
                    horizontal: 18.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.secondary
                        : AppColors.background,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? Colors.black
                          : AppColors.textColor.withOpacity(0.4),
                    ),
                  ),
                  child: "${sizeItem.size} ${isOutOfStock ? '(Hết)' : ''}"
                      .bodyCustom(
                        color: isSelected
                            ? Colors.white
                            : (isOutOfStock ? Colors.grey : Colors.black87),
                        fontWeight: FontWeight.bold,
                        size: 10.sp,
                      ),
                ),
              );
            }),
          )
        else
          const Text(
            "Sản phẩm Freesize / Một kích cỡ",
            style: TextStyle(color: Colors.grey),
          ),

        SizedBox(height: 20.h),

        // --- CHỌN MÀU SẮC ---
        if (product.colors.isNotEmpty) ...[
          "Màu sắc".labelCustom(size: 16, fontWeight: FontWeight.bold),
          SizedBox(height: 12.h),
          Wrap(
            spacing: 10.w,
            runSpacing: 10.h,
            children: List.generate(product.colors.length, (index) {
              final colorName = product.colors[index];
              final isSelected = _selectedColorIndex == index;

              return GestureDetector(
                onTap: () {
                  setState(() => _selectedColorIndex = index);
                  widget.onChanged(_selectedSizeIndex, _selectedColorIndex);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: EdgeInsets.symmetric(
                    horizontal: 18.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.secondary
                        : AppColors.background,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? Colors.black
                          : AppColors.textColor.withOpacity(0.4),
                    ),
                  ),
                  child: colorName.bodyCustom(
                    color: isSelected
                        ? AppColors.background
                        : AppColors.secondary,
                    fontWeight: FontWeight.bold,
                    size: 10.sp,
                  ),
                ),
              );
            }),
          ),
          SizedBox(height: 20.h),
        ],
      ],
    );
  }
}
