import '../../../core/network/api_client.dart';
import '../../../core/network/endpoints.dart';
import '../../product/domain/entities/attribute_selection.dart';
import '../domain/entities/cart.dart';
import '../domain/entities/cart_products.dart';
import '../domain/repositories/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  const CartRepositoryImpl(this._api);

  final ApiClient _api;

  static Cart _cart(ApiResponse response) => Cart.fromJson(response.object);

  @override
  Future<Cart> getCart() async => _cart(await _api.get(Endpoints.cart));

  @override
  Future<CartProducts> getProducts() async =>
      CartProducts.fromJson((await _api.get(Endpoints.cartProducts)).object);

  @override
  Future<CartProductUpdate> setProductQuantity(
    int productId,
    int quantity,
  ) async => CartProductUpdate.fromJson(
    (await _api.put(
      Endpoints.cartProduct(productId),
      data: {'Quantity': quantity},
    )).object,
  );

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

  @override
  Future<Cart> applyCoupon(String code) async =>
      _cart(await _api.post(Endpoints.applyCoupon, data: {'CouponCode': code}));

  @override
  Future<Cart> removeCoupon(String code) async =>
      _cart(await _api.delete(Endpoints.coupon(code)));
}
