import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rin/src/features/collection/domain/filter_models.dart'; // Import file domain vừa tách
import 'package:rin/src/features/products/domain/product_model.dart';
import 'package:rin/src/features/products/presentation/products_controller.dart';

// 1. Controller Logic
class FilterController extends StateNotifier<FilterState> {
  FilterController() : super(const FilterState());

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void setPriceRange(double? min, double? max) {
    state = state.copyWith(minPrice: min, maxPrice: max);
  }

  void setCategory(String? category) {
    if (category == 'Tất cả') {
      state = state.copyWith(selectedCategory: null);
    } else {
      state = state.copyWith(selectedCategory: category);
    }
  }

  void setSortOption(SortOption option) {
    state = state.copyWith(sortOption: option);
  }

  void resetFilters() {
    state = FilterState(searchQuery: state.searchQuery);
  }
}

// 2. Provider cho Controller
final filterControllerProvider =
    StateNotifierProvider<FilterController, FilterState>(
      (ref) => FilterController(),
    );

// 3. Provider Lọc sản phẩm (Logic Business)
final filteredProductsProvider = Provider<List<ProductModel>>((ref) {
  final productsAsync = ref.watch(productsStreamProvider);
  final filter = ref.watch(filterControllerProvider);

  return productsAsync.when(
    data: (products) {
      var result = products.toList();

      // Lọc theo tên
      if (filter.searchQuery.isNotEmpty) {
        result = result
            .where(
              (p) => p.name.toLowerCase().contains(
                filter.searchQuery.toLowerCase(),
              ),
            )
            .toList();
      }

      // Lọc theo Danh mục
      if (filter.selectedCategory != null) {
        result = result
            .where((p) => p.category == filter.selectedCategory)
            .toList();
      }

      // Lọc theo Giá
      if (filter.minPrice != null) {
        result = result.where((p) => p.price >= filter.minPrice!).toList();
      }
      if (filter.maxPrice != null) {
        result = result.where((p) => p.price <= filter.maxPrice!).toList();
      }

      // Sắp xếp
      switch (filter.sortOption) {
        case SortOption.priceLowToHigh:
          result.sort((a, b) => a.price.compareTo(b.price));
          break;
        case SortOption.priceHighToLow:
          result.sort((a, b) => b.price.compareTo(a.price));
          break;
        case SortOption.newest:
          result.sort((a, b) {
            if (a.createdAt == null || b.createdAt == null) return 0;
            return b.createdAt!.compareTo(a.createdAt!);
          });
          break;
      }

      return result;
    },
    error: (err, stack) => [],
    loading: () => [],
  );
});
