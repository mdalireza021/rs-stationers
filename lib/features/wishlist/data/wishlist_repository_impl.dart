import '../../../core/network/api_client.dart';
import '../../../core/network/endpoints.dart';
import '../../product/domain/entities/attribute_selection.dart';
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
  Future<void> add(
    int productId,
    int quantity,
    List<AttributeSelection> attributes,
  ) async {
    await _api.post(
      Endpoints.wishlistItems,
      data: {
        'ProductId': productId,
        'Quantity': quantity,
        'Attributes': attributes.map((a) => a.toJson()).toList(),
      },
    );
  }

  @override
  Future<Wishlist> remove(String itemId) async =>
      _wishlist(await _api.delete(Endpoints.wishlistItem(itemId)));

  @override
  Future<Wishlist> moveToCart(String itemId) async =>
      _wishlist(await _api.post(Endpoints.moveToCart(itemId)));
}
