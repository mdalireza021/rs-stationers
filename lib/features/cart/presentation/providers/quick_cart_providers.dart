import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/session/session.dart';
import 'cart_providers.dart';

part 'quick_cart_providers.g.dart';

/// The quantities asked for on product cards and not yet confirmed, by variant
/// id. What is confirmed is in the cart itself.
@Riverpod(keepAlive: true)
class QuickCartController extends _$QuickCartController {
  /// Variants whose target is being sent.
  final _sending = <int>{};

  @override
  Map<int, int> build() {
    ref.watch(sessionProvider);
    _sending.clear();
    return const {};
  }

  /// Shows [quantity] at once, then sends it. There is one request at a time
  /// per variant: taps made meanwhile only move the target, and the latest one
  /// is sent next.
  ///
  /// Throws a `Failure` when refused. Only the call that started sending hears
  /// the outcome.
  Future<void> setQuantity(int variantId, int quantity) async {
    state = {...state, variantId: quantity};
    if (!_sending.add(variantId)) return;

    final session = ref.read(sessionProvider);
    // Taps never carry over to whoever shops next.
    bool gone() => !ref.mounted || ref.read(sessionProvider) != session;
    try {
      while (!gone() && state[variantId] != null) {
        final sent = await ref
            .read(cartControllerProvider.notifier)
            .setVariantQuantity(
              variantId,
              () => gone() ? null : state[variantId],
            );
        if (!gone() && state[variantId] == sent) _drop(variantId);
      }
    } catch (_) {
      if (!gone()) _drop(variantId);
      rethrow;
    } finally {
      if (!gone()) _sending.remove(variantId);
    }
  }

  void _drop(int variantId) => state = {...state}..remove(variantId);
}
