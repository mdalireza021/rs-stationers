import 'package:freezed_annotation/freezed_annotation.dart';

import 'category.dart';
import 'product_summary.dart';

part 'listing.freezed.dart';
part 'listing.g.dart';

/// One page of a category, brand or search result.
@freezed
abstract class Listing with _$Listing {
  const factory Listing({
    String? name,
    String? description,
    @Default(<Category>[]) List<Category> breadcrumb,
    @Default(<Category>[]) List<Category> subCategories,
    required ProductPage products,
    ListingFilters? filters,
  }) = _Listing;

  factory Listing.fromJson(Map<String, dynamic> json) =>
      _$ListingFromJson(json);
}

@freezed
abstract class ProductPage with _$ProductPage {
  const factory ProductPage({
    @Default(<ProductSummary>[]) List<ProductSummary> items,
    @Default(1) int pageNumber,
    @Default(0) int totalItems,
    @Default(0) int totalPages,
  }) = _ProductPage;

  factory ProductPage.fromJson(Map<String, dynamic> json) =>
      _$ProductPageFromJson(json);
}

/// Every choice over the whole list, whatever is applied.
@freezed
abstract class ListingFilters with _$ListingFilters {
  const factory ListingFilters({
    PriceRange? priceRange,
    @Default(<FilterBrand>[]) List<FilterBrand> manufacturers,
    @Default(<FilterSpecification>[]) List<FilterSpecification> specifications,
  }) = _ListingFilters;

  factory ListingFilters.fromJson(Map<String, dynamic> json) =>
      _$ListingFiltersFromJson(json);
}

@freezed
abstract class PriceRange with _$PriceRange {
  const factory PriceRange({required num min, required num max}) = _PriceRange;

  factory PriceRange.fromJson(Map<String, dynamic> json) =>
      _$PriceRangeFromJson(json);
}

@freezed
abstract class FilterBrand with _$FilterBrand {
  const factory FilterBrand({required int id, required String name}) =
      _FilterBrand;

  factory FilterBrand.fromJson(Map<String, dynamic> json) =>
      _$FilterBrandFromJson(json);
}

@freezed
abstract class FilterSpecification with _$FilterSpecification {
  const factory FilterSpecification({
    required String name,
    @Default(<String>[]) List<String> values,
  }) = _FilterSpecification;

  factory FilterSpecification.fromJson(Map<String, dynamic> json) =>
      _$FilterSpecificationFromJson(json);
}
