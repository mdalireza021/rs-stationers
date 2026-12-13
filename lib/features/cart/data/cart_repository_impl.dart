import 'package:flutter/foundation.dart';

import '../../../core/error/failures.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/endpoints.dart';
import '../../product/domain/entities/attribute_selection.dart';
import '../domain/entities/cart.dart';
import '../domain/repositories/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  const CartRepositoryImpl(this._api);

  final ApiClient _api;

  static Cart _cart(ApiResponse response) {
    try {
      return Cart.fromJson(response.object);
    } on Failure {
      rethrow;
    } catch (error, stackTrace) {
      debugPrint('Cart could not be read: $error\n$stackTrace');
      throw const UnknownFailure('The cart could not be read.');
    }
  }

  @override
  Future<Cart> getCart() async => _cart(await _api.get(Endpoints.cart));

  @override
  Future<String> add(
    int productId,
    int quantity,
    List<AttributeSelection> attributes,
  ) async {
    final response = await _api.post(
      Endpoints.cartItems,
      data: {
        'ProductId': productId,
        'Quantity': quantity,
        'Attributes': attributes.map((a) => a.toJson()).toList(),
      },
    );
    return response.message;
  }

  @override
  Future<String> addVariant(int variantId, int quantity) async {
    final response = await _api.post(
      Endpoints.cartItems,
      data: {'VariantId': variantId, 'Quantity': quantity},
    );
    return response.message;
  }

  @override
  Future<Cart> setQuantity(String itemId, int quantity) async => _cart(
    await _api.put(Endpoints.cartItem(itemId), data: {'Quantity': quantity}),
  );

  @override
  Future<Cart> remove(String itemId) async =>
      _cart(await _api.delete(Endpoints.cartItem(itemId)));

  @override
  Future<Cart> moveToWishlist(String itemId) async =>
      _cart(await _api.post(Endpoints.moveToWishlist(itemId)));

  @override
  Future<Cart> clear() async => _cart(await _api.delete(Endpoints.cart));
}
