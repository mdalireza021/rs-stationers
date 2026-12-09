import '../entities/order.dart';
import '../entities/order_history.dart';

/// Methods throw a `Failure` when they cannot complete.
abstract interface class OrderRepository {
  Future<OrderHistory> getHistory(int page);

  Future<Order> getOrder(int id);

  Future<Order> cancel(int id);

  /// The invoice as a PDF file.
  Future<List<int>> getInvoice(int id);

  /// Adds the order's products to the cart at today's prices.
  Future<ReorderResult> reorder(int id);
}
