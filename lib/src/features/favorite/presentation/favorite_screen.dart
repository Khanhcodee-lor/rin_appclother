import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:rin/src/core/constants/app_build_texts.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/features/favorite/presentation/favorite_controller.dart';
import 'package:rin/src/features/home/presentation/widgets/product_card.dart'; // Import ProductCard

class FavoriteScreen extends ConsumerWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Lắng nghe danh sách yêu thích
    final favoriteProducts = ref.watch(favoriteControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: "My Favorites".h1Custom(size: 20.sp),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => context.push("/cart_push"),
            icon: const Icon(
              FontAwesomeIcons.bagShopping,
              color: AppColors.accentColor,
            ),
          ),
        ],
      ),
      // Nếu danh sách trống
      body: favoriteProducts.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 60.sp,
                    color: Colors.grey[300],
                  ),
                  SizedBox(height: 16.h),
                  "Chưa có sản phẩm yêu thích".h2Custom(
                    color: Colors.grey,
                    size: 16.sp,
                  ),
                ],
              ),
            )
          // Nếu có sản phẩm -> Hiện Grid
          : GridView.builder(
              padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 100.h),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                crossAxisSpacing: 15.w,
                mainAxisSpacing: 15.h,
              ),
              itemCount: favoriteProducts.length,
              itemBuilder: (context, index) {
                final product = favoriteProducts[index];
                return ProductCard(
                  product: product,
                  onTap: () => context.push(
                    '/home/detail/${product.id}',
                    extra: product,
                  ),
                );
              },
            ),
    );
  }
}
