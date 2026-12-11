import 'package:freezed_annotation/freezed_annotation.dart';

part 'listing_query.freezed.dart';

/// Which list of products is being shown.
@freezed
sealed class ListingSource with _$ListingSource {
  const factory ListingSource.category(String slug) = CategorySource;
  const factory ListingSource.brand(int id) = BrandSource;
  const factory ListingSource.search(String words) = SearchSource;
}

/// The server's sort codes. [recommended] sends none: the server then orders a
/// search by relevance and any other list by its position.
enum ProductSort {
  recommended(null, 'Recommended'),
  newest('newest', 'Newest first'),
  priceLowToHigh('priceAsc', 'Price: low to high'),
  priceHighToLow('priceDesc', 'Price: high to low'),
  popularity('popularity', 'Most popular');

  const ProductSort(this.code, this.label);

  final String? code;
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

    /// `key:value` pairs.
    @Default(<String>{}) Set<String> attributes,
  }) = _ListingQuery;

  int get filterCount =>
      (priceMin != null || priceMax != null ? 1 : 0) +
      brandIds.length +
      attributes.length;

  /// The query string. Anything unset is left out.
  Map<String, dynamic> toParameters() => {
    'SortBy': ?sort.code,
    'PriceMin': ?priceMin?.toString(),
    'PriceMax': ?priceMax?.toString(),
    if (brandIds.isNotEmpty) 'BrandIds': brandIds.join(','),
    if (attributes.isNotEmpty) 'Attributes': _grouped(),
  };

  /// `key:value,value`, one entry per attribute.
  List<String> _grouped() {
    final values = <String, List<String>>{};
    for (final pair in attributes) {
      final colon = pair.indexOf(':');
      values
          .putIfAbsent(pair.substring(0, colon), () => [])
          .add(pair.substring(colon + 1));
    }
    return [
      for (final entry in values.entries)
        '${entry.key}:${entry.value.join(',')}',
    ];
  }
}
