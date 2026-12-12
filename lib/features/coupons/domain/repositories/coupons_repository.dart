import '../entities/coupon.dart';

/// Methods throw a `Failure` when they cannot complete. The server works out
/// every amount; nothing here sends a price or a discount.
abstract interface class CouponsRepository {
  /// Coupons the signed-in customer may try.
  Future<List<AvailableCoupon>> available();

  /// What [code] would take off the cart. Changes nothing.
  Future<CouponBreakdown> validate(String code, {int? shippingAddressId});

  /// Like [validate], and the code stays with the cart for checkout.
  Future<CouponBreakdown> apply(String code, {int? shippingAddressId});

  /// The applied coupon checked again against the cart as it is now.
  Future<CouponBreakdown> applied({int? shippingAddressId});

  /// The amounts without a coupon, or null when the cart cannot be priced.
  Future<CouponBreakdown?> remove({int? shippingAddressId});
}
