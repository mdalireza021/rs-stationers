import '../../../product/domain/entities/attribute_selection.dart';
import '../entities/wishlist.dart';

/// Methods throw a `Failure` when they cannot complete.
abstract interface class WishlistRepository {
  Future<Wishlist> getWishlist();

  Future<void> add(
    int productId,
    int quantity,
    List<AttributeSelection> attributes,
  );

  Future<Wishlist> remove(String itemId);

  Future<Wishlist> moveToCart(String itemId);
}
