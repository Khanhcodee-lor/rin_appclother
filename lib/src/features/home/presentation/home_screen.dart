import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rin/src/features/home/presentation/widgets/home_banner.dart';
import 'package:rin/src/features/home/presentation/widgets/home_header.dart';
import 'package:rin/src/features/home/presentation/widgets/home_search_bar.dart';
import 'package:rin/src/features/products/presentation/products_controller.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsAsync = ref.watch(productsStreamProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              // --- HEADER ---
              HomeHeader(),
              SizedBox(height: 20.h),

              // HomeSearchBar(),
              // SizedBox(height: 20.h),
              // --- BANNER ---
              productsAsync.when(
                data: (products) {
                  if (products.isEmpty) {
                    return const SizedBox(); // Không có hàng thì ẩn banner
                  }
                  // Logic: Lấy tối đa 3 sản phẩm đầu tiên
                  final newestProducts = products.take(3).toList();

                  // Truyền danh sách 3 sp này vào Widget Banner
                  return HomeBanner(products: newestProducts);
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (err, stack) =>
                    const SizedBox(), // Lỗi thì ẩn banner đi cho đẹp
              ),

              // --- CATEGORY (danh mục) ---

              // ---POPULAR(List sản phẩm phổ biến)---
            ],
          ),
        ),
      ),
    );
  }
}
