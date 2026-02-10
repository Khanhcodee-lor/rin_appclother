import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/features/collection/presentation/collection_controller.dart';
import 'package:rin/src/features/collection/presentation/widgets/build_product_item.dart';

class CollectionProductGrid extends ConsumerWidget {
  const CollectionProductGrid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(filteredProductsProvider);

    if (products.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.search_off,
                size: 50,
                color: AppColors.textColor.withOpacity(0.5),
              ),
              SizedBox(height: 10.h),
              const Text("Không tìm thấy sản phẩm nào"),
            ],
          ),
        ),
      );
    }

    return SliverPadding(
      padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 100.h),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate((context, index) {
          return BuildProductItem(product: products[index]);
        }, childCount: products.length),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.7,
          crossAxisSpacing: 15.w,
          mainAxisSpacing: 15.h,
        ),
      ),
    );
  }
}
