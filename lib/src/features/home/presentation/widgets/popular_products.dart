import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rin/src/features/products/presentation/products_controller.dart';
import 'product_card.dart';

// Import file bộ lọc vừa sửa
import 'home_category_fillter.dart';

class PopularProducts extends ConsumerWidget {
  const PopularProducts({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsAsync = ref.watch(productsStreamProvider);

    // Lắng nghe cái "Cầu nối" xem đang lọc cái gì
    final selectedCategory = ref.watch(selectedCategoryProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Tiêu đề
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween),
        ),

        SizedBox(height: 15.h),

        // --- NHÚNG BỘ LỌC CỦA BẠN VÀO ĐÂY ---
        SizedBox(height: 15.h),

        // --- LƯỚI SẢN PHẨM ---
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: productsAsync.when(
            data: (products) {
              // LOGIC LỌC
              final filteredProducts = selectedCategory == 'All'
                  ? products
                  : products
                        .where((p) => p.category == selectedCategory)
                        .toList();

              if (filteredProducts.isEmpty) {
                return Container(
                  height: 200,
                  alignment: Alignment.center,
                  child: const Text("Chưa có sản phẩm nào thuộc mục này"),
                );
              }

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredProducts.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.65, // Chỉnh tỷ lệ để thẻ không bị lùn
                  crossAxisSpacing: 15.w,
                  mainAxisSpacing: 15.h,
                ),
                itemBuilder: (context, index) {
                  final product = filteredProducts[index];
                  return ProductCard(
                    product: filteredProducts[index],
                    onTap: () {
                      context.push(
                        '/home/detail/${product.id}',
                        extra: product,
                      );
                    },
                  );
                },
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, stack) => Center(child: Text('Lỗi: $err')),
          ),
        ),
        SizedBox(height: 50.h),
      ],
    );
  }
}
