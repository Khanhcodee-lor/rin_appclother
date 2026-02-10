import 'package:freezed_annotation/freezed_annotation.dart';

part 'filter_models.freezed.dart';

enum SortOption { newest, priceLowToHigh, priceHighToLow }

@freezed
class FilterState with _$FilterState {
  const factory FilterState({
    @Default("") String searchQuery,
    double? minPrice,
    double? maxPrice,
    @Default(SortOption.newest) SortOption sortOption,
    String? selectedCategory,
  }) = _FilterState;
}
