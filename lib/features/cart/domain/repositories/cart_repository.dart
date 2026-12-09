import '../../../product/domain/entities/attribute_selection.dart';
import '../entities/cart.dart';
import '../entities/cart_products.dart';

/// Methods throw a `Failure` when they cannot complete. Every change returns
/// the whole cart, except [add] and [setProductQuantity].
abstract interface class CartRepository {
  Future<Cart> getCart();

  /// The quantity of each product in the cart, for the product cards.
  Future<CartProducts> getProducts();

  /// Sets the new total of a product without options; 0 removes it.
  Future<CartProductUpdate> setProductQuantity(int productId, int quantity);

  /// Returns the server's confirmation message.
  Future<String> add(
    int productId,
    int quantity,
    List<AttributeSelection> attributes,
  );

  Future<Cart> setQuantity(String itemId, int quantity);

  Future<Cart> remove(String itemId);

  Future<Cart> moveToWishlist(String itemId);

  Future<Cart> clear();

  Future<Cart> applyCoupon(String code);

  Future<Cart> removeCoupon(String code);
}
