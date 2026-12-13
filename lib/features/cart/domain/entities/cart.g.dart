// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Cart _$CartFromJson(Map<String, dynamic> json) => _Cart(
  items: json['Items'] == null ? const <LineItem>[] : _lines(json['Items']),
  formattedSubTotal: json['FormattedSubTotal'] as String?,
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
  totalShoppingCartProducts:
      (json['TotalShoppingCartProducts'] as num?)?.toInt() ?? 0,
  warnings: json['Warnings'] == null
      ? const <String>[]
      : _texts(json['Warnings']),
  isCheckoutAllowed: json['IsCheckoutAllowed'] as bool? ?? false,
);

Map<String, dynamic> _$CartToJson(_Cart instance) => <String, dynamic>{
  'Items': instance.items.map((e) => e.toJson()).toList(),
  'FormattedSubTotal': instance.formattedSubTotal,
  'TotalBeforeShipping': instance.totalBeforeShipping,
  'FormattedTotalBeforeShipping': instance.formattedTotalBeforeShipping,
  'AmountToOrderMinimum': instance.amountToOrderMinimum,
  'FormattedAmountToOrderMinimum': instance.formattedAmountToOrderMinimum,
  'FreeShippingOverAmount': instance.freeShippingOverAmount,
  'AmountToFreeShipping': instance.amountToFreeShipping,
  'FormattedAmountToFreeShipping': instance.formattedAmountToFreeShipping,
  'IsFreeShipping': instance.isFreeShipping,
  'TotalShoppingCartProducts': instance.totalShoppingCartProducts,
  'Warnings': instance.warnings,
  'IsCheckoutAllowed': instance.isCheckoutAllowed,
};

_LineItem _$LineItemFromJson(Map<String, dynamic> json) => _LineItem(
  id: _text(json['Id']),
  productId: json['ProductId'] == null ? 0 : _number(json['ProductId']),
  variantId: (json['VariantId'] as num?)?.toInt(),
  catalogProductId: (json['CatalogProductId'] as num?)?.toInt(),
  productSeName: json['ProductSeName'] as String?,
  productName: json['ProductName'] == null ? '' : _text(json['ProductName']),
  picture: json['Picture'] == null
      ? null
      : Picture.fromJson(json['Picture'] as Map<String, dynamic>),
  attributeInfo: json['AttributeInfo'] as String?,
  attributes: (json['Attributes'] as List<dynamic>?)
      ?.map((e) => AttributeSelection.fromJson(e as Map<String, dynamic>))
      .toList(),
  formattedUnitPrice: json['FormattedUnitPrice'] as String?,
  formattedSubTotal: json['FormattedSubTotal'] as String?,
  quantity: (json['Quantity'] as num?)?.toInt() ?? 1,
  orderMinimumQuantity: (json['OrderMinimumQuantity'] as num?)?.toInt() ?? 1,
  orderMaximumQuantity: (json['OrderMaximumQuantity'] as num?)?.toInt(),
  warnings: json['Warnings'] == null
      ? const <String>[]
      : _texts(json['Warnings']),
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
  'Quantity': instance.quantity,
  'OrderMinimumQuantity': instance.orderMinimumQuantity,
  'OrderMaximumQuantity': instance.orderMaximumQuantity,
  'Warnings': instance.warnings,
  'InStock': instance.inStock,
};
