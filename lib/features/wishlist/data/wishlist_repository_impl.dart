import '../../../core/network/api_client.dart';
import '../../../core/network/endpoints.dart';
import '../domain/entities/wishlist.dart';
import '../domain/repositories/wishlist_repository.dart';

class WishlistRepositoryImpl implements WishlistRepository {
  const WishlistRepositoryImpl(this._api);

  final ApiClient _api;

  static Wishlist _wishlist(ApiResponse response) =>
      Wishlist.fromJson(response.object);

  @override
  Future<Wishlist> getWishlist() async =>
      _wishlist(await _api.get(Endpoints.wishlist));

  @override
  Future<Wishlist> remove(String itemId) async =>
      _wishlist(await _api.delete(Endpoints.wishlistItem(itemId)));

  @override
  Future<Wishlist> moveToCart(String itemId) async =>
      _wishlist(await _api.post(Endpoints.moveToCart(itemId)));
}
