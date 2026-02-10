import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:rin/src/core/constants/app_build_texts.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/features/favorite/presentation/favorite_controller.dart';
import 'package:rin/src/features/products/domain/product_model.dart';
import 'package:rin/src/shared/favorite_button.dart';

class BannerItem extends ConsumerWidget {
  final ProductModel product;

  const BannerItem({super.key, required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //Logic kiểm tra yêu thích (Đồng bộ với ProductCard)
    final isFavorite = ref
        .watch(favoriteControllerProvider)
        .any((p) => p.id == product.id);

    return GestureDetector(
      //Chuyển hướng sang chi tiết khi bấm vào banner
      onTap: () => context.push('/home/detail/${product.id}', extra: product),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFD8869B).withOpacity(0.2),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // LỚP 1: ẢNH NỀN
              Image.network(
                product.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: AppColors.accentColor,
                  child: const Center(
                    child: Icon(Icons.broken_image, color: Colors.white),
                  ),
                ),
              ),

              // LỚP 2: GRADIENT ĐEN MỜ
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.0),
                      Colors.black.withOpacity(0.6),
                    ],
                    stops: const [0.0, 0.6, 1.0],
                  ),
                ),
              ),

              // ICON TRÁI TIM (Góc trên phải)
              Positioned(
                top: 20.h,
                right: 20.w,
                child: FavoriteButton(
                  isFavorite: isFavorite,
                  backgroundColor: Colors.white.withOpacity(0.2),
                  onTap: () {
                    ref
                        .read(favoriteControllerProvider.notifier)
                        .toggleFavorite(product);
                  },
                ),
              ),

              // NỘI DUNG (Góc dưới trái)
              Positioned(
                bottom: 25.h,
                left: 20.w,
                right: 20.w,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.accentColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: "Rin".labelCustom(
                        color: AppColors.background,
                        size: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8.h),

                    product.name.h2Custom(
                      color: AppColors.background,
                      maxLines: 1,
                      size: 18.sp,
                      overflow: TextOverflow.ellipsis,
                      fontweight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          color: AppColors.textColor.withOpacity(0.3),
                          offset: const Offset(1, 1),
                          blurRadius: 0,
                        ),
                      ],
                    ),

                    SizedBox(height: 4.h),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        NumberFormat.currency(locale: 'vi_VN', symbol: 'đ')
                            .format(product.price)
                            .labelCustom(color: AppColors.extraColor),

                        Container(
                          width: 45.w,
                          height: 45.h,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.arrow_forward_rounded,
                            color: AppColors.accentColor,
                            size: 22.sp,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
