import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/features/home/presentation/widgets/banner_controller.dart';
import 'package:rin/src/features/home/presentation/widgets/banner_item.dart';
import 'package:rin/src/features/products/domain/product_model.dart';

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

    // Lắng nghe thay đổi index để cuộn PageView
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
            // Dừng timer khi chạm vào banner
            onPanDown: (_) => ref.read(bannerProvider.notifier).stopTimer(),
            // Chạy lại timer khi thả tay ra
            onPanCancel: () => ref.read(bannerProvider.notifier).startTimer(),
            onPanEnd: (_) => ref.read(bannerProvider.notifier).startTimer(),

            child: PageView.builder(
              controller: _pageController,
              itemCount: widget.products.length,
              onPageChanged: (index) {
                ref.read(bannerProvider.notifier).updateIndex(index);
              },
              itemBuilder: (context, index) {
                // 👇 GỌI WIDGET ĐÃ TÁCH FILE
                return BannerItem(product: widget.products[index]);
              },
            ),
          ),
        ),
        const SizedBox(height: 15),

        // Dấu chấm chỉ số trang (Indicator)
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ...List.generate(
              widget.products.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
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
