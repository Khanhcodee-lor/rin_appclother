import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:rin/src/core/constants/app_build_texts.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/features/cart/domain/cart_model.dart';

class CartItemWidget extends StatefulWidget {
  final CartItem item;
  final VoidCallback onSelect;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onDelete;

  const CartItemWidget({
    super.key,
    required this.item,
    required this.onIncrease,
    required this.onDecrease,
    required this.onSelect,
    required this.onDelete,
  });

  @override
  State<CartItemWidget> createState() => _CartItemWidgetState();
}

class _CartItemWidgetState extends State<CartItemWidget> {
  bool _showDelete = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final product = item.product;

    final isSelected = widget.item.isSelected;
    final bgColor = isSelected ? AppColors.extraColor : AppColors.background;

    return GestureDetector(
      onTap: () {
        if (_showDelete) {
          setState(() {
            _showDelete = false;
          });
        } else {
          widget.onSelect();
        }
      },
      onLongPress: () {
        setState(() {
          _showDelete = true;
        });
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 20.h),
        padding: EdgeInsets.all(12.w),
        height: 110.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          color: bgColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            // --- 1. ẢNH SẢN PHẨM ---
            ClipRRect(
              borderRadius: BorderRadius.circular(15.r),
              child: Container(
                width: 90.w,
                height: double.infinity,
                color: AppColors.greyborder,
                child: Image.network(
                  product.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
                ),
              ),
            ),
            SizedBox(width: 15.w),

            // --- 2. THÔNG TIN SẢN PHẨM ---
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  product.name.h2Custom(
                    size: 13.sp,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    fontweight: FontWeight.w600,
                    color: AppColors.textColor,
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      "Size : ${item.selectedSize}".labelCustom(size: 10.sp),
                      SizedBox(width: 4.w),
                      "| Color : ${item.selectedColor}".labelCustom(
                        size: 10.sp,
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  NumberFormat.currency(locale: 'vi_VN', symbol: '₫')
                      .format(product.price)
                      .labelCustom(
                        size: 12.sp,
                        color: AppColors.accentColor,
                        fontWeight: FontWeight.bold,
                      ),
                ],
              ),
            ),

            // --- 3. CỘT PHẢI (Thùng rác hoặc Bộ đếm) ---
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _showDelete
                  ? _buildDeleteButton() // Hiện thùng rác
                  : _buildCounter(), // Hiện bộ đếm
            ),
          ],
        ),
      ),
    );
  }

  // --- Widget con: Bộ đếm ---
  Widget _buildCounter() {
    return Container(
      key: const ValueKey('counter'),
      width: 30.w,
      decoration: BoxDecoration(
        color: AppColors.textColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: widget.onIncrease,
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(vertical: 8.h),
              child: Icon(
                FontAwesomeIcons.plus,
                color: AppColors.accentColor,
                size: 16.sp,
              ),
            ),
          ),
          "${widget.item.quantity}".labelCustom(
            size: 12.sp,
            color: AppColors.accentColor,
          ),
          InkWell(
            onTap: widget.onDecrease,
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(vertical: 8.h),
              child: Icon(
                FontAwesomeIcons.minus,
                color: AppColors.accentColor,
                size: 16.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- Widget con: Thùng rác ---
  Widget _buildDeleteButton() {
    return GestureDetector(
      key: const ValueKey('delete'),
      onTap: widget.onDelete,
      child: Container(
        width: 30.w,
        height: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.accentColor,
          borderRadius: BorderRadius.circular(20.r),
        ),
        alignment: Alignment.center,
        child: Icon(
          FontAwesomeIcons.trashCan,
          color: Colors.white,
          size: 18.sp,
        ),
      ),
    );
  }
}
