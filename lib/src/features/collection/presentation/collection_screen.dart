import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:rin/src/core/constants/app_build_texts.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/features/collection/presentation/widgets/collection_product_grid.dart';
import 'package:rin/src/features/collection/presentation/widgets/filter_sort_buttons.dart';
import 'package:rin/src/features/collection/presentation/widgets/search_bar_collection.dart';

class CollectionScreen extends StatelessWidget {
  const CollectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: "All Collections".h1Custom(size: 20.sp),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {
              context.push("/cart_push");
            },
            icon: Icon(
              FontAwesomeIcons.bagShopping,
              color: AppColors.accentColor,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          const SearchBarCollection(),
          SizedBox(height: 8.h),
          const FilterSortButtons(),
          SizedBox(height: 8.h),

          Expanded(
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [const CollectionProductGrid()],
            ),
          ),
        ],
      ),
    );
  }
}

/*
Sliver Widget
Là các widget nâng cao dùng để xây dụng UI cuộn hoạt động bên trong CustomCrollView
  SliverFillRemaining = widget chiếm hết phần chiều cao còn dư của màn hình khi scroll
  SliverGrid là sliver widget dùng để hiển thị lưới (grid) cuộn bên trong CustomScrollView.
 */