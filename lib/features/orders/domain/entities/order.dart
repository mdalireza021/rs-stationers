import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../addresses/domain/entities/address.dart';
import 'order_totals.dart';

part 'order.freezed.dart';
part 'order.g.dart';

/// A checkout summary, or a placed order (which also has an id and statuses).
@freezed
abstract class Order with _$Order {
  const factory Order({
    int? orderId,
    String? customOrderNumber,
    DateTime? createdOn,
    String? status,
    String? statusName,
    @Default(<OrderStatusStep>[]) List<OrderStatusStep> statusHistory,
    String? orderStatus,
    String? paymentStatus,
    String? shippingStatus,

    /// The amounts as the server worked them out. Null from an older server.
    OrderTotals? totals,
    String? formattedSubTotal,
    num? subTotalDiscount,
    String? formattedSubTotalDiscount,
    String? formattedShipping,
    num? paymentMethodAdditionalFee,
    String? formattedPaymentMethodAdditionalFee,
    num? discount,
    String? formattedDiscount,
    required num orderTotal,
    String? formattedOrderTotal,
    @Default(<OrderDiscount>[]) List<OrderDiscount> discounts,
    @Default(<OrderItem>[]) List<OrderItem> items,
    Address? shippingAddress,
    Address? billingAddress,
    String? shippingMethodName,
    @Default(false) bool isFreeShipping,

    /// Only on a checkout summary: sent back to place the order.
    String? shippingQuote,
    DateTime? shippingQuoteExpiresAt,
    String? paymentMethodName,
    String? customerNote,
    @Default(<OrderNote>[]) List<OrderNote> notes,
    @Default(false) bool isCancellable,
    @Default(false) bool isInvoiceAvailable,
  }) = _Order;

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);
}

@freezed
abstract class OrderStatusStep with _$OrderStatusStep {
  const factory OrderStatusStep({
    required String status,
    required String statusName,
    DateTime? date,
    @Default(false) bool isCompleted,
  }) = _OrderStatusStep;

  factory OrderStatusStep.fromJson(Map<String, dynamic> json) =>
      _$OrderStatusStepFromJson(json);
}

@freezed
abstract class OrderItem with _$OrderItem {
  const factory OrderItem({
    int? variantId,
    int? catalogProductId,
    String? variantTitle,
    String? sku,
    String? productSeName,
    required String productName,
    String? pictureUrl,
    String? attributeInfo,
    @Default(1) int quantity,
    String? formattedUnitPrice,
    String? formattedSubTotal,
  }) = _OrderItem;

  factory OrderItem.fromJson(Map<String, dynamic> json) =>
      _$OrderItemFromJson(json);
}

@freezed
abstract class OrderDiscount with _$OrderDiscount {
  const factory OrderDiscount({
    String? name,
    String? couponCode,
    String? formattedAmount,
  }) = _OrderDiscount;

  factory OrderDiscount.fromJson(Map<String, dynamic> json) =>
      _$OrderDiscountFromJson(json);
}

@freezed
abstract class OrderNote with _$OrderNote {
  const factory OrderNote({required String note, DateTime? createdOn}) =
      _OrderNote;

  factory OrderNote.fromJson(Map<String, dynamic> json) =>
      _$OrderNoteFromJson(json);
}
