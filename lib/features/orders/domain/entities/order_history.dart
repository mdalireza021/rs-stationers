import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_history.freezed.dart';
part 'order_history.g.dart';

@freezed
abstract class OrderHistory with _$OrderHistory {
  const OrderHistory._();

  const factory OrderHistory({
    @Default(<OrderEntry>[]) List<OrderEntry> orders,
    @Default(1) int pageNumber,
    @Default(0) int totalPages,
  }) = _OrderHistory;

  factory OrderHistory.fromJson(Map<String, dynamic> json) =>
      _$OrderHistoryFromJson(json);

  bool get hasMore => pageNumber < totalPages;
}

@freezed
abstract class OrderEntry with _$OrderEntry {
  const factory OrderEntry({
    required int orderId,
    String? customOrderNumber,
    DateTime? createdOn,
    String? status,
    String? statusName,
    String? paymentMethodName,
    String? orderStatus,
    String? shippingStatus,
    @Default(0) int itemCount,
    String? formattedOrderTotal,
  }) = _OrderEntry;

  factory OrderEntry.fromJson(Map<String, dynamic> json) =>
      _$OrderEntryFromJson(json);
}

@freezed
abstract class ReorderResult with _$ReorderResult {
  const factory ReorderResult({
    @Default(0) int addedProducts,
    @Default(<String>[]) List<String> warnings,
  }) = _ReorderResult;

  factory ReorderResult.fromJson(Map<String, dynamic> json) =>
      _$ReorderResultFromJson(json);
}
