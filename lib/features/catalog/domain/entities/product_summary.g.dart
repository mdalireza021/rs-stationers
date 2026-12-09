// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductSummary _$ProductSummaryFromJson(
  Map<String, dynamic> json,
) => _ProductSummary(
  id: (json['Id'] as num).toInt(),
  name: json['Name'] as String,
  shortDescription: json['ShortDescription'] as String?,
  defaultPictureModel: json['DefaultPictureModel'] == null
      ? null
      : Picture.fromJson(json['DefaultPictureModel'] as Map<String, dynamic>),
  price: json['Price'] as num?,
  formattedPrice: json['FormattedPrice'] as String?,
  oldPrice: json['OldPrice'] as num?,
  formattedOldPrice: json['FormattedOldPrice'] as String?,
  discount: json['Discount'] as num?,
  inStock: json['InStock'] as bool? ?? true,
  markAsNew: json['MarkAsNew'] as bool? ?? false,
  isFreeShipping: json['IsFreeShipping'] as bool? ?? false,
  disableBuyButton: json['DisableBuyButton'] as bool? ?? false,
  requiresAttributes: json['RequiresAttributes'] as bool? ?? false,
  orderMinimumQuantity: (json['OrderMinimumQuantity'] as num?)?.toInt() ?? 1,
  orderMaximumQuantity: (json['OrderMaximumQuantity'] as num?)?.toInt(),
);

Map<String, dynamic> _$ProductSummaryToJson(_ProductSummary instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'ShortDescription': instance.shortDescription,
      'DefaultPictureModel': instance.defaultPictureModel?.toJson(),
      'Price': instance.price,
      'FormattedPrice': instance.formattedPrice,
      'OldPrice': instance.oldPrice,
      'FormattedOldPrice': instance.formattedOldPrice,
      'Discount': instance.discount,
      'InStock': instance.inStock,
      'MarkAsNew': instance.markAsNew,
      'IsFreeShipping': instance.isFreeShipping,
      'DisableBuyButton': instance.disableBuyButton,
      'RequiresAttributes': instance.requiresAttributes,
      'OrderMinimumQuantity': instance.orderMinimumQuantity,
      'OrderMaximumQuantity': instance.orderMaximumQuantity,
    };
