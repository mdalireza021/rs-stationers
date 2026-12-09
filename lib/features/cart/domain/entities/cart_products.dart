import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_products.freezed.dart';
part 'cart_products.g.dart';

/// How many of each product the cart holds.
@freezed
abstract class CartProducts with _$CartProducts {
  const factory CartProducts({
    @Default(<CartProduct>[]) List<CartProduct> items,
    @Default(0) int totalShoppingCartProducts,
  }) = _CartProducts;

  factory CartProducts.fromJson(Map<String, dynamic> json) =>
      _$CartProductsFromJson(json);
}

@freezed
abstract class CartProduct with _$CartProduct {
  const factory CartProduct({
    required int productId,
    @Default(0) int quantity,
    // It has options, so only its own page can change it.
    @Default(false) bool redirectToProductDetails,
  }) = _CartProduct;

  factory CartProduct.fromJson(Map<String, dynamic> json) =>
      _$CartProductFromJson(json);
}

/// The answer to setting a product's quantity.
@freezed
abstract class CartProductUpdate with _$CartProductUpdate {
  const factory CartProductUpdate({
    required int productId,
    required int quantity,
    @Default(false) bool redirectToProductDetails,
    required int totalShoppingCartProducts,
  }) = _CartProductUpdate;

  factory CartProductUpdate.fromJson(Map<String, dynamic> json) =>
      _$CartProductUpdateFromJson(json);
}
