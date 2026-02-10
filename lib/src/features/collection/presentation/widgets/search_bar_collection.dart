import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/core/constants/app_text_styles.dart';
import 'package:rin/src/features/collection/presentation/collection_controller.dart';

class SearchBarCollection extends ConsumerWidget {
  const SearchBarCollection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: TextField(
        onChanged: (value) {
          ref.read(filterControllerProvider.notifier).setSearchQuery(value);
        },
        decoration: InputDecoration(
          hintText: "Tìm kiếm sản phẩm",
          hintStyle: AppTextStyles.label.copyWith(
            color: AppColors.textColor.withOpacity(0.5),
          ),
          prefixIcon: Icon(
            FontAwesomeIcons.magnifyingGlass,
            color: AppColors.textColor.withOpacity(0.3),
          ),
          filled: true,
          fillColor: AppColors.extraColor,
          contentPadding: EdgeInsets.symmetric(vertical: 0.h),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.r),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: AppColors.accentColor, width: 1),
          ),
        ),
      ),
    );
  }
}
