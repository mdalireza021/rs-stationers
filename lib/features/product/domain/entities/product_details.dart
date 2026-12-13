import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/money.dart';
import '../../../catalog/domain/entities/brand.dart';
import '../../../../core/l10n/string_keys.dart';
import '../../../../core/l10n/app_strings.dart';

part 'product_details.freezed.dart';
part 'product_details.g.dart';

/// The product page.
@freezed
abstract class ProductDetails with _$ProductDetails {
  const factory ProductDetails({
    required int productId,
    required String name,
    required String slug,
    String? shortDescription,
    String? description,
    Brand? brand,
    @Default(<ProductImage>[]) List<ProductImage> images,
    @Default(<Specification>[]) List<Specification> specifications,
    @Default(<ProductOption>[]) List<ProductOption> options,
    @Default(<ProductVariant>[]) List<ProductVariant> variants,
    int? selectedVariantId,
    @Default(false) bool isFreeShipping,
    String? deliveryEstimate,
    @Default(<String>[]) List<String> tags,
  }) = _ProductDetails;

  factory ProductDetails.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailsFromJson(json);
}

/// One buyable combination of option values.
@freezed
abstract class ProductVariant with _$ProductVariant {
  const ProductVariant._();

  const factory ProductVariant({
    required int variantId,
    @Default('') String sku,
    @Default(<int>[]) List<int> optionIds,
    @Default('') String price,
    @Default('') String regularPrice,
    @Default(false) bool onSale,
    @Default('') String currency,
    @Default('IN_STOCK') String availability,
    @Default(<ProductImage>[]) List<ProductImage> images,
    @Default(0) int minQuantity,
    @Default(0) int maxQuantity,
  }) = _ProductVariant;

  factory ProductVariant.fromJson(Map<String, dynamic> json) =>
      _$ProductVariantFromJson(json);

  String get priceLabel => formatMoney(currency, price);

  String get regularPriceLabel => formatMoney(currency, regularPrice);

  bool get isAvailable => availability != 'OUT_OF_STOCK';

  String get availabilityLabel => switch (availability) {
    'OUT_OF_STOCK' => tr(StringKeys.commonOutOfStock),
    'BACKORDER' => tr(StringKeys.productBackorder),
    _ => tr(StringKeys.commonInStock),
  };

  int get minimum => minQuantity < 1 ? 1 : minQuantity;

  /// Null when there is no limit.
  int? get maximum => maxQuantity < 1 ? null : maxQuantity;
}

/// A choice such as colour or size.
@freezed
abstract class ProductOption with _$ProductOption {
  const factory ProductOption({
    required int attributeId,
    required String name,
    @Default(<OptionValue>[]) List<OptionValue> values,
  }) = _ProductOption;

  factory ProductOption.fromJson(Map<String, dynamic> json) =>
      _$ProductOptionFromJson(json);
}

@freezed
abstract class OptionValue with _$OptionValue {
  const factory OptionValue({
    required int optionId,
    required String value,
    String? swatchHex,
  }) = _OptionValue;

  factory OptionValue.fromJson(Map<String, dynamic> json) =>
      _$OptionValueFromJson(json);
}

@freezed
abstract class ProductImage with _$ProductImage {
  const factory ProductImage({
    required String url,
    String? fullSizeUrl,
    String? altText,
  }) = _ProductImage;

  factory ProductImage.fromJson(Map<String, dynamic> json) =>
      _$ProductImageFromJson(json);
}

@freezed
abstract class Specification with _$Specification {
  const Specification._();

  const factory Specification({
    required String name,
    String? unit,
    @Default(<String>[]) List<String> values,
  }) = _Specification;

  factory Specification.fromJson(Map<String, dynamic> json) =>
      _$SpecificationFromJson(json);

  String get label => [values.join(', '), ?unit].join(' ');
}
