import '../../../core/error/failure_mapper.dart';
import '../../../core/error/failures.dart';
import '../../../core/utils/money.dart';
import '../domain/entities/coupon.dart';

/// What a customer reads for each `COUPON_*` code. The server decides whether
/// a coupon works; these words only say so kindly.
const _messages = {
  'COUPON_NOT_FOUND': 'We could not find this coupon. Check the code.',
  'COUPON_INACTIVE': 'This coupon is not active right now.',
  'COUPON_NOT_STARTED': 'This coupon cannot be used yet.',
  'COUPON_EXPIRED': 'This coupon has expired.',
  'COUPON_USAGE_LIMIT_REACHED': 'This coupon has no uses left.',
  'COUPON_ALREADY_USED': 'You have already used this coupon.',
  'COUPON_CUSTOMER_USAGE_LIMIT_REACHED':
      'You have used this coupon as many times as allowed.',
  'COUPON_MINIMUM_ORDER_NOT_MET':
      'Your order is below the minimum for this coupon.',
  'COUPON_NOT_APPLICABLE':
      'This coupon cannot be applied to this order. If it changed while you '
      'were checking out, review your order again.',
  'COUPON_CUSTOMER_NOT_ELIGIBLE': 'This coupon is not available to you.',
  'COUPON_PRODUCT_NOT_ELIGIBLE':
      'No item in your cart qualifies for this coupon.',
};

/// Whether [code] is one of the coupon codes.
bool isCouponCode(String? code) => code != null && code.startsWith('COUPON_');

/// The words for a refused coupon. Falls back to the server's own message.
String couponCodeMessage(String code, String fallback) =>
    _messages[code] ?? fallback;

/// The words for anything thrown while applying or removing a coupon.
String couponFailureMessage(Object error) {
  final failure = mapToFailure(error);
  final code = failure.code;
  if (code != null && _messages.containsKey(code)) return _messages[code]!;
  return switch (failure) {
    NetworkFailure() => 'No connection. Check your internet and try again.',
    RateLimitFailure() => failure.message,
    _ => failure.message,
  };
}

/// The words for a coupon that stopped working. The server's text is kept: it
/// often says what is missing, for example how much more to add.
String couponErrorMessage(CouponError error) => error.message.isNotEmpty
    ? error.message
    : couponCodeMessage(error.code, 'This coupon no longer applies.');

String _plain(num value) =>
    value == value.truncate() ? '${value.truncate()}' : '$value';

/// "25% off", "tk 50.00 off" or "Free delivery".
String couponValueLabel(String? type, num? value) => switch (type) {
  CouponDiscountType.percentage => '${_plain(value ?? 0)}% off',
  CouponDiscountType.fixedAmount => '${formatTaka(value ?? 0)} off',
  CouponDiscountType.freeShipping => 'Free delivery',
  _ => '',
};

/// What the coupon covers.
String couponScopeLabel(String scope) => switch (scope) {
  CouponScope.specificProducts => 'Selected products',
  CouponScope.specificCategories => 'Selected categories',
  _ => 'All products',
};
