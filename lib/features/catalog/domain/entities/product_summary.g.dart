// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductSummary _$ProductSummaryFromJson(Map<String, dynamic> json) =>
    _ProductSummary(
      productId: (json['ProductId'] as num).toInt(),
      name: json['Name'] as String,
      slug: json['Slug'] as String,
      brand: json['Brand'] == null
          ? null
          : Brand.fromJson(json['Brand'] as Map<String, dynamic>),
      imageUrl: json['ImageUrl'] as String?,
      price: json['Price'] as String? ?? '',
      regularPrice: json['RegularPrice'] as String? ?? '',
      onSale: json['OnSale'] as bool? ?? false,
      currency: json['Currency'] as String? ?? '',
      availability: json['Availability'] as String? ?? 'IN_STOCK',
      maxPrice: json['MaxPrice'] as String? ?? '',
      hasOptions: json['HasOptions'] as bool? ?? false,
      defaultVariantId: (json['DefaultVariantId'] as num?)?.toInt(),
      isFreeShipping: json['IsFreeShipping'] as bool? ?? false,
      markAsNew: json['MarkAsNew'] as bool? ?? false,
    );

Map<String, dynamic> _$ProductSummaryToJson(_ProductSummary instance) =>
    <String, dynamic>{
      'ProductId': instance.productId,
      'Name': instance.name,
      'Slug': instance.slug,
      'Brand': instance.brand?.toJson(),
      'ImageUrl': instance.imageUrl,
      'Price': instance.price,
      'RegularPrice': instance.regularPrice,
      'OnSale': instance.onSale,
      'Currency': instance.currency,
      'Availability': instance.availability,
      'MaxPrice': instance.maxPrice,
      'HasOptions': instance.hasOptions,
      'DefaultVariantId': instance.defaultVariantId,
      'IsFreeShipping': instance.isFreeShipping,
      'MarkAsNew': instance.markAsNew,
    };
