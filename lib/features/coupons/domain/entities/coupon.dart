import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../orders/domain/entities/order_totals.dart';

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

/// The coupon routes' answer: whether a coupon is on, why one stopped working,
/// and the cart's amounts from the server. The app shows [totals] and does no
/// arithmetic on them. The coupon's name, type and expiry are in
/// [AvailableCoupon].
@freezed
abstract class CouponBreakdown with _$CouponBreakdown {
  const factory CouponBreakdown({
    @Default(false) bool applied,
    String? couponCode,

    /// Set when the applied coupon no longer works for the cart.
    CouponError? couponError,
    OrderTotals? totals,
  }) = _CouponBreakdown;

  factory CouponBreakdown.fromJson(Map<String, dynamic> json) =>
      _$CouponBreakdownFromJson(json);
}
