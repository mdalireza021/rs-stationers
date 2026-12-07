import '../../../core/network/api_client.dart';
import '../../product/domain/entities/attribute_selection.dart';
import '../domain/entities/wishlist.dart';
import '../domain/repositories/wishlist_repository.dart';

class WishlistRepositoryImpl implements WishlistRepository {
  const WishlistRepositoryImpl(this._api);

  final ApiClient _api;

  static Wishlist _wishlist(ApiResponse response) =>
      Wishlist.fromJson(response.object);

  static String _item(String id) =>
      '/wishlist/items/${Uri.encodeComponent(id)}';

  @override
  Future<Wishlist> getWishlist() async =>
      _wishlist(await _api.get('/wishlist'));

  @override
  Future<void> add(
    int productId,
    int quantity,
    List<AttributeSelection> attributes,
  ) async {
    await _api.post(
      '/wishlist/items',
      data: {
        'ProductId': productId,
        'Quantity': quantity,
        'Attributes': attributes.map((a) => a.toJson()).toList(),
      },
    );
  }

  @override
  Future<Wishlist> remove(String itemId) async =>
      _wishlist(await _api.delete(_item(itemId)));

  @override
  Future<Wishlist> moveToCart(String itemId) async =>
      _wishlist(await _api.post('${_item(itemId)}/movetocart'));
}
