import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rin/src/core/constants/app_build_texts.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/features/collection/domain/filter_models.dart';
import 'package:rin/src/features/collection/presentation/collection_controller.dart';

class SortDialog extends ConsumerWidget {
  const SortDialog({super.key});

  // Helper static: Để lấy tên hiển thị (Gọi từ bên ngoài được)
  static String getSortName(SortOption option) {
    switch (option) {
      case SortOption.newest:
        return "Mới nhất";
      case SortOption.priceLowToHigh:
        return "Giá tăng dần";
      case SortOption.priceHighToLow:
        return "Giá giảm dần";
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Center(
      child: Material(
        borderRadius: BorderRadius.circular(20.r),
        color: Colors.white,
        child: Container(
          width: MediaQuery.of(context).size.width * 0.85,
          padding: EdgeInsets.all(20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              "Sắp xếp theo".h2Custom(size: 16.sp, fontweight: FontWeight.bold),
              SizedBox(height: 15.h),
              _buildOption(context, ref, "Mới nhất", SortOption.newest),
              _buildOption(
                context,
                ref,
                "Giá: Thấp đến Cao",
                SortOption.priceLowToHigh,
              ),
              _buildOption(
                context,
                ref,
                "Giá: Cao đến Thấp",
                SortOption.priceHighToLow,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOption(
    BuildContext context,
    WidgetRef ref,
    String label,
    SortOption option,
  ) {
    final currentSort = ref.watch(filterControllerProvider).sortOption;
    final isSelected = currentSort == option;

    return ListTile(
      title: Text(
        label,
        style: TextStyle(
          color: isSelected ? AppColors.accentColor : Colors.black,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      trailing: isSelected
          ? const Icon(Icons.check, color: AppColors.accentColor)
          : null,
      onTap: () {
        ref.read(filterControllerProvider.notifier).setSortOption(option);
        Navigator.pop(context);
      },
      contentPadding: EdgeInsets.zero,
      dense: true,
    );
  }
}
