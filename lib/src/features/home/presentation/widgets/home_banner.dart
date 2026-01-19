import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:rin/src/core/constants/app_build_texts.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/features/home/presentation/widgets/banner_controller.dart';
import 'package:rin/src/features/products/domain/product_model.dart';
import 'package:rin/src/shared/favorite_button.dart';

class HomeBanner extends ConsumerStatefulWidget {
  final List<ProductModel> products;
  const HomeBanner({super.key, required this.products});

  @override
  ConsumerState<HomeBanner> createState() => _HomeBannerState();
}

class _HomeBannerState extends ConsumerState<HomeBanner> {
  final PageController _pageController = PageController(viewportFraction: 0.9);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(bannerProvider.notifier).init(widget.products.length);
    });
  }

  @override
  void didUpdateWidget(HomeBanner oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Khi dữ liệu thay đổi (từ 0 -> 3 sản phẩm), cập nhật lại Controller
    if (widget.products.length != oldWidget.products.length) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(bannerProvider.notifier).init(widget.products.length);
      });
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = ref.watch(bannerProvider);
    ref.listen<int>(bannerProvider, (previous, next) {
      if (_pageController.hasClients && next != _pageController.page?.round()) {
        _pageController.animateToPage(
          next,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeOutCubic,
        );
      }
    });

    if (widget.products.isEmpty) {
      return const SizedBox();
    }

    return Column(
      children: [
        SizedBox(
          height: 300.h,
          child: GestureDetector(
            // cham vao dung timer
            onPanDown: (_) => ref.read(bannerProvider.notifier).stopTimer(),
            // chay lai timer
            onPanCancel: () => ref.read(bannerProvider.notifier).startTimer(),
            onPanEnd: (_) => ref.read(bannerProvider.notifier).startTimer(),

            child: PageView.builder(
              controller: _pageController,
              itemCount: widget.products.length,
              onPageChanged: (index) {
                ref.read(bannerProvider.notifier).updateIndex(index);
              },
              itemBuilder: (context, index) {
                return _buildBannerItem(widget.products[index]);
              },
            ),
          ),
        ),
        SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ...List.generate(
              widget.products.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 3000),
                margin: EdgeInsets.symmetric(horizontal: 4.w),
                width: currentIndex == index ? 24 : 8,
                height: 6,
                decoration: BoxDecoration(
                  color: currentIndex == index
                      ? AppColors.accentColor
                      : AppColors.greyborder,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

Widget _buildBannerItem(ProductModel product) {
  return Container(
    margin: const EdgeInsets.symmetric(
      horizontal: 8,
    ), // Khoảng cách giữa các banner
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(30), // Bo góc lớn 30px giống mẫu
      boxShadow: [
        BoxShadow(
          color: const Color(
            0xFFD8869B,
          ).withOpacity(0.2), // Bóng màu hồng đất nhạt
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
              child: Center(
                child: Icon(Icons.broken_image, color: AppColors.accentColor),
              ),
            ),
          ),

          // LỚP 2: GRADIENT ĐEN MỜ (Từ dưới lên)
          // Giúp chữ trắng luôn đọc được dù ảnh nền màu gì
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.0),
                  Colors.black.withOpacity(0.6), // Đen mờ ở đáy
                ],
                stops: const [0.0, 0.6, 1.0],
              ),
            ),
          ),

          // LỚP 3: ICON TRÁI TIM (Góc trên phải - Giống mẫu)
          Positioned(
            top: 20.h,
            right: 20.w,
            child: FavoriteButton(isFavorite: true),
          ),

          // LỚP 4: NỘI DUNG (Góc dưới trái)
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
                    color: AppColors.accentColor, // Màu hồng chủ đạo
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: "Rin".labelCustom(
                    color: AppColors.background,
                    size: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 8.h),

                // Tên sản phẩm (Font Serif có chân cho sang)
                product.name.h2Custom(
                  color: AppColors.background,
                  maxLines: 1,
                  size: 18.sp,
                  overflow: TextOverflow.ellipsis,
                  fontweight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      color: AppColors.textColor.withOpacity(0.3),
                      offset: Offset(1, 1),
                      blurRadius: 0,
                    ),
                  ],
                ),

                SizedBox(height: 4.h),

                // Giá tiền & Nút Mua
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    NumberFormat.currency(locale: 'vi_VN', symbol: 'đ')
                        .format(product.price)
                        .labelCustom(color: AppColors.extraColor),

                    // Nút tròn "Shop Now"
                    Container(
                      width: 45.w,
                      height: 45.h,
                      decoration: BoxDecoration(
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
  );
}
