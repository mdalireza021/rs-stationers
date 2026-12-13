import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/core/error/failures.dart';
import 'package:rs_stationers/core/utils/money.dart';
import 'package:rs_stationers/features/coupons/coupons_injection.dart';
import 'package:rs_stationers/features/coupons/domain/entities/coupon.dart';
import 'package:rs_stationers/features/coupons/domain/repositories/coupons_repository.dart';

import '../support/coupon_fixtures.dart';
import '../support/fake_api.dart';

void main() {
  test('formatTaka groups thousands and keeps two decimals', () {
    expect(formatTaka(0), 'tk 0.00');
    expect(formatTaka(80), 'tk 80.00');
    expect(formatTaka(2900.5), 'tk 2,900.50');
    expect(formatTaka(1234567), 'tk 1,234,567.00');
  });

  test('formatAmount groups the digits of a server string', () {
    expect(formatAmount('BDT', '2400.00'), 'tk 2,400.00');
    expect(formatAmount('BDT', '1234567.50'), 'tk 1,234,567.50');
    expect(formatAmount('BDT', '-260.00'), 'tk -260.00');
  });

  test('a coupon answer is read as the server sends it', () {
    final b = CouponBreakdown.fromJson(breakdownJson());
    expect(b.applied, isTrue);
    expect(b.couponCode, 'EID25');
    expect(b.totals?.couponDiscountTotal, '40.00');
    expect(b.totals?.shippingTotal, '80.00');
    expect(b.totals?.grandTotal, '440.00');
    expect(b.totals?.isFinal, isTrue);
    expect(b.couponError, isNull);

    final stale = CouponBreakdown.fromJson(
      breakdownJson(
        applied: false,
        shipping: null,
        error: {'Code': 'COUPON_EXPIRED', 'Message': 'This coupon has expired'},
      ),
    );
    expect(stale.applied, isFalse);
    expect(stale.totals?.shippingTotal, isNull);
    expect(stale.totals?.grandTotal, isNull);
    expect(stale.totals?.isFinal, isFalse);
    expect(stale.couponError?.code, 'COUPON_EXPIRED');
  });

  group('repository', () {
    late FakeApi api;
    late ProviderContainer container;
    CouponsRepository repository() => container.read(couponsRepositoryProvider);

    setUp(() {
      api = FakeApi(
        (route, request) => switch (route) {
          'GET /storefront/coupons/available' => FakeReply.ok({
            'Items': [
              availableCouponJson(),
              availableCouponJson(
                code: 'SHIP',
                type: 'FREE_SHIPPING',
                value: 0,
                maximum: null,
                scope: 'SPECIFIC_CATEGORIES',
                firstOrderOnly: true,
              ),
            ],
          }),
          'POST /storefront/checkout/apply-coupon' ||
          'POST /storefront/checkout/validate-coupon' ||
          'GET /storefront/checkout/coupon' => FakeReply.ok(breakdownJson()),
          'DELETE /storefront/checkout/coupon' => FakeReply.ok(
            breakdownJson(
              applied: false,
              code: null,
              discount: 0,
              payable: 480,
            ),
          ),
          _ => FakeReply.error(404, ['No fake for $route']),
        },
      );
      container = fakeContainer(api);
    });

    tearDown(() => container.dispose());

    test('lists the available coupons', () async {
      final coupons = await repository().available();
      expect(coupons.map((c) => c.couponCode), ['EID25', 'SHIP']);
      expect(coupons.first.maximumDiscountAmount, 200);
      expect(coupons.last.discountType, CouponDiscountType.freeShipping);
      expect(coupons.last.maximumDiscountAmount, isNull);
      expect(coupons.last.firstOrderOnly, isTrue);
      expect(coupons.last.applicabilityScope, CouponScope.specificCategories);
    });

    test('sends the code and the address, never a price', () async {
      await repository().apply(' eid25 ', shippingAddressId: 7);
      await repository().validate('EID25');
      Map<String, dynamic> data(int i) =>
          (api.requests[i].data as Map)['Data'] as Map<String, dynamic>;
      expect(api.routes, [
        'POST /storefront/checkout/apply-coupon',
        'POST /storefront/checkout/validate-coupon',
      ]);
      expect(data(0), {'CouponCode': 'eid25', 'ShippingAddressId': 7});
      expect(data(1), {'CouponCode': 'EID25'});
    });

    test('asks again and removes with the address as a query', () async {
      await repository().applied(shippingAddressId: 7);
      final after = await repository().remove(shippingAddressId: 7);
      expect(api.routes, [
        'GET /storefront/checkout/coupon',
        'DELETE /storefront/checkout/coupon',
      ]);
      expect(api.requests[0].queryParameters, {'ShippingAddressId': 7});
      expect(api.requests[1].queryParameters, {'ShippingAddressId': 7});
      expect(after?.applied, isFalse);
      expect(after?.totals?.grandTotal, '480.00');
    });

    test('removing is fine when the cart cannot be priced', () async {
      api.handler = (route, _) => FakeReply.ok(null);
      expect(await repository().remove(), isNull);
    });

    test('a refusal throws a failure that carries the code', () async {
      api.handler = (route, _) => FakeReply.error(
        422,
        ['This coupon has expired'],
        message: 'This coupon has expired',
        code: 'COUPON_EXPIRED',
      );
      await expectLater(
        repository().apply('OLD'),
        throwsA(isA<Failure>().having((f) => f.code, 'code', 'COUPON_EXPIRED')),
      );
    });
  });
}
