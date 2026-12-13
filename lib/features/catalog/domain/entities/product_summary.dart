import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/money.dart';
import 'brand.dart';
import '../../../../core/l10n/string_keys.dart';
import '../../../../core/l10n/app_strings.dart';

part 'product_summary.freezed.dart';
part 'product_summary.g.dart';

/// A product as listed on the home, category, brand and search screens.
@freezed
abstract class ProductSummary with _$ProductSummary {
  const ProductSummary._();

  const factory ProductSummary({
    required int productId,
    required String name,
    required String slug,
    Brand? brand,
    String? imageUrl,
    @Default('') String price,
    @Default('') String regularPrice,
    @Default(false) bool onSale,
    @Default('') String currency,
    @Default('IN_STOCK') String availability,
    @Default('') String maxPrice,
    @Default(false) bool hasOptions,
    int? defaultVariantId,
    @Default(false) bool isFreeShipping,
    @Default(false) bool markAsNew,
  }) = _ProductSummary;

  factory ProductSummary.fromJson(Map<String, dynamic> json) =>
      _$ProductSummaryFromJson(json);

  /// "From …" when the variants differ in price.
  String get priceLabel {
    final text = formatMoney(currency, price);
    return maxPrice.isEmpty || maxPrice == price
        ? text
        : tr(StringKeys.catalogFromPrice, {'price': text});
  }

  String get regularPriceLabel => formatMoney(currency, regularPrice);

  bool get inStock => availability != 'OUT_OF_STOCK';
}
