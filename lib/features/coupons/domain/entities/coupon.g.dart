// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coupon.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AvailableCoupon _$AvailableCouponFromJson(Map<String, dynamic> json) =>
    _AvailableCoupon(
      couponCode: json['CouponCode'] as String,
      name: json['Name'] as String,
      description: json['Description'] as String?,
      discountType: json['DiscountType'] as String,
      discountValue: json['DiscountValue'] as num? ?? 0,
      minimumOrderAmount: json['MinimumOrderAmount'] as num? ?? 0,
      maximumDiscountAmount: json['MaximumDiscountAmount'] as num?,
      expiresAt: json['ExpiresAt'] == null
          ? null
          : DateTime.parse(json['ExpiresAt'] as String),
      firstOrderOnly: json['FirstOrderOnly'] as bool? ?? false,
      applicabilityScope:
          json['ApplicabilityScope'] as String? ?? CouponScope.allProducts,
    );

Map<String, dynamic> _$AvailableCouponToJson(_AvailableCoupon instance) =>
    <String, dynamic>{
      'CouponCode': instance.couponCode,
      'Name': instance.name,
      'Description': instance.description,
      'DiscountType': instance.discountType,
      'DiscountValue': instance.discountValue,
      'MinimumOrderAmount': instance.minimumOrderAmount,
      'MaximumDiscountAmount': instance.maximumDiscountAmount,
      'ExpiresAt': instance.expiresAt?.toIso8601String(),
      'FirstOrderOnly': instance.firstOrderOnly,
      'ApplicabilityScope': instance.applicabilityScope,
    };

_CouponError _$CouponErrorFromJson(Map<String, dynamic> json) => _CouponError(
  code: json['Code'] as String,
  message: json['Message'] as String,
);

Map<String, dynamic> _$CouponErrorToJson(_CouponError instance) =>
    <String, dynamic>{'Code': instance.code, 'Message': instance.message};

_CouponBreakdown _$CouponBreakdownFromJson(Map<String, dynamic> json) =>
    _CouponBreakdown(
      applied: json['Applied'] as bool? ?? false,
      couponCode: json['CouponCode'] as String?,
      couponError: json['CouponError'] == null
          ? null
          : CouponError.fromJson(json['CouponError'] as Map<String, dynamic>),
      totals: json['Totals'] == null
          ? null
          : OrderTotals.fromJson(json['Totals'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CouponBreakdownToJson(_CouponBreakdown instance) =>
    <String, dynamic>{
      'Applied': instance.applied,
      'CouponCode': instance.couponCode,
      'CouponError': instance.couponError?.toJson(),
      'Totals': instance.totals?.toJson(),
    };
