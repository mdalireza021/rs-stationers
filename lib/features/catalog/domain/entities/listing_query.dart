import 'package:freezed_annotation/freezed_annotation.dart';

part 'listing_query.freezed.dart';

/// Which list of products is being shown.
@freezed
sealed class ListingSource with _$ListingSource {
  const factory ListingSource.category(int id) = CategorySource;
  const factory ListingSource.brand(int id) = BrandSource;
  const factory ListingSource.search(String words) = SearchSource;
}

/// The server's sort codes.
enum ProductSort {
  recommended(0, 'Recommended'),
  newest(15, 'Newest first'),
  priceLowToHigh(10, 'Price: low to high'),
  priceHighToLow(11, 'Price: high to low'),
  nameAscending(5, 'Name: A to Z'),
  nameDescending(6, 'Name: Z to A');

  const ProductSort(this.code, this.label);

  final int code;
  final String label;
}

/// Sort and filter choices.
@freezed
abstract class ListingQuery with _$ListingQuery {
  const ListingQuery._();

  const factory ListingQuery({
    @Default(ProductSort.recommended) ProductSort sort,
    int? priceMin,
    int? priceMax,
    @Default(<int>{}) Set<int> brandIds,

    /// `Name:Value` pairs.
    @Default(<String>{}) Set<String> specs,
  }) = _ListingQuery;

  int get filterCount =>
      (priceMin != null || priceMax != null ? 1 : 0) +
      brandIds.length +
      specs.length;

  /// The query string. Anything unset is left out.
  Map<String, dynamic> toParameters() => {
    if (sort != ProductSort.recommended) 'OrderBy': sort.code,
    'PriceMin': ?priceMin,
    'PriceMax': ?priceMax,
    if (brandIds.isNotEmpty) 'ManufacturerIds': brandIds.join(','),
    if (specs.isNotEmpty) 'Spec': specs.toList(),
  };
}
