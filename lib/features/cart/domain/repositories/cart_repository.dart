import '../../../product/domain/entities/attribute_selection.dart';
import '../entities/cart.dart';

/// Methods throw a `Failure` when they cannot complete. Every change returns
/// the whole cart, except [add] and [addVariant].
abstract interface class CartRepository {
  Future<Cart> getCart();

  /// Returns the server's confirmation message.
  Future<String> add(
    int productId,
    int quantity,
    List<AttributeSelection> attributes,
  );

  /// Like [add], for a variant of the catalog.
  Future<String> addVariant(int variantId, int quantity);

  Future<Cart> setQuantity(String itemId, int quantity);

  Future<Cart> remove(String itemId);

  Future<Cart> moveToWishlist(String itemId);

  Future<Cart> clear();

  Future<Cart> applyCoupon(String code);

  Future<Cart> removeCoupon(String code);
}
