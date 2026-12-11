import '../entities/wishlist.dart';

/// Methods throw a `Failure` when they cannot complete.
abstract interface class WishlistRepository {
  Future<Wishlist> getWishlist();

  Future<Wishlist> remove(String itemId);

  Future<Wishlist> moveToCart(String itemId);
}
