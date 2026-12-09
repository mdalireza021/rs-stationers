import 'package:freezed_annotation/freezed_annotation.dart';

import 'picture.dart';

part 'product_summary.freezed.dart';
part 'product_summary.g.dart';

/// A product as listed on the home, category, brand and search screens.
/// Money is shown from the `formatted*` strings only.
@freezed
abstract class ProductSummary with _$ProductSummary {
  const ProductSummary._();

  const factory ProductSummary({
    required int id,
    required String name,
    String? shortDescription,
    Picture? defaultPictureModel,
    num? price,
    String? formattedPrice,
    num? oldPrice,
    String? formattedOldPrice,
    num? discount,
    @Default(true) bool inStock,
    @Default(false) bool markAsNew,
    @Default(false) bool isFreeShipping,
    @Default(false) bool disableBuyButton,
    @Default(false) bool requiresAttributes,
    @Default(1) int orderMinimumQuantity,
    int? orderMaximumQuantity,
  }) = _ProductSummary;

  factory ProductSummary.fromJson(Map<String, dynamic> json) =>
      _$ProductSummaryFromJson(json);

  bool get hasOldPrice => (oldPrice ?? 0) > (price ?? 0);

  String? get imageUrl =>
      defaultPictureModel?.imageUrl ?? defaultPictureModel?.thumbImageUrl;
}
