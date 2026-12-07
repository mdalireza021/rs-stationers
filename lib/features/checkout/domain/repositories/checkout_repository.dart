import '../../../orders/domain/entities/order.dart';
import '../entities/shipping_estimate.dart';

/// Methods throw a `Failure` when they cannot complete.
abstract interface class CheckoutRepository {
  Future<ShippingEstimate> estimateShipping(int districtId, int? cityId);

  /// What confirming [body] would order now. Changes nothing.
  Future<Order> getSummary(Map<String, dynamic> body);

  Future<Order> confirm(Map<String, dynamic> body, String idempotencyKey);
}
