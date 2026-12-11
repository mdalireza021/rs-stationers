import 'package:freezed_annotation/freezed_annotation.dart';

import 'category.dart';
import 'product_summary.dart';

part 'listing.freezed.dart';
part 'listing.g.dart';

/// What a category, brand or search screen shows: its heading, one page of
/// products and the filter choices.
@freezed
abstract class Listing with _$Listing {
  const factory Listing({
    String? name,
    @Default(<CategoryLink>[]) List<CategoryLink> breadcrumb,
    @Default(<Category>[]) List<Category> subCategories,
    required ProductPage products,
    ListingFilters? filters,
  }) = _Listing;
}

@freezed
abstract class ProductPage with _$ProductPage {
  const factory ProductPage({
    @Default(<ProductSummary>[]) List<ProductSummary> items,
    @Default(1) int pageNumber,
    @Default(0) int totalCount,
    @Default(0) int totalPages,
  }) = _ProductPage;

  factory ProductPage.fromJson(Map<String, dynamic> json) =>
      _$ProductPageFromJson(json);
}

@freezed
abstract class ListingFilters with _$ListingFilters {
  const factory ListingFilters({
    PriceRange? priceRange,
    @Default(<FilterBrand>[]) List<FilterBrand> brands,
    @Default(<FilterAttribute>[]) List<FilterAttribute> attributes,
  }) = _ListingFilters;

  factory ListingFilters.fromJson(Map<String, dynamic> json) =>
      _$ListingFiltersFromJson(json);
}

@freezed
abstract class PriceRange with _$PriceRange {
  const factory PriceRange({required String min, required String max}) =
      _PriceRange;

  factory PriceRange.fromJson(Map<String, dynamic> json) =>
      _$PriceRangeFromJson(json);
}

@freezed
abstract class FilterBrand with _$FilterBrand {
  const factory FilterBrand({
    required int brandId,
    required String name,
    @Default(0) int count,
  }) = _FilterBrand;

  factory FilterBrand.fromJson(Map<String, dynamic> json) =>
      _$FilterBrandFromJson(json);
}

@freezed
abstract class FilterAttribute with _$FilterAttribute {
  const factory FilterAttribute({
    required String key,
    required String name,
    String? unit,
    @Default(<FilterValue>[]) List<FilterValue> values,
  }) = _FilterAttribute;

  factory FilterAttribute.fromJson(Map<String, dynamic> json) =>
      _$FilterAttributeFromJson(json);
}

@freezed
abstract class FilterValue with _$FilterValue {
  const factory FilterValue({
    required String value,
    required String label,
    @Default(0) int count,
  }) = _FilterValue;

  factory FilterValue.fromJson(Map<String, dynamic> json) =>
      _$FilterValueFromJson(json);
}
