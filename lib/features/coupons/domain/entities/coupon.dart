import 'package:freezed_annotation/freezed_annotation.dart';

part 'coupon.freezed.dart';
part 'coupon.g.dart';

/// How a coupon takes money off. The values are the API's.
abstract final class CouponDiscountType {
  static const percentage = 'PERCENTAGE';
  static const fixedAmount = 'FIXED_AMOUNT';
  static const freeShipping = 'FREE_SHIPPING';
}

/// What a coupon covers. The values are the API's.
abstract final class CouponScope {
  static const allProducts = 'ALL_PRODUCTS';
  static const specificProducts = 'SPECIFIC_PRODUCTS';
  static const specificCategories = 'SPECIFIC_CATEGORIES';
}

/// A coupon the customer may try, from the list of available coupons.
@freezed
abstract class AvailableCoupon with _$AvailableCoupon {
  const factory AvailableCoupon({
    required String couponCode,
    required String name,
    String? description,
    required String discountType,
    @Default(0) num discountValue,
    @Default(0) num minimumOrderAmount,
    num? maximumDiscountAmount,
    DateTime? expiresAt,
    @Default(false) bool firstOrderOnly,
    @Default(CouponScope.allProducts) String applicabilityScope,
  }) = _AvailableCoupon;

  factory AvailableCoupon.fromJson(Map<String, dynamic> json) =>
      _$AvailableCouponFromJson(json);
}

/// Why the applied coupon no longer works. [code] is a `COUPON_*` code.
@freezed
abstract class CouponError with _$CouponError {
  const factory CouponError({required String code, required String message}) =
      _CouponError;

  factory CouponError.fromJson(Map<String, dynamic> json) =>
      _$CouponErrorFromJson(json);
}

/// What the coupon takes off one line of the cart.
@freezed
abstract class CouponLine with _$CouponLine {
  const factory CouponLine({
    required int variantId,
    @Default(0) int productId,
    @Default(1) int quantity,
    @Default(0) num lineSubTotal,
    @Default(0) num discountAmount,
    @Default(false) bool eligible,
  }) = _CouponLine;

  factory CouponLine.fromJson(Map<String, dynamic> json) =>
      _$CouponLineFromJson(json);
}

/// The cart's amounts with a coupon, worked out by the server. The app shows
/// these and does no arithmetic on them.
@freezed
abstract class CouponBreakdown with _$CouponBreakdown {
  const factory CouponBreakdown({
    @Default(false) bool applied,
    String? couponCode,
    String? name,
    String? description,
    String? discountType,
    num? discountValue,
    DateTime? expiresAt,
    @Default(0) num subTotal,
    @Default(0) num eligibleSubTotal,
    @Default(0) num discountAmount,
    @Default(0) num shippingDiscount,

    /// Null until the cart has an address to price delivery for.
    num? shippingCharge,
    @Default(false) bool shippingPending,
    @Default(0) num taxAmount,
    @Default(0) num paymentFee,
    @Default(0) num payableAmount,
    @Default(<CouponLine>[]) List<CouponLine> items,

    /// Set when the applied coupon no longer works for the cart.
    CouponError? couponError,
  }) = _CouponBreakdown;

  factory CouponBreakdown.fromJson(Map<String, dynamic> json) =>
      _$CouponBreakdownFromJson(json);
}
