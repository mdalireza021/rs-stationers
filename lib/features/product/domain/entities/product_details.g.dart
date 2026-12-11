// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductDetails _$ProductDetailsFromJson(Map<String, dynamic> json) =>
    _ProductDetails(
      productId: (json['ProductId'] as num).toInt(),
      name: json['Name'] as String,
      slug: json['Slug'] as String,
      shortDescription: json['ShortDescription'] as String?,
      description: json['Description'] as String?,
      brand: json['Brand'] == null
          ? null
          : Brand.fromJson(json['Brand'] as Map<String, dynamic>),
      images:
          (json['Images'] as List<dynamic>?)
              ?.map((e) => ProductImage.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ProductImage>[],
      specifications:
          (json['Specifications'] as List<dynamic>?)
              ?.map((e) => Specification.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Specification>[],
      options:
          (json['Options'] as List<dynamic>?)
              ?.map((e) => ProductOption.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ProductOption>[],
      variants:
          (json['Variants'] as List<dynamic>?)
              ?.map((e) => ProductVariant.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ProductVariant>[],
      selectedVariantId: (json['SelectedVariantId'] as num?)?.toInt(),
      isFreeShipping: json['IsFreeShipping'] as bool? ?? false,
      deliveryEstimate: json['DeliveryEstimate'] as String?,
      tags:
          (json['Tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
    );

Map<String, dynamic> _$ProductDetailsToJson(_ProductDetails instance) =>
    <String, dynamic>{
      'ProductId': instance.productId,
      'Name': instance.name,
      'Slug': instance.slug,
      'ShortDescription': instance.shortDescription,
      'Description': instance.description,
      'Brand': instance.brand?.toJson(),
      'Images': instance.images.map((e) => e.toJson()).toList(),
      'Specifications': instance.specifications.map((e) => e.toJson()).toList(),
      'Options': instance.options.map((e) => e.toJson()).toList(),
      'Variants': instance.variants.map((e) => e.toJson()).toList(),
      'SelectedVariantId': instance.selectedVariantId,
      'IsFreeShipping': instance.isFreeShipping,
      'DeliveryEstimate': instance.deliveryEstimate,
      'Tags': instance.tags,
    };

_ProductVariant _$ProductVariantFromJson(Map<String, dynamic> json) =>
    _ProductVariant(
      variantId: (json['VariantId'] as num).toInt(),
      sku: json['Sku'] as String? ?? '',
      optionIds:
          (json['OptionIds'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const <int>[],
      price: json['Price'] as String? ?? '',
      regularPrice: json['RegularPrice'] as String? ?? '',
      onSale: json['OnSale'] as bool? ?? false,
      currency: json['Currency'] as String? ?? '',
      availability: json['Availability'] as String? ?? 'IN_STOCK',
      images:
          (json['Images'] as List<dynamic>?)
              ?.map((e) => ProductImage.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ProductImage>[],
      minQuantity: (json['MinQuantity'] as num?)?.toInt() ?? 0,
      maxQuantity: (json['MaxQuantity'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ProductVariantToJson(_ProductVariant instance) =>
    <String, dynamic>{
      'VariantId': instance.variantId,
      'Sku': instance.sku,
      'OptionIds': instance.optionIds,
      'Price': instance.price,
      'RegularPrice': instance.regularPrice,
      'OnSale': instance.onSale,
      'Currency': instance.currency,
      'Availability': instance.availability,
      'Images': instance.images.map((e) => e.toJson()).toList(),
      'MinQuantity': instance.minQuantity,
      'MaxQuantity': instance.maxQuantity,
    };

_ProductOption _$ProductOptionFromJson(Map<String, dynamic> json) =>
    _ProductOption(
      attributeId: (json['AttributeId'] as num).toInt(),
      name: json['Name'] as String,
      values:
          (json['Values'] as List<dynamic>?)
              ?.map((e) => OptionValue.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <OptionValue>[],
    );

Map<String, dynamic> _$ProductOptionToJson(_ProductOption instance) =>
    <String, dynamic>{
      'AttributeId': instance.attributeId,
      'Name': instance.name,
      'Values': instance.values.map((e) => e.toJson()).toList(),
    };

_OptionValue _$OptionValueFromJson(Map<String, dynamic> json) => _OptionValue(
  optionId: (json['OptionId'] as num).toInt(),
  value: json['Value'] as String,
  swatchHex: json['SwatchHex'] as String?,
);

Map<String, dynamic> _$OptionValueToJson(_OptionValue instance) =>
    <String, dynamic>{
      'OptionId': instance.optionId,
      'Value': instance.value,
      'SwatchHex': instance.swatchHex,
    };

_ProductImage _$ProductImageFromJson(Map<String, dynamic> json) =>
    _ProductImage(
      url: json['Url'] as String,
      fullSizeUrl: json['FullSizeUrl'] as String?,
      altText: json['AltText'] as String?,
    );

Map<String, dynamic> _$ProductImageToJson(_ProductImage instance) =>
    <String, dynamic>{
      'Url': instance.url,
      'FullSizeUrl': instance.fullSizeUrl,
      'AltText': instance.altText,
    };

_Specification _$SpecificationFromJson(Map<String, dynamic> json) =>
    _Specification(
      name: json['Name'] as String,
      unit: json['Unit'] as String?,
      values:
          (json['Values'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$SpecificationToJson(_Specification instance) =>
    <String, dynamic>{
      'Name': instance.name,
      'Unit': instance.unit,
      'Values': instance.values,
    };
