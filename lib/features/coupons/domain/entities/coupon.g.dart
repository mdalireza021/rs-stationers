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

_CouponLine _$CouponLineFromJson(Map<String, dynamic> json) => _CouponLine(
  variantId: (json['VariantId'] as num).toInt(),
  productId: (json['ProductId'] as num?)?.toInt() ?? 0,
  quantity: (json['Quantity'] as num?)?.toInt() ?? 1,
  lineSubTotal: json['LineSubTotal'] as num? ?? 0,
  discountAmount: json['DiscountAmount'] as num? ?? 0,
  eligible: json['Eligible'] as bool? ?? false,
);

Map<String, dynamic> _$CouponLineToJson(_CouponLine instance) =>
    <String, dynamic>{
      'VariantId': instance.variantId,
      'ProductId': instance.productId,
      'Quantity': instance.quantity,
      'LineSubTotal': instance.lineSubTotal,
      'DiscountAmount': instance.discountAmount,
      'Eligible': instance.eligible,
    };

_CouponBreakdown _$CouponBreakdownFromJson(Map<String, dynamic> json) =>
    _CouponBreakdown(
      applied: json['Applied'] as bool? ?? false,
      couponCode: json['CouponCode'] as String?,
      name: json['Name'] as String?,
      description: json['Description'] as String?,
      discountType: json['DiscountType'] as String?,
      discountValue: json['DiscountValue'] as num?,
      expiresAt: json['ExpiresAt'] == null
          ? null
          : DateTime.parse(json['ExpiresAt'] as String),
      subTotal: json['SubTotal'] as num? ?? 0,
      eligibleSubTotal: json['EligibleSubTotal'] as num? ?? 0,
      discountAmount: json['DiscountAmount'] as num? ?? 0,
      shippingDiscount: json['ShippingDiscount'] as num? ?? 0,
      shippingCharge: json['ShippingCharge'] as num?,
      shippingPending: json['ShippingPending'] as bool? ?? false,
      taxAmount: json['TaxAmount'] as num? ?? 0,
      paymentFee: json['PaymentFee'] as num? ?? 0,
      payableAmount: json['PayableAmount'] as num? ?? 0,
      items:
          (json['Items'] as List<dynamic>?)
              ?.map((e) => CouponLine.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <CouponLine>[],
      couponError: json['CouponError'] == null
          ? null
          : CouponError.fromJson(json['CouponError'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CouponBreakdownToJson(_CouponBreakdown instance) =>
    <String, dynamic>{
      'Applied': instance.applied,
      'CouponCode': instance.couponCode,
      'Name': instance.name,
      'Description': instance.description,
      'DiscountType': instance.discountType,
      'DiscountValue': instance.discountValue,
      'ExpiresAt': instance.expiresAt?.toIso8601String(),
      'SubTotal': instance.subTotal,
      'EligibleSubTotal': instance.eligibleSubTotal,
      'DiscountAmount': instance.discountAmount,
      'ShippingDiscount': instance.shippingDiscount,
      'ShippingCharge': instance.shippingCharge,
      'ShippingPending': instance.shippingPending,
      'TaxAmount': instance.taxAmount,
      'PaymentFee': instance.paymentFee,
      'PayableAmount': instance.payableAmount,
      'Items': instance.items.map((e) => e.toJson()).toList(),
      'CouponError': instance.couponError?.toJson(),
    };
