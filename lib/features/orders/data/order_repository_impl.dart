import '../../../core/network/api_client.dart';
import '../domain/entities/order.dart';
import '../domain/entities/order_history.dart';
import '../domain/repositories/order_repository.dart';

class OrderRepositoryImpl implements OrderRepository {
  const OrderRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<OrderHistory> getHistory(int page) async {
    final response = await _api.get(
      '/order/history',
      query: {'PageNumber': page, 'PageSize': 10},
    );
    return OrderHistory.fromJson(response.object);
  }

  @override
  Future<Order> getOrder(int id) async =>
      Order.fromJson((await _api.get('/order/$id')).object);

  @override
  Future<Order> cancel(int id) async =>
      Order.fromJson((await _api.post('/order/$id/cancel')).object);

  @override
  Future<ReorderResult> reorder(int id) async =>
      ReorderResult.fromJson((await _api.post('/order/$id/reorder')).object);
}
