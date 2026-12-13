// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_totals.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderTotals _$OrderTotalsFromJson(Map<String, dynamic> json) => _OrderTotals(
  currency: json['currency'] as String? ?? 'BDT',
  itemsSubtotal: json['itemsSubtotal'] as String? ?? '0.00',
  productDiscountTotal: json['productDiscountTotal'] as String? ?? '0.00',
  couponDiscountTotal: json['couponDiscountTotal'] as String? ?? '0.00',
  itemsTotal: json['itemsTotal'] as String? ?? '0.00',
  shippingSubtotal: json['shippingSubtotal'] as String?,
  shippingDiscountTotal: json['shippingDiscountTotal'] as String?,
  shippingTotal: json['shippingTotal'] as String?,
  feeTotal: json['feeTotal'] as String? ?? '0.00',
  discountTotal: json['discountTotal'] as String?,
  grandTotal: json['grandTotal'] as String?,
  isFinal: json['isFinal'] as bool? ?? false,
);

Map<String, dynamic> _$OrderTotalsToJson(_OrderTotals instance) =>
    <String, dynamic>{
      'currency': instance.currency,
      'itemsSubtotal': instance.itemsSubtotal,
      'productDiscountTotal': instance.productDiscountTotal,
      'couponDiscountTotal': instance.couponDiscountTotal,
      'itemsTotal': instance.itemsTotal,
      'shippingSubtotal': instance.shippingSubtotal,
      'shippingDiscountTotal': instance.shippingDiscountTotal,
      'shippingTotal': instance.shippingTotal,
      'feeTotal': instance.feeTotal,
      'discountTotal': instance.discountTotal,
      'grandTotal': instance.grandTotal,
      'isFinal': instance.isFinal,
    };
