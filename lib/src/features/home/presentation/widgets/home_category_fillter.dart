import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/core/constants/category_data.dart';

// 1. Giữ nguyên Provider
final selectedCategoryProvider = StateProvider<String>((ref) => 'All');

// 2. SỬA DÒNG NÀY: extends ConsumerStatefulWidget
class HomeCategoryFilter extends ConsumerStatefulWidget {
  const HomeCategoryFilter({super.key});

  @override
  // 3. SỬA DÒNG NÀY: Trả về ConsumerState
  ConsumerState<HomeCategoryFilter> createState() => _HomeCategoryFilterState();
}

// 4. SỬA DÒNG NÀY: extends ConsumerState (Không phải State thường)
class _HomeCategoryFilterState extends ConsumerState<HomeCategoryFilter> {
  late final List<String> _categories;

  @override
  void initState() {
    super.initState();
    _categories = ['All', ...appCategories.keys];
  }

  @override
  Widget build(BuildContext context) {
    // Bây giờ bạn mới dùng được "ref" ở đây
    final selectedCategory = ref.watch(selectedCategoryProvider);

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = category == selectedCategory;

          return GestureDetector(
            onTap: () {
              // Cập nhật trạng thái
              ref.read(selectedCategoryProvider.notifier).state = category;
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.accentColor : Colors.grey[100],
                borderRadius: BorderRadius.circular(30),
              ),
              alignment: Alignment.center,
              child: Text(
                category == 'All' ? 'Tất cả' : category,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? Colors.white : Colors.black87,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
