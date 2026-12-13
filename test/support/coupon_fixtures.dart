Map<String, dynamic> availableCouponJson({
  String code = 'EID25',
  String type = 'PERCENTAGE',
  num value = 25,
  num minimum = 500,
  num? maximum = 200,
  String scope = 'ALL_PRODUCTS',
  bool firstOrderOnly = false,
}) => {
  'CouponCode': code,
  'Name': 'Eid sale',
  'Description': 'Twenty five percent off',
  'DiscountType': type,
  'DiscountValue': value,
  'MinimumOrderAmount': minimum,
  'MaximumDiscountAmount': maximum,
  'ExpiresAt': '2099-01-01T00:00:00.000Z',
  'FirstOrderOnly': firstOrderOnly,
  'ApplicabilityScope': scope,
};

String _money(num value) => value.toStringAsFixed(2);

/// A coupon route's answer: the flag, the code, the error and the server's
/// `Totals`. The numbers are test data, written as the server would.
Map<String, dynamic> breakdownJson({
  bool applied = true,
  String? code = 'EID25',
  num discount = 40,
  num shippingDiscount = 0,
  num? shipping = 80,
  num payable = 440,
  Map<String, dynamic>? error,
}) => {
  'Applied': applied,
  'CouponCode': code,
  'CouponError': error,
  'Totals': {
    'currency': 'BDT',
    'itemsSubtotal': _money(400),
    'productDiscountTotal': '0.00',
    'couponDiscountTotal': _money(applied ? discount : 0),
    'itemsTotal': _money(400 - (applied ? discount : 0)),
    'shippingSubtotal': shipping == null
        ? null
        : _money(shipping + shippingDiscount),
    'shippingDiscountTotal': shipping == null ? null : _money(shippingDiscount),
    'shippingTotal': shipping == null ? null : _money(shipping),
    'feeTotal': '0.00',
    'discountTotal': shipping == null
        ? null
        : _money((applied ? discount : 0) + shippingDiscount),
    'grandTotal': shipping == null ? null : _money(payable),
    'isFinal': shipping != null,
  },
};
