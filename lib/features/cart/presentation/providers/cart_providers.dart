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
  ) => _queue.add(
    () => _repository.add(productId, quantity, attributes),
    // Adding answers with a count only, so read the cart again.
    hold: _reread,
  );

  Future<String> addVariant(int variantId, int quantity) => _queue.add(
    () => _repository.addVariant(variantId, quantity),
    hold: _reread,
  );

  /// Brings the variant's line to the quantity [wanted] answers when this
  /// change's turn comes; 0 removes it. Completes with what was asked, or null
  /// when [wanted] has nothing more to ask.
  Future<int?> setVariantQuantity(int variantId, int? Function() wanted) {
    var failed = false;
    return _queue.add(
      () async {
        final quantity = wanted();
        if (quantity == null) return null;
        try {
          final line = (await future).variantLine(variantId);
          if (line == null) {
            if (quantity > 0) {
              await _repository.addVariant(variantId, quantity);
              // The card needs the new line before it stops showing its own
              // number. Failing to read it is not failing to add.
              await settled(_reread());
            }
          } else {
            final cart = quantity == 0
                ? await _repository.remove(line.id)
                : await _repository.setQuantity(line.id, quantity);
            if (ref.mounted) state = AsyncData(cart);
          }
        } catch (_) {
          failed = true;
          rethrow;
        }
        return quantity;
      },
      hold: () async {
        if (failed) await _reread();
      },
    );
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
  Future<void> reload() => settled(_queue.add(_reread));

  Future<void> _change(Future<Cart> Function() action) {
    var failed = false;
    return _queue.add(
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
  }

  Future<void> _reread() async {
    if (!ref.mounted) return;
    ref.invalidateSelf();
    await future;
  }
}

/// The number on the cart tab: what the server said last.
@riverpod
class CartCount extends _$CartCount {
  @override
  int build() {
    ref.watch(sessionProvider);
    final cart = cartControllerProvider.select(
      (value) => value.current?.totalShoppingCartProducts,
    );
    ref.listen<int?>(cart, (_, total) {
      if (total != null) state = total;
    });
    return ref.read(cart) ?? 0;
  }
}
