import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rin/src/core/constants/app_build_texts.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/features/products/domain/product_model.dart';

class ProductDescription extends StatelessWidget {
  final ProductModel product;

  const ProductDescription({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        "Mô tả".labelCustom(size: 16.sp, fontWeight: FontWeight.bold),
        SizedBox(height: 8.h),
        (product.description.isEmpty
                ? "Chưa có mô tả cho sản phẩm này."
                : product.description)
            .bodyCustom(size: 14.sp, color: AppColors.textColor),
      ],
    );
  }
}
