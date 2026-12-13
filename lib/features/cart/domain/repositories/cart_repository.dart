import '../entities/cart.dart';

/// Methods throw a `Failure` when they cannot complete. Every change returns
/// the whole cart, except [addVariant].
abstract interface class CartRepository {
  Future<Cart> getCart();

  /// Returns the server's confirmation message.
  Future<String> addVariant(int variantId, int quantity);

  Future<Cart> setQuantity(String itemId, int quantity);

  Future<Cart> remove(String itemId);

  Future<Cart> moveToWishlist(String itemId);

  Future<Cart> clear();
}
