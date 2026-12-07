import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/session/session.dart';
import '../../domain/entities/order.dart';
import '../../domain/entities/order_history.dart';
import '../../orders_injection.dart';

part 'order_providers.g.dart';

@riverpod
class OrderHistoryController extends _$OrderHistoryController {
  var _loadingMore = false;

  @override
  Future<OrderHistory> build() {
    ref.watch(sessionProvider);
    return ref.watch(orderRepositoryProvider).getHistory(1);
  }

  /// Appends the next page. Throws when it cannot be loaded.
  Future<void> loadMore() async {
    final current = state.value;
    if (_loadingMore ||
        state.isLoading ||
        current == null ||
        !current.hasMore) {
      return;
    }
    _loadingMore = true;
    try {
      final next = await ref
          .read(orderRepositoryProvider)
          .getHistory(current.pageNumber + 1);
      if (ref.mounted && identical(state.value, current)) {
        state = AsyncData(
          next.copyWith(orders: [...current.orders, ...next.orders]),
        );
      }
    } finally {
      _loadingMore = false;
    }
  }
}

@riverpod
class OrderDetails extends _$OrderDetails {
  @override
  Future<Order> build(int orderId) {
    ref.watch(sessionProvider);
    return ref.watch(orderRepositoryProvider).getOrder(orderId);
  }

  Future<void> cancel() async {
    try {
      final order = await ref.read(orderRepositoryProvider).cancel(orderId);
      if (!ref.mounted) return;
      state = AsyncData(order);
      ref.invalidate(orderHistoryControllerProvider);
    } catch (_) {
      // For example the store started processing it: show where it stands.
      if (ref.mounted) ref.invalidateSelf();
      rethrow;
    }
  }
}
