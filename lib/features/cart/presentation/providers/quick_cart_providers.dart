import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/session/session.dart';
import '../../../../core/utils/settled.dart';
import '../../../../core/widgets/async_view.dart';
import '../../cart_injection.dart';
import '../../domain/entities/cart_products.dart';
import 'cart_providers.dart';

part 'quick_cart_providers.g.dart';

/// What the product cards show.
class QuickCart {
  const QuickCart({
    this.confirmed = const {},
    this.total = 0,
    this.targets = const {},
  });

  factory QuickCart.of(
    CartProducts products, {
    Map<int, int> targets = const {},
  }) => QuickCart(
    confirmed: {for (final item in products.items) item.productId: item},
    total: products.totalShoppingCartProducts,
    targets: targets,
  );

  /// What the server last said, by product id.
  final Map<int, CartProduct> confirmed;

  /// The server's count for the badge.
  final int total;

  /// Quantities asked for and not yet confirmed.
  final Map<int, int> targets;

  int quantityOf(int productId) =>
      targets[productId] ?? confirmed[productId]?.quantity ?? 0;

  bool needsDetails(int productId) =>
      confirmed[productId]?.redirectToProductDetails ?? false;

  QuickCart aim(int productId, int quantity) => QuickCart(
    confirmed: confirmed,
    total: total,
    targets: {...targets, productId: quantity},
  );

  /// Back to what the server last said.
  QuickCart drop(int productId) => QuickCart(
    confirmed: confirmed,
    total: total,
    targets: {...targets}..remove(productId),
  );

  /// Takes the answer to sending [sent]. A newer target stays on screen.
  QuickCart confirm(CartProductUpdate update, {required int sent}) {
    final id = update.productId;
    final next = QuickCart(
      confirmed: {
        ...confirmed,
        id: CartProduct(
          productId: id,
          quantity: update.quantity,
          redirectToProductDetails: update.redirectToProductDetails,
        ),
      },
      total: update.totalShoppingCartProducts,
      targets: targets,
    );
    return targets[id] == sent || update.redirectToProductDetails
        ? next.drop(id)
        : next;
  }
}

@Riverpod(keepAlive: true)
class QuickCartController extends _$QuickCartController {
  /// Products whose target is being sent.
  final _sending = <int>{};

  @override
  Future<QuickCart> build() async {
    ref.watch(sessionProvider);
    _sending.clear();
    return QuickCart.of(await ref.watch(cartRepositoryProvider).getProducts());
  }

  /// Shows [quantity] at once, then sends it. There is one request at a time
  /// per product: taps made meanwhile only move the target, and the latest one
  /// is sent next.
  ///
  /// Completes with true when the product has options, which are chosen on its
  /// page. Throws a `Failure` when refused. Only the call that started sending
  /// hears the outcome.
  Future<bool> setQuantity(int productId, int quantity) async {
    final cart = state.current;
    if (cart == null) return false;
    state = AsyncData(cart.aim(productId, quantity));
    if (!_sending.add(productId)) return false;

    final session = ref.read(sessionProvider);
    // Taps never carry over to whoever shops next.
    bool gone() => !ref.mounted || ref.read(sessionProvider) != session;
    try {
      while (true) {
        final update = await ref.read(cartQueueProvider).add(() async {
          final target = gone() ? null : state.current?.targets[productId];
          if (target == null) return null;
          final update = await ref
              .read(cartRepositoryProvider)
              .setProductQuantity(productId, target);
          final latest = gone() ? null : state.current;
          if (latest == null) return null;
          state = AsyncData(latest.confirm(update, sent: target));
          return update;
        });
        if (update == null) return false;
        if (update.redirectToProductDetails) return true;
        if (state.current?.targets[productId] == null) return false;
      }
    } catch (_) {
      final latest = gone() ? null : state.current;
      if (latest != null) {
        state = AsyncData(latest.drop(productId));
        // The request may have arrived, or the stock may have changed.
        reload();
      }
      rethrow;
    } finally {
      if (!gone()) {
        _sending.remove(productId);
        // Once the taps settle, the cart page needs the new lines and totals.
        if (_sending.isEmpty) {
          ref.read(cartControllerProvider.notifier).refresh();
        }
      }
    }
  }

  /// Reads the quantities again. A failure keeps what is shown.
  Future<void> reload() => settled(
    ref.read(cartQueueProvider).add<void>(() async {
      // A first load still on its way must not land on top of this one.
      await settled(future);
      if (!ref.mounted) return;
      final session = ref.read(sessionProvider);
      final products = await ref.read(cartRepositoryProvider).getProducts();
      if (!ref.mounted || ref.read(sessionProvider) != session) return;
      state = AsyncData(
        QuickCart.of(products, targets: state.current?.targets ?? const {}),
      );
    }),
  );
}
