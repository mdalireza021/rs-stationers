import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/utils/settled.dart';
import '../../../../core/session/session.dart';
import '../../../../core/utils/serial_queue.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../product/domain/entities/attribute_selection.dart';
import '../../cart_injection.dart';
import '../../domain/entities/cart.dart';
import '../../domain/repositories/cart_repository.dart';

part 'cart_providers.g.dart';

@Riverpod(keepAlive: true)
class CartController extends _$CartController {
  final _queue = SerialQueue();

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

  Future<void> setQuantity(String itemId, int quantity) =>
      _change(() => _repository.setQuantity(itemId, quantity));

  Future<void> remove(String itemId) =>
      _change(() => _repository.remove(itemId));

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

/// The number on the cart tab.
@riverpod
int cartCount(Ref ref) =>
    ref.watch(cartControllerProvider).current?.totalShoppingCartProducts ?? 0;
