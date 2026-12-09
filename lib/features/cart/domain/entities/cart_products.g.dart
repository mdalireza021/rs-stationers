// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_products.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CartProducts _$CartProductsFromJson(Map<String, dynamic> json) =>
    _CartProducts(
      items:
          (json['Items'] as List<dynamic>?)
              ?.map((e) => CartProduct.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <CartProduct>[],
      totalShoppingCartProducts:
          (json['TotalShoppingCartProducts'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$CartProductsToJson(_CartProducts instance) =>
    <String, dynamic>{
      'Items': instance.items.map((e) => e.toJson()).toList(),
      'TotalShoppingCartProducts': instance.totalShoppingCartProducts,
    };

_CartProduct _$CartProductFromJson(Map<String, dynamic> json) => _CartProduct(
  productId: (json['ProductId'] as num).toInt(),
  quantity: (json['Quantity'] as num?)?.toInt() ?? 0,
  redirectToProductDetails: json['RedirectToProductDetails'] as bool? ?? false,
);

Map<String, dynamic> _$CartProductToJson(_CartProduct instance) =>
    <String, dynamic>{
      'ProductId': instance.productId,
      'Quantity': instance.quantity,
      'RedirectToProductDetails': instance.redirectToProductDetails,
    };

_CartProductUpdate _$CartProductUpdateFromJson(
  Map<String, dynamic> json,
) => _CartProductUpdate(
  productId: (json['ProductId'] as num).toInt(),
  quantity: (json['Quantity'] as num).toInt(),
  redirectToProductDetails: json['RedirectToProductDetails'] as bool? ?? false,
  totalShoppingCartProducts: (json['TotalShoppingCartProducts'] as num).toInt(),
);

Map<String, dynamic> _$CartProductUpdateToJson(_CartProductUpdate instance) =>
    <String, dynamic>{
      'ProductId': instance.productId,
      'Quantity': instance.quantity,
      'RedirectToProductDetails': instance.redirectToProductDetails,
      'TotalShoppingCartProducts': instance.totalShoppingCartProducts,
    };
