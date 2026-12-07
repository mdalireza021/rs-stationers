// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipping_estimate.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ShippingEstimate _$ShippingEstimateFromJson(Map<String, dynamic> json) =>
    _ShippingEstimate(
      shippingOptions:
          (json['ShippingOptions'] as List<dynamic>?)
              ?.map((e) => ShippingOption.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ShippingOption>[],
      isFreeShipping: json['IsFreeShipping'] as bool? ?? false,
      amountToFreeShipping: json['AmountToFreeShipping'] as num?,
      formattedAmountToFreeShipping:
          json['FormattedAmountToFreeShipping'] as String?,
      warnings:
          (json['Warnings'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$ShippingEstimateToJson(
  _ShippingEstimate instance,
) => <String, dynamic>{
  'ShippingOptions': instance.shippingOptions.map((e) => e.toJson()).toList(),
  'IsFreeShipping': instance.isFreeShipping,
  'AmountToFreeShipping': instance.amountToFreeShipping,
  'FormattedAmountToFreeShipping': instance.formattedAmountToFreeShipping,
  'Warnings': instance.warnings,
};

_ShippingOption _$ShippingOptionFromJson(Map<String, dynamic> json) =>
    _ShippingOption(
      shippingMethodId: (json['ShippingMethodId'] as num).toInt(),
      name: json['Name'] as String,
      description: json['Description'] as String?,
      formattedRate: json['FormattedRate'] as String?,
    );

Map<String, dynamic> _$ShippingOptionToJson(_ShippingOption instance) =>
    <String, dynamic>{
      'ShippingMethodId': instance.shippingMethodId,
      'Name': instance.name,
      'Description': instance.description,
      'FormattedRate': instance.formattedRate,
    };
