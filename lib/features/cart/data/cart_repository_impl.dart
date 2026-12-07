import '../../../core/network/api_client.dart';
import '../../product/domain/entities/attribute_selection.dart';
import '../domain/entities/cart.dart';
import '../domain/repositories/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  const CartRepositoryImpl(this._api);

  final ApiClient _api;

  static Cart _cart(ApiResponse response) => Cart.fromJson(response.object);

  @override
  Future<Cart> getCart() async => _cart(await _api.get('/shoppingcart'));

  @override
  Future<String> add(
    int productId,
    int quantity,
    List<AttributeSelection> attributes,
  ) async {
    final response = await _api.post(
      '/shoppingcart/items',
      data: {
        'ProductId': productId,
        'Quantity': quantity,
        'Attributes': attributes.map((a) => a.toJson()).toList(),
      },
    );
    return response.message;
  }

  @override
  Future<Cart> setQuantity(String itemId, int quantity) async => _cart(
    await _api.put(
      '/shoppingcart/items/${Uri.encodeComponent(itemId)}',
      data: {'Quantity': quantity},
    ),
  );

  @override
  Future<Cart> remove(String itemId) async => _cart(
    await _api.delete('/shoppingcart/items/${Uri.encodeComponent(itemId)}'),
  );

  @override
  Future<Cart> clear() async => _cart(await _api.delete('/shoppingcart'));

  @override
  Future<Cart> applyCoupon(String code) async => _cart(
    await _api.post('/shoppingcart/applycoupon', data: {'CouponCode': code}),
  );

  @override
  Future<Cart> removeCoupon(String code) async => _cart(
    await _api.delete('/shoppingcart/coupon/${Uri.encodeComponent(code)}'),
  );
}
