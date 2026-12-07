// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductOffer _$ProductOfferFromJson(Map<String, dynamic> json) =>
    _ProductOffer(
      sku: json['Sku'] as String?,
      price: json['Price'] as num?,
      formattedPrice: json['FormattedPrice'] as String?,
      oldPrice: json['OldPrice'] as num?,
      formattedOldPrice: json['FormattedOldPrice'] as String?,
      discount: json['Discount'] as num?,
      formattedDiscountValue: json['FormattedDiscountValue'] as String?,
      inStock: json['InStock'] as bool? ?? true,
      stockQuantity: (json['StockQuantity'] as num?)?.toInt(),
      stockAvailability: json['StockAvailability'] as String?,
      defaultPictureModel: json['DefaultPictureModel'] == null
          ? null
          : Picture.fromJson(
              json['DefaultPictureModel'] as Map<String, dynamic>,
            ),
      isSelectionComplete: json['IsSelectionComplete'] as bool? ?? true,
      missingAttributeIds:
          (json['MissingAttributeIds'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const <int>[],
    );

Map<String, dynamic> _$ProductOfferToJson(_ProductOffer instance) =>
    <String, dynamic>{
      'Sku': instance.sku,
      'Price': instance.price,
      'FormattedPrice': instance.formattedPrice,
      'OldPrice': instance.oldPrice,
      'FormattedOldPrice': instance.formattedOldPrice,
      'Discount': instance.discount,
      'FormattedDiscountValue': instance.formattedDiscountValue,
      'InStock': instance.inStock,
      'StockQuantity': instance.stockQuantity,
      'StockAvailability': instance.stockAvailability,
      'DefaultPictureModel': instance.defaultPictureModel?.toJson(),
      'IsSelectionComplete': instance.isSelectionComplete,
      'MissingAttributeIds': instance.missingAttributeIds,
    };

_ProductDetails _$ProductDetailsFromJson(Map<String, dynamic> json) =>
    _ProductDetails(
      id: (json['Id'] as num).toInt(),
      name: json['Name'] as String,
      shortDescription: json['ShortDescription'] as String?,
      fullDescription: json['FullDescription'] as String?,
      pictureModels:
          (json['PictureModels'] as List<dynamic>?)
              ?.map((e) => Picture.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Picture>[],
      isFreeShipping: json['IsFreeShipping'] as bool? ?? false,
      deliveryDate: json['DeliveryDate'] as String?,
      returnPolicy: json['ReturnPolicy'] as String?,
      manufacturers:
          (json['Manufacturers'] as List<dynamic>?)
              ?.map((e) => Manufacturer.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Manufacturer>[],
      specifications:
          (json['Specifications'] as List<dynamic>?)
              ?.map((e) => Specification.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Specification>[],
      productTags:
          (json['ProductTags'] as List<dynamic>?)
              ?.map((e) => ProductTag.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ProductTag>[],
      attributes:
          (json['Attributes'] as List<dynamic>?)
              ?.map((e) => ProductAttribute.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ProductAttribute>[],
      orderMinimumQuantity:
          (json['OrderMinimumQuantity'] as num?)?.toInt() ?? 1,
      orderMaximumQuantity: (json['OrderMaximumQuantity'] as num?)?.toInt(),
      isInWishlist: json['IsInWishlist'] as bool? ?? false,
      wishlistEnabled: json['WishlistEnabled'] as bool? ?? true,
      shoppingCartEnabled: json['ShoppingCartEnabled'] as bool? ?? true,
      disableBuyButton: json['DisableBuyButton'] as bool? ?? false,
    );

Map<String, dynamic> _$ProductDetailsToJson(_ProductDetails instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'ShortDescription': instance.shortDescription,
      'FullDescription': instance.fullDescription,
      'PictureModels': instance.pictureModels.map((e) => e.toJson()).toList(),
      'IsFreeShipping': instance.isFreeShipping,
      'DeliveryDate': instance.deliveryDate,
      'ReturnPolicy': instance.returnPolicy,
      'Manufacturers': instance.manufacturers.map((e) => e.toJson()).toList(),
      'Specifications': instance.specifications.map((e) => e.toJson()).toList(),
      'ProductTags': instance.productTags.map((e) => e.toJson()).toList(),
      'Attributes': instance.attributes.map((e) => e.toJson()).toList(),
      'OrderMinimumQuantity': instance.orderMinimumQuantity,
      'OrderMaximumQuantity': instance.orderMaximumQuantity,
      'IsInWishlist': instance.isInWishlist,
      'WishlistEnabled': instance.wishlistEnabled,
      'ShoppingCartEnabled': instance.shoppingCartEnabled,
      'DisableBuyButton': instance.disableBuyButton,
    };

_ProductAttribute _$ProductAttributeFromJson(Map<String, dynamic> json) =>
    _ProductAttribute(
      id: (json['Id'] as num).toInt(),
      name: json['Name'] as String,
      controlType: json['ControlType'] as String?,
      isRequired: json['IsRequired'] as bool? ?? false,
      values:
          (json['Values'] as List<dynamic>?)
              ?.map((e) => AttributeValue.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AttributeValue>[],
    );

Map<String, dynamic> _$ProductAttributeToJson(_ProductAttribute instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'ControlType': instance.controlType,
      'IsRequired': instance.isRequired,
      'Values': instance.values.map((e) => e.toJson()).toList(),
    };

_AttributeValue _$AttributeValueFromJson(Map<String, dynamic> json) =>
    _AttributeValue(
      id: (json['Id'] as num).toInt(),
      name: json['Name'] as String,
      colorRgb: json['ColorRgb'] as String?,
      formattedPriceAdjustment: json['FormattedPriceAdjustment'] as String?,
      isPreSelected: json['IsPreSelected'] as bool? ?? false,
    );

Map<String, dynamic> _$AttributeValueToJson(_AttributeValue instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'ColorRgb': instance.colorRgb,
      'FormattedPriceAdjustment': instance.formattedPriceAdjustment,
      'IsPreSelected': instance.isPreSelected,
    };

_Specification _$SpecificationFromJson(Map<String, dynamic> json) =>
    _Specification(
      name: json['Name'] as String,
      value: json['Value'] as String,
    );

Map<String, dynamic> _$SpecificationToJson(_Specification instance) =>
    <String, dynamic>{'Name': instance.name, 'Value': instance.value};

_ProductTag _$ProductTagFromJson(Map<String, dynamic> json) =>
    _ProductTag(name: json['Name'] as String);

Map<String, dynamic> _$ProductTagToJson(_ProductTag instance) =>
    <String, dynamic>{'Name': instance.name};
