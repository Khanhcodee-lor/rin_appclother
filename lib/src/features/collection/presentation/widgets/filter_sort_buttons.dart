import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rin/src/core/constants/app_build_texts.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/features/collection/domain/filter_models.dart';
import 'package:rin/src/features/collection/presentation/collection_controller.dart';
import 'package:rin/src/features/collection/presentation/widgets/filter_dialog.dart';
import 'package:rin/src/features/collection/presentation/widgets/sort_dialog.dart';

class FilterSortButtons extends ConsumerWidget {
  const FilterSortButtons({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filterState = ref.watch(filterControllerProvider);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => _showFilterDialog(context),
              icon: Icon(Icons.tune, color: AppColors.accentColor, size: 18),
              label: "Danh mục".h2Custom(
                size: 14.sp,
                fontweight: FontWeight.bold,
                color: AppColors.textColor,
              ),
              style: OutlinedButton.styleFrom(
                side: BorderSide(
                  color: AppColors.accentColor.withOpacity(0.5),
                  width: 1,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => _showSortDialog(context),
              label: SortDialog.getSortName(filterState.sortOption).h2Custom(
                size: 14.sp,
                fontweight: FontWeight.bold,
                color: AppColors.textColor,
              ),
              style: OutlinedButton.styleFrom(
                side: BorderSide(
                  color: AppColors.accentColor.withOpacity(0.5),
                  width: 1,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

void _showFilterDialog(BuildContext context) {
  showDialog(context: context, builder: (context) => const FilterDialog());
}

void _showSortDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) => const SortDialog(),
  );
}
