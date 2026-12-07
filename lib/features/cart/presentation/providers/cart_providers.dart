import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/session/session.dart';
import '../../../product/domain/entities/attribute_selection.dart';
import '../../cart_injection.dart';
import '../../domain/entities/cart.dart';
import '../../domain/repositories/cart_repository.dart';

part 'cart_providers.g.dart';

@Riverpod(keepAlive: true)
class CartController extends _$CartController {
  /// Changes run one after another, so an older answer never replaces a newer
  /// cart.
  Future<void> _queue = Future.value();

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
  ) => _enqueue(() async {
    final message = await _repository.add(productId, quantity, attributes);
    // Adding answers with a count only, so read the cart again.
    ref.invalidateSelf();
    return message;
  });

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
  void reload() => ref.invalidateSelf();

  Future<void> _change(Future<Cart> Function() action) => _enqueue(() async {
    try {
      final cart = await action();
      if (ref.mounted) state = AsyncData(cart);
    } catch (_) {
      // The cart may have changed elsewhere; show what the server has.
      if (ref.mounted) ref.invalidateSelf();
      rethrow;
    }
  });

  Future<T> _enqueue<T>(Future<T> Function() action) {
    final result = _queue.then((_) => action());
    _queue = result.then((_) {}, onError: (_) {});
    return result;
  }
}

/// The number on the cart tab.
@riverpod
int cartCount(Ref ref) =>
    ref.watch(cartControllerProvider).value?.totalShoppingCartProducts ?? 0;
