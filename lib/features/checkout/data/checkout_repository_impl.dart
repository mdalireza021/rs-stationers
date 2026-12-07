import '../../../core/network/api_client.dart';
import '../../../core/network/endpoints.dart';
import '../../orders/domain/entities/order.dart';
import '../domain/entities/shipping_estimate.dart';
import '../domain/repositories/checkout_repository.dart';

class CheckoutRepositoryImpl implements CheckoutRepository {
  const CheckoutRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<ShippingEstimate> estimateShipping(int districtId, int? cityId) async {
    final response = await _api.get(
      Endpoints.estimateShipping,
      query: {'DistrictId': districtId, 'CityId': cityId},
    );
    return ShippingEstimate.fromJson(response.object);
  }

  @override
  Future<Order> getSummary(Map<String, dynamic> body) async => Order.fromJson(
    (await _api.post(Endpoints.checkoutSummary, data: body)).object,
  );

  @override
  Future<Order> confirm(
    Map<String, dynamic> body,
    String idempotencyKey,
  ) async {
    final response = await _api.post(
      Endpoints.checkoutConfirm,
      data: body,
      headers: {'Idempotency-Key': idempotencyKey},
    );
    return Order.fromJson(response.object);
  }
}
