import '../../../core/error/failures.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/endpoints.dart';
import '../domain/entities/order.dart';
import '../domain/entities/order_history.dart';
import '../domain/repositories/order_repository.dart';

class OrderRepositoryImpl implements OrderRepository {
  const OrderRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<OrderHistory> getHistory(int page) async {
    final response = await _api.get(
      Endpoints.orderHistory,
      query: {'PageNumber': page, 'PageSize': 10},
    );
    return OrderHistory.fromJson(response.object);
  }

  @override
  Future<Order> getOrder(int id) async =>
      Order.fromJson((await _api.get(Endpoints.order(id))).object);

  @override
  Future<Order> cancel(int id) async =>
      Order.fromJson((await _api.post(Endpoints.cancelOrder(id))).object);

  @override
  Future<List<int>> getInvoice(int id) async {
    final bytes = await _api.getBytes(Endpoints.invoice(id));
    // Anything else saved as a PDF would only fail later, in the viewer.
    if (String.fromCharCodes(bytes.take(4)) != '%PDF') {
      throw const UnknownFailure('The server sent an unexpected answer.');
    }
    return bytes;
  }

  @override
  Future<ReorderResult> reorder(int id) async =>
      ReorderResult.fromJson((await _api.post(Endpoints.reorder(id))).object);
}
