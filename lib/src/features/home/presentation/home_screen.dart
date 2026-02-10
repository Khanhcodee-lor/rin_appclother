import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rin/src/core/constants/app_build_texts.dart';
import 'package:rin/src/features/home/presentation/widgets/home_banner.dart';
import 'package:rin/src/features/home/presentation/widgets/home_category_fillter.dart';
import 'package:rin/src/features/home/presentation/widgets/home_header.dart';
import 'package:rin/src/features/home/presentation/widgets/home_search_bar.dart';
import 'package:rin/src/features/home/presentation/widgets/popular_products.dart';
import 'package:rin/src/features/products/presentation/products_controller.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsAsync = ref.watch(productsStreamProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.h),
                child: HomeHeader(),
              ),
              SizedBox(height: 20.h),
              HomeSearchBar(),
              SizedBox(height: 30.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.h),
                child: HomeBanner(products: productsAsync.value ?? []),
              ),
              SizedBox(height: 20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.h),
                child: "Popular Collection".h1Custom(size: 22),
              ),
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.h),
                child: HomeCategoryFilter(),
              ),
              PopularProducts(),
            ],
          ),
        ),
      ),
    );
  }
}
