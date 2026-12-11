// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Cart _$CartFromJson(Map<String, dynamic> json) => _Cart(
  items:
      (json['Items'] as List<dynamic>?)
          ?.map((e) => LineItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <LineItem>[],
  formattedSubTotal: json['FormattedSubTotal'] as String?,
  subTotalDiscount: json['SubTotalDiscount'] as num?,
  formattedSubTotalDiscount: json['FormattedSubTotalDiscount'] as String?,
  totalBeforeShipping: json['TotalBeforeShipping'] as num?,
  formattedTotalBeforeShipping: json['FormattedTotalBeforeShipping'] as String?,
  amountToOrderMinimum: json['AmountToOrderMinimum'] as num?,
  formattedAmountToOrderMinimum:
      json['FormattedAmountToOrderMinimum'] as String?,
  freeShippingOverAmount: json['FreeShippingOverAmount'] as num?,
  amountToFreeShipping: json['AmountToFreeShipping'] as num?,
  formattedAmountToFreeShipping:
      json['FormattedAmountToFreeShipping'] as String?,
  isFreeShipping: json['IsFreeShipping'] as bool? ?? false,
  appliedCoupons:
      (json['AppliedCoupons'] as List<dynamic>?)
          ?.map((e) => AppliedCoupon.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AppliedCoupon>[],
  totalShoppingCartProducts:
      (json['TotalShoppingCartProducts'] as num?)?.toInt() ?? 0,
  warnings:
      (json['Warnings'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  isCheckoutAllowed: json['IsCheckoutAllowed'] as bool? ?? false,
);

Map<String, dynamic> _$CartToJson(_Cart instance) => <String, dynamic>{
  'Items': instance.items.map((e) => e.toJson()).toList(),
  'FormattedSubTotal': instance.formattedSubTotal,
  'SubTotalDiscount': instance.subTotalDiscount,
  'FormattedSubTotalDiscount': instance.formattedSubTotalDiscount,
  'TotalBeforeShipping': instance.totalBeforeShipping,
  'FormattedTotalBeforeShipping': instance.formattedTotalBeforeShipping,
  'AmountToOrderMinimum': instance.amountToOrderMinimum,
  'FormattedAmountToOrderMinimum': instance.formattedAmountToOrderMinimum,
  'FreeShippingOverAmount': instance.freeShippingOverAmount,
  'AmountToFreeShipping': instance.amountToFreeShipping,
  'FormattedAmountToFreeShipping': instance.formattedAmountToFreeShipping,
  'IsFreeShipping': instance.isFreeShipping,
  'AppliedCoupons': instance.appliedCoupons.map((e) => e.toJson()).toList(),
  'TotalShoppingCartProducts': instance.totalShoppingCartProducts,
  'Warnings': instance.warnings,
  'IsCheckoutAllowed': instance.isCheckoutAllowed,
};

_LineItem _$LineItemFromJson(Map<String, dynamic> json) => _LineItem(
  id: json['Id'] as String,
  productId: (json['ProductId'] as num).toInt(),
  variantId: (json['VariantId'] as num?)?.toInt(),
  catalogProductId: (json['CatalogProductId'] as num?)?.toInt(),
  productSeName: json['ProductSeName'] as String?,
  productName: json['ProductName'] as String,
  picture: json['Picture'] == null
      ? null
      : Picture.fromJson(json['Picture'] as Map<String, dynamic>),
  attributeInfo: json['AttributeInfo'] as String?,
  attributes: (json['Attributes'] as List<dynamic>?)
      ?.map((e) => AttributeSelection.fromJson(e as Map<String, dynamic>))
      .toList(),
  formattedUnitPrice: json['FormattedUnitPrice'] as String?,
  formattedSubTotal: json['FormattedSubTotal'] as String?,
  discount: json['Discount'] as num?,
  formattedDiscount: json['FormattedDiscount'] as String?,
  quantity: (json['Quantity'] as num?)?.toInt() ?? 1,
  orderMinimumQuantity: (json['OrderMinimumQuantity'] as num?)?.toInt() ?? 1,
  orderMaximumQuantity: (json['OrderMaximumQuantity'] as num?)?.toInt(),
  warnings:
      (json['Warnings'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  inStock: json['InStock'] as bool? ?? true,
);

Map<String, dynamic> _$LineItemToJson(_LineItem instance) => <String, dynamic>{
  'Id': instance.id,
  'ProductId': instance.productId,
  'VariantId': instance.variantId,
  'CatalogProductId': instance.catalogProductId,
  'ProductSeName': instance.productSeName,
  'ProductName': instance.productName,
  'Picture': instance.picture?.toJson(),
  'AttributeInfo': instance.attributeInfo,
  'Attributes': instance.attributes?.map((e) => e.toJson()).toList(),
  'FormattedUnitPrice': instance.formattedUnitPrice,
  'FormattedSubTotal': instance.formattedSubTotal,
  'Discount': instance.discount,
  'FormattedDiscount': instance.formattedDiscount,
  'Quantity': instance.quantity,
  'OrderMinimumQuantity': instance.orderMinimumQuantity,
  'OrderMaximumQuantity': instance.orderMaximumQuantity,
  'Warnings': instance.warnings,
  'InStock': instance.inStock,
};

_AppliedCoupon _$AppliedCouponFromJson(Map<String, dynamic> json) =>
    _AppliedCoupon(
      couponCode: json['CouponCode'] as String,
      discountName: json['DiscountName'] as String?,
      isValid: json['IsValid'] as bool? ?? true,
      message: json['Message'] as String?,
    );

Map<String, dynamic> _$AppliedCouponToJson(_AppliedCoupon instance) =>
    <String, dynamic>{
      'CouponCode': instance.couponCode,
      'DiscountName': instance.discountName,
      'IsValid': instance.isValid,
      'Message': instance.message,
    };
