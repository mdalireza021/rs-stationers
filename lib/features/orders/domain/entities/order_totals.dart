import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_totals.freezed.dart';
part 'order_totals.g.dart';

/// The amounts of a cart, a checkout summary or an order, worked out by the
/// server. Money stays a string (`"2400.00"`): the app never adds, subtracts or
/// rounds it, it only shows it.
/// `Totals` is the one object whose keys are camelCase.
@freezed
abstract class OrderTotals with _$OrderTotals {
  // ignore: invalid_annotation_target
  @JsonSerializable(fieldRename: FieldRename.none)
  const factory OrderTotals({
    @Default('BDT') String currency,
    @Default('0.00') String itemsSubtotal,
    @Default('0.00') String productDiscountTotal,
    @Default('0.00') String couponDiscountTotal,
    @Default('0.00') String itemsTotal,

    /// The delivery amounts are null while there is no address to price.
    String? shippingSubtotal,
    String? shippingDiscountTotal,
    String? shippingTotal,
    @Default('0.00') String feeTotal,
    String? discountTotal,
    String? grandTotal,

    /// False while delivery is unknown: the total is not final.
    @Default(false) bool isFinal,
  }) = _OrderTotals;

  factory OrderTotals.fromJson(Map<String, dynamic> json) =>
      _$OrderTotalsFromJson(json);
}

extension OrderTotalsRows on OrderTotals {
  static bool _isZero(String? amount) => amount == null || amount == '0.00';

  bool get hasProductDiscount => !_isZero(productDiscountTotal);

  bool get hasCouponDiscount => !_isZero(couponDiscountTotal);

  bool get hasFee => !_isZero(feeTotal);

  /// Delivery is known and fully discounted: show "Free".
  bool get isShippingFree =>
      shippingTotal != null &&
      _isZero(shippingTotal) &&
      !_isZero(shippingDiscountTotal);
}
