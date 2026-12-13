import '../../../core/error/failure_mapper.dart';
import '../../../core/error/failures.dart';
import '../../../core/utils/money.dart';
import '../domain/entities/coupon.dart';
import '../../../core/l10n/l10n.dart';

/// What a customer reads for each `COUPON_*` code. The server decides whether
/// a coupon works; these words only say so kindly.
Map<String, String> get _messages => {
  'COUPON_NOT_FOUND': tr(StringKeys.couponsNotFound),
  'COUPON_INACTIVE': tr(StringKeys.couponsInactive),
  'COUPON_NOT_STARTED': tr(StringKeys.couponsNotStarted),
  'COUPON_EXPIRED': tr(StringKeys.couponsExpired),
  'COUPON_USAGE_LIMIT_REACHED': tr(StringKeys.couponsUsageLimit),
  'COUPON_ALREADY_USED': tr(StringKeys.couponsAlreadyUsed),
  'COUPON_CUSTOMER_USAGE_LIMIT_REACHED': tr(StringKeys.couponsCustomerLimit),
  'COUPON_MINIMUM_ORDER_NOT_MET': tr(StringKeys.couponsMinimumNotMet),
  'COUPON_NOT_APPLICABLE': tr(StringKeys.couponsNotApplicable),
  'COUPON_CUSTOMER_NOT_ELIGIBLE': tr(StringKeys.couponsNotEligible),
  'COUPON_PRODUCT_NOT_ELIGIBLE': tr(StringKeys.couponsProductNotEligible),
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
    NetworkFailure() => tr(StringKeys.couponsNoConnection),
    RateLimitFailure() => failure.message,
    _ => failure.message,
  };
}

/// The words for a coupon that stopped working. The server's text is kept: it
/// often says what is missing, for example how much more to add.
String couponErrorMessage(CouponError error) => error.message.isNotEmpty
    ? error.message
    : couponCodeMessage(error.code, tr(StringKeys.couponsNoLongerApplies));

String _plain(num value) =>
    value == value.truncate() ? '${value.truncate()}' : '$value';

/// "25% off", "tk 50.00 off" or "Free delivery".
String couponValueLabel(String? type, num? value) => switch (type) {
  CouponDiscountType.percentage => tr(StringKeys.couponsPercentOff, {
    'value': _plain(value ?? 0),
  }),
  CouponDiscountType.fixedAmount => tr(StringKeys.couponsAmountOff, {
    'amount': formatTaka(value ?? 0),
  }),
  CouponDiscountType.freeShipping => tr(StringKeys.commonFreeDelivery),
  _ => '',
};

/// What the coupon covers.
String couponScopeLabel(String scope) => switch (scope) {
  CouponScope.specificProducts => tr(StringKeys.couponsScopeProducts),
  CouponScope.specificCategories => tr(StringKeys.couponsScopeCategories),
  _ => tr(StringKeys.couponsScopeAll),
};
