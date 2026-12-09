import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/utils/settled.dart';
import '../../../../core/session/session.dart';
import '../../../../core/utils/serial_queue.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../product/domain/entities/attribute_selection.dart';
import '../../../wishlist/presentation/providers/wishlist_providers.dart';
import '../../cart_injection.dart';
import '../../domain/entities/cart.dart';
import '../../domain/repositories/cart_repository.dart';
import 'quick_cart_providers.dart';

part 'cart_providers.g.dart';

/// Cart writes and re-reads run one at a time, whether they come from the cart
/// itself or from a product card.
@Riverpod(keepAlive: true)
SerialQueue cartQueue(Ref ref) => SerialQueue();

@Riverpod(keepAlive: true)
class CartController extends _$CartController {
  SerialQueue get _queue => ref.read(cartQueueProvider);

  CartRepository get _repository => ref.read(cartRepositoryProvider);

  @override
  Future<Cart> build() {
    ref.watch(sessionProvider);
    return ref.watch(cartRepositoryProvider).getCart();
  }

  /// Returns the server's confirmation message.
  Future<String> add(
    int productId,
    int quantity,
    List<AttributeSelection> attributes,
  ) {
    final added = _queue.add(
      () => _repository.add(productId, quantity, attributes),
      // Adding answers with a count only, so read the cart again.
      hold: _reread,
    );
    _syncCards();
    return added;
  }

  Future<void> setQuantity(String itemId, int quantity) =>
      _change(() => _repository.setQuantity(itemId, quantity));

  Future<void> remove(String itemId) =>
      _change(() => _repository.remove(itemId));

  Future<void> moveToWishlist(String itemId) async {
    await _change(() => _repository.moveToWishlist(itemId));
    if (ref.mounted) ref.read(wishlistControllerProvider.notifier).reload();
  }

  Future<void> clear() => _change(_repository.clear);

  Future<void> applyCoupon(String code) =>
      _change(() => _repository.applyCoupon(code));

  Future<void> removeCoupon(String code) =>
      _change(() => _repository.removeCoupon(code));

  /// Reads the cart again, for example after an order.
  Future<void> reload() {
    final read = refresh();
    _syncCards();
    return read;
  }

  /// [reload] without the product cards, for a change one of them made.
  Future<void> refresh() => settled(_queue.add(_reread));

  /// Queued behind whatever changed the cart, so it reads the result.
  void _syncCards() => ref.read(quickCartControllerProvider.notifier).reload();

  Future<void> _change(Future<Cart> Function() action) {
    var failed = false;
    final changed = _queue.add(
      () async {
        try {
          final cart = await action();
          if (ref.mounted) state = AsyncData(cart);
        } catch (_) {
          failed = true;
          rethrow;
        }
      },
      // The cart may have changed elsewhere; show what the server has.
      hold: () async {
        if (failed) await _reread();
      },
    );
    _syncCards();
    return changed;
  }

  Future<void> _reread() async {
    if (!ref.mounted) return;
    ref.invalidateSelf();
    await future;
  }
}

/// The number on the cart tab: what the server said last, whether it answered
/// the cart or a product card.
@riverpod
class CartCount extends _$CartCount {
  @override
  int build() {
    ref.watch(sessionProvider);
    final cart = cartControllerProvider.select(
      (value) => value.current?.totalShoppingCartProducts,
    );
    final cards = quickCartControllerProvider.select(
      (value) => value.current?.total,
    );
    void take(int? _, int? total) {
      if (total != null) state = total;
    }

    ref.listen<int?>(cart, take);
    ref.listen<int?>(cards, take);
    return ref.read(cards) ?? ref.read(cart) ?? 0;
  }
}
