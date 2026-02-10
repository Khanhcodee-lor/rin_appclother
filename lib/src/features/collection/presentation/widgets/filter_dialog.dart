import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rin/src/core/constants/app_build_texts.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/features/collection/presentation/collection_controller.dart';

class FilterDialog extends ConsumerStatefulWidget {
  const FilterDialog({super.key});

  @override
  ConsumerState<FilterDialog> createState() => _FilterDialogState();
}

class _FilterDialogState extends ConsumerState<FilterDialog> {
  late TextEditingController _minController;
  late TextEditingController _maxController;

  @override
  void initState() {
    super.initState();
    // Lấy giá trị hiện tại từ Provider để điền vào ô nhập
    final currentState = ref.read(filterControllerProvider);
    _minController = TextEditingController(
      text: currentState.minPrice?.toStringAsFixed(0) ?? '',
    );
    _maxController = TextEditingController(
      text: currentState.maxPrice?.toStringAsFixed(0) ?? '',
    );
  }

  @override
  void dispose() {
    _minController.dispose();
    _maxController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.read(filterControllerProvider.notifier);
    final currentState = ref.watch(filterControllerProvider);
    final categories = ["Tất cả", "Áo", "Quần", "Váy & Đầm", "Phụ kiện"];

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.all(20.w), // Cách lề màn hình
      child: SingleChildScrollView(
        // Cho phép cuộn khi bàn phím hiện lên
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- HEADER ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  "Bộ lọc tìm kiếm".h2Custom(
                    size: 18.sp,
                    fontweight: FontWeight.bold,
                  ),
                  TextButton(
                    onPressed: () {
                      controller.resetFilters();
                      // Reset cả text field
                      _minController.clear();
                      _maxController.clear();
                      // Không đóng dialog để người dùng thấy đã reset
                    },
                    child: "Đặt lại".labelCustom(
                      size: 12.sp,
                      color: AppColors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Divider(color: Colors.grey[300]),
              SizedBox(height: 10.h),

              // --- KHOẢNG GIÁ ---
              "Khoảng giá (VNĐ)".labelCustom(fontWeight: FontWeight.bold),
              SizedBox(height: 10.h),
              Row(
                children: [
                  Expanded(
                    child: _buildPriceField(_minController, "Thấp nhất"),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: const Text("-"),
                  ),
                  Expanded(child: _buildPriceField(_maxController, "Cao nhất")),
                ],
              ),

              SizedBox(height: 20.h),

              // --- DANH MỤC ---
              "Danh mục".labelCustom(fontWeight: FontWeight.bold),
              SizedBox(height: 10.h),
              Wrap(
                spacing: 8.w,
                runSpacing: 8.h,
                children: categories.map((cat) {
                  final isSelected =
                      (currentState.selectedCategory ?? 'Tất cả') == cat;
                  return ChoiceChip(
                    label: Text(cat),
                    selected: isSelected,
                    selectedColor: AppColors.accentColor,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                    onSelected: (selected) {
                      // Cập nhật danh mục ngay lập tức
                      controller.setCategory(selected ? cat : null);
                      // Lưu ý: Không đóng dialog ngay để người dùng có thể chọn tiếp giá tiền nếu muốn
                    },
                  );
                }).toList(),
              ),

              SizedBox(height: 30.h),

              // --- NÚT ÁP DỤNG ---
              SizedBox(
                width: double.infinity,
                height: 50.h,
                child: ElevatedButton(
                  onPressed: () {
                    double? min = double.tryParse(_minController.text);
                    double? max = double.tryParse(_maxController.text);
                    controller.setPriceRange(min, max);
                    Navigator.pop(context); // Đóng dialog
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.textColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: const Text(
                    "Áp dụng",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPriceField(TextEditingController controller, String hint) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(fontSize: 12.sp, color: Colors.grey),
        contentPadding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: const BorderSide(color: AppColors.accentColor),
        ),
      ),
    );
  }
}
