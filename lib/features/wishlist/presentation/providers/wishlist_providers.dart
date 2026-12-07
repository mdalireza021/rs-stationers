import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/session/session.dart';
import '../../../../core/utils/serial_queue.dart';
import '../../../cart/presentation/providers/cart_providers.dart';
import '../../../product/domain/entities/attribute_selection.dart';
import '../../domain/entities/wishlist.dart';
import '../../domain/repositories/wishlist_repository.dart';
import '../../wishlist_injection.dart';

part 'wishlist_providers.g.dart';

@Riverpod(keepAlive: true)
class WishlistController extends _$WishlistController {
  final _queue = SerialQueue();

  WishlistRepository get _repository => ref.read(wishlistRepositoryProvider);

  @override
  Future<Wishlist> build() {
    ref.watch(sessionProvider);
    return ref.watch(wishlistRepositoryProvider).getWishlist();
  }

  Future<void> add(
    int productId,
    int quantity,
    List<AttributeSelection> attributes,
  ) => _queue.add(() async {
    await _repository.add(productId, quantity, attributes);
    ref.invalidateSelf();
    await future;
  });

  Future<void> remove(String itemId) =>
      _change(() => _repository.remove(itemId));

  Future<void> moveToCart(String itemId) async {
    await _change(() => _repository.moveToCart(itemId));
    if (ref.mounted) ref.read(cartControllerProvider.notifier).reload();
  }

  Future<void> _change(Future<Wishlist> Function() action) =>
      _queue.add(() async {
        try {
          final wishlist = await action();
          if (ref.mounted) state = AsyncData(wishlist);
        } catch (_) {
          if (ref.mounted) ref.invalidateSelf();
          rethrow;
        }
      });
}
