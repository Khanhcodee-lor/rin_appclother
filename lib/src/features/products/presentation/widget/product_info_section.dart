import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:rin/src/core/constants/app_build_texts.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/features/products/domain/product_model.dart';

class ProductInfoSection extends StatelessWidget {
  final ProductModel product;

  const ProductInfoSection({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // TÊN SẢN PHẨM
        product.name.h2Custom(
          size: 22,
          fontweight: FontWeight.bold,
          maxLines: 2,
        ),
        SizedBox(height: 10.h),

        // GIÁ & GIẢM GIÁ
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            NumberFormat.currency(locale: 'vi_VN', symbol: 'đ')
                .format(product.price)
                .bodyCustom(
                  size: 20.sp,
                  color: AppColors.accentColor,
                  fontWeight: FontWeight.bold,
                ),
            SizedBox(width: 8.w),
            if (product.discountPercent > 0) ...[
              Padding(
                padding: EdgeInsets.only(bottom: 4.h),
                child: NumberFormat.currency(locale: 'vi_VN', symbol: 'đ')
                    .format(product.originalPrice ?? 0)
                    .bodyCustom(
                      size: 14.sp,
                      color: AppColors.textColor,
                      decoration: TextDecoration.lineThrough,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              SizedBox(width: 8.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  borderRadius: BorderRadius.circular(4.r),
                  border: Border.all(color: Colors.red),
                ),
                child: Text(
                  "-${product.discountPercent}%",
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ],
        ),

        SizedBox(height: 20.h),
      ],
    );
  }
}
