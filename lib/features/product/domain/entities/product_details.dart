import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../catalog/domain/entities/manufacturer.dart';
import '../../../catalog/domain/entities/picture.dart';

part 'product_details.freezed.dart';
part 'product_details.g.dart';

/// What changes with the selected options: price, stock and picture.
@freezed
abstract class ProductOffer with _$ProductOffer {
  const ProductOffer._();

  const factory ProductOffer({
    String? sku,
    num? price,
    String? formattedPrice,
    num? oldPrice,
    String? formattedOldPrice,
    num? discount,
    String? formattedDiscountValue,
    @Default(true) bool inStock,
    int? stockQuantity,
    String? stockAvailability,
    Picture? defaultPictureModel,
    @Default(true) bool isSelectionComplete,
    @Default(<int>[]) List<int> missingAttributeIds,
  }) = _ProductOffer;

  factory ProductOffer.fromJson(Map<String, dynamic> json) =>
      _$ProductOfferFromJson(json);

  bool get hasOldPrice => (oldPrice ?? 0) > (price ?? 0);

  bool get isAvailable => inStock && stockQuantity != 0;
}

/// The product page. Its first [ProductOffer] comes from the same JSON.
@freezed
abstract class ProductDetails with _$ProductDetails {
  const factory ProductDetails({
    required int id,
    required String name,
    String? shortDescription,
    String? fullDescription,
    @Default(<Picture>[]) List<Picture> pictureModels,
    @Default(false) bool isFreeShipping,
    String? deliveryDate,
    String? returnPolicy,
    @Default(<Manufacturer>[]) List<Manufacturer> manufacturers,
    @Default(<Specification>[]) List<Specification> specifications,
    @Default(<ProductTag>[]) List<ProductTag> productTags,
    @Default(<ProductAttribute>[]) List<ProductAttribute> attributes,
    @Default(1) int orderMinimumQuantity,
    int? orderMaximumQuantity,
    @Default(false) bool isInWishlist,
    @Default(true) bool wishlistEnabled,
    @Default(true) bool shoppingCartEnabled,
    @Default(false) bool disableBuyButton,
  }) = _ProductDetails;

  factory ProductDetails.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailsFromJson(json);
}

@freezed
abstract class ProductAttribute with _$ProductAttribute {
  const ProductAttribute._();

  const factory ProductAttribute({
    required int id,
    required String name,
    String? controlType,
    @Default(false) bool isRequired,
    @Default(<AttributeValue>[]) List<AttributeValue> values,
  }) = _ProductAttribute;

  factory ProductAttribute.fromJson(Map<String, dynamic> json) =>
      _$ProductAttributeFromJson(json);

  /// Only checkboxes take several values.
  bool get isMultiple => controlType == 'Checkboxes';
}

@freezed
abstract class AttributeValue with _$AttributeValue {
  const factory AttributeValue({
    required int id,
    required String name,
    String? colorRgb,
    String? formattedPriceAdjustment,
    @Default(false) bool isPreSelected,
  }) = _AttributeValue;

  factory AttributeValue.fromJson(Map<String, dynamic> json) =>
      _$AttributeValueFromJson(json);
}

@freezed
abstract class Specification with _$Specification {
  const factory Specification({required String name, required String value}) =
      _Specification;

  factory Specification.fromJson(Map<String, dynamic> json) =>
      _$SpecificationFromJson(json);
}

@freezed
abstract class ProductTag with _$ProductTag {
  const factory ProductTag({required String name}) = _ProductTag;

  factory ProductTag.fromJson(Map<String, dynamic> json) =>
      _$ProductTagFromJson(json);
}
