import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rs_stationers/features/cart/presentation/providers/cart_providers.dart';
import 'package:rs_stationers/features/coupons/presentation/providers/coupon_providers.dart';

import '../support/coupon_fixtures.dart';
import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/pump_app.dart';

/// A server that remembers whether a coupon is applied, as the real one does.
class _Server {
  String? code;
  int quantity = 2;
  FakeReply? applyReply;
  FakeReply? appliedReply;
  FakeReply? summaryReply;
  FakeReply? availableReply;

  Map<String, dynamic> get _current => code == null
      ? breakdownJson(applied: false, code: null, discount: 0, payable: 480)
      : breakdownJson(code: code);

  FakeReply? handle(String route, RequestOptions request) {
    switch (route) {
      case 'GET /storefront/coupons/available':
        return availableReply ??
            FakeReply.ok({
              'Items': [
                availableCouponJson(),
                availableCouponJson(
                  code: 'SHIP',
                  type: 'FREE_SHIPPING',
                  value: 0,
                  maximum: null,
                  minimum: 0,
                  scope: 'SPECIFIC_CATEGORIES',
                  firstOrderOnly: true,
                ),
              ],
            });
      case 'POST /storefront/checkout/apply-coupon':
        final reply = applyReply;
        if (reply != null) return reply;
        final data = (request.data as Map)['Data'] as Map;
        code = (data['CouponCode'] as String).toUpperCase();
        return FakeReply.ok(_current);
      case 'GET /storefront/checkout/coupon':
        return appliedReply ?? FakeReply.ok(_current);
      case 'DELETE /storefront/checkout/coupon':
        code = null;
        return FakeReply.ok(_current);
      case 'POST /checkout/summary':
        return summaryReply ?? FakeReply.ok(orderJson());
    }
    return switch (route) {
      'GET /shoppingcart' => FakeReply.ok(
        cartJson(items: [lineJson(quantity: quantity)]),
      ),
      'GET /customer/addresses' => FakeReply.ok({
        'Addresses': [addressJson()],
      }),
      _ => null,
    };
  }
}

Finder _applyButton() => find.widgetWithText(FilledButton, 'Apply');
Finder _codeField() => find.byKey(const Key('coupon-code'));

Future<FakeApi> _openCheckout(
  WidgetTester tester,
  _Server server, {
  bool signedIn = true,
}) async {
  final api = storeApi(server.handle);
  await pumpApp(tester, api, store: signedIn ? MemoryTokenStore('jwt') : null);
  await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Checkout'));
  await tester.pumpAndSettle();
  return api;
}

Future<void> _apply(WidgetTester tester, String code) async {
  await tester.ensureVisible(_codeField());
  await tester.pumpAndSettle();
  await tester.enterText(_codeField(), code);
  await tester.tap(_applyButton());
  await tester.pumpAndSettle();
}

int _count(FakeApi api, String route) =>
    api.routes.where((r) => r == route).length;

Map<String, dynamic> _body(RequestOptions r) =>
    (r.data as Map)['Data'] as Map<String, dynamic>;

void main() {
  testWidgets('shows the coupon box with the available coupons link', (
    tester,
  ) async {
    await _openCheckout(tester, _Server());
    await tester.ensureVisible(_codeField());
    expect(_codeField(), findsOneWidget);
    expect(find.text('See available coupons'), findsOneWidget);
    expect(find.byKey(const Key('coupon-breakdown')), findsNothing);
  });

  testWidgets('a guest is asked to sign in and nothing is requested', (
    tester,
  ) async {
    final api = await _openCheckout(tester, _Server(), signedIn: false);
    await tester.ensureVisible(find.text('Sign in to use a coupon'));
    expect(find.text('Sign in to use a coupon'), findsOneWidget);
    expect(_codeField(), findsNothing);
    expect(
      api.routes.where(
        (r) => r.contains('coupon') && !r.contains('/storefront/categories'),
      ),
      isEmpty,
    );
  });

  testWidgets('applying shows the coupon, the server amounts and new totals', (
    tester,
  ) async {
    final server = _Server();
    final api = await _openCheckout(tester, server);
    final summariesBefore = _count(api, 'POST /checkout/summary');

    await _apply(tester, 'eid25');

    final apply = api.requests.firstWhere(
      (r) => r.path == '/storefront/checkout/apply-coupon',
    );
    // Only the code and where it goes: never a price or a discount.
    expect(_body(apply), {'CouponCode': 'eid25', 'ShippingAddressId': 1});
    expect(find.byKey(const Key('applied-coupon-code')), findsOneWidget);
    expect(find.text('EID25'), findsOneWidget);
    expect(find.text('Coupon EID25 applied.'), findsOneWidget);
    for (final label in [
      'Cart subtotal',
      'Eligible subtotal',
      'Coupon discount',
      'Shipping charge',
      'Payable',
    ]) {
      await tester.ensureVisible(find.text(label));
      expect(find.text(label), findsOneWidget);
    }
    expect(find.text('-tk 40.00'), findsOneWidget);
    expect(find.text('tk 440.00'), findsOneWidget);
    // No tax row while the store charges none.
    expect(find.text('Tax'), findsNothing);
    // Checkout's own totals are read again from the server.
    expect(_count(api, 'POST /checkout/summary'), greaterThan(summariesBefore));
  });

  testWidgets('a shipping discount is shown when the server gives one', (
    tester,
  ) async {
    final server = _Server();
    await _openCheckout(tester, server);
    server.appliedReply = FakeReply.ok(
      breakdownJson(discount: 0, shippingDiscount: 80, shipping: 0),
    );
    server.code = 'SHIP';
    server.applyReply = FakeReply.ok(
      breakdownJson(
        discount: 0,
        shippingDiscount: 80,
        shipping: 0,
        payable: 400,
      ),
    );
    await _apply(tester, 'ship');
    expect(find.text('Shipping discount'), findsOneWidget);
    expect(find.text('-tk 80.00'), findsOneWidget);
  });

  for (final (status, code, shown) in [
    (404, 'COUPON_NOT_FOUND', 'We could not find this coupon. Check the code.'),
    (422, 'COUPON_EXPIRED', 'This coupon has expired.'),
    (
      422,
      'COUPON_NOT_APPLICABLE',
      'This coupon cannot be applied to this order. If it changed while you '
          'were checking out, review your order again.',
    ),
    (422, 'COUPON_NOT_STARTED', 'This coupon cannot be used yet.'),
    (
      422,
      'COUPON_MINIMUM_ORDER_NOT_MET',
      'Your order is below the minimum for this coupon.',
    ),
    (409, 'COUPON_USAGE_LIMIT_REACHED', 'This coupon has no uses left.'),
    (
      422,
      'COUPON_CUSTOMER_NOT_ELIGIBLE',
      'This coupon is not available to you.',
    ),
    (
      422,
      'COUPON_PRODUCT_NOT_ELIGIBLE',
      'No item in your cart qualifies for this coupon.',
    ),
  ]) {
    testWidgets('says so when the server answers $code', (tester) async {
      final server = _Server()
        ..applyReply = FakeReply.error(
          status,
          ['Detail the server wrote'],
          message: 'Server title',
          code: code,
        );
      await _openCheckout(tester, server);
      await _apply(tester, 'BAD');

      expect(find.text(shown), findsOneWidget);
      // The shopper can try another code.
      expect(_codeField(), findsOneWidget);
      expect(find.byKey(const Key('applied-coupon-code')), findsNothing);
    });
  }

  testWidgets('without an address delivery is shown as not priced yet', (
    tester,
  ) async {
    final server = _Server()
      ..code = 'EID25'
      ..appliedReply = FakeReply.ok(breakdownJson(shipping: null, payable: 360));
    await _openCheckout(tester, server);
    await tester.ensureVisible(find.text('Payable (without delivery)'));
    expect(find.text('Payable (without delivery)'), findsOneWidget);
    expect(find.text('Choose an address'), findsWidgets);
  });

  testWidgets('lines the coupon does not cover are marked', (tester) async {
    Map<String, dynamic> line(int id, bool eligible) => {
      'VariantId': id,
      'ProductId': id,
      'Quantity': 1,
      'LineSubTotal': 200,
      'DiscountAmount': eligible ? 40 : 0,
      'Eligible': eligible,
    };
    final server = _Server()
      ..code = 'EID25'
      ..appliedReply = FakeReply.ok(
        breakdownJson(items: [line(1, true), line(2, false)]),
      );
    await _openCheckout(tester, server);
    await tester.ensureVisible(find.text('Not covered'));
    expect(find.text('Not covered'), findsOneWidget);
    expect(find.text('Item 1 × 1'), findsOneWidget);
    expect(find.text('Item 2 × 1'), findsOneWidget);
  });

  testWidgets('an empty cart shows no error in the coupon box', (tester) async {
    final server = _Server()
      ..appliedReply = FakeReply.error(
        400,
        ['Your shopping cart is empty'],
        message: 'Your shopping cart is empty',
      );
    await _openCheckout(tester, server);
    expect(find.text('Try again'), findsNothing);
    expect(find.text('Your shopping cart is empty'), findsNothing);
  });

  testWidgets('too many apply attempts say how long to wait', (tester) async {
    final server = _Server()
      ..applyReply = FakeReply.error(
        429,
        ['Too many requests'],
        headers: {'retry-after': '30'},
      );
    await _openCheckout(tester, server);
    await _apply(tester, 'EID25');
    expect(find.textContaining('Try again in 30 seconds'), findsOneWidget);
  });

  testWidgets('a lost connection is explained and can be retried', (
    tester,
  ) async {
    final server = _Server();
    var offline = true;
    final api = storeApi((route, request) {
      if (route == 'POST /storefront/checkout/apply-coupon' && offline) {
        throw DioException.connectionError(
          requestOptions: request,
          reason: 'offline',
        );
      }
      return server.handle(route, request);
    });
    await pumpApp(tester, api, store: MemoryTokenStore('jwt'));
    await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Checkout'));
    await tester.pumpAndSettle();

    await _apply(tester, 'EID25');
    expect(
      find.text('No connection. Check your internet and try again.'),
      findsOneWidget,
    );
    expect(_codeField(), findsOneWidget);

    offline = false;
    await tester.tap(_applyButton());
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('applied-coupon-code')), findsOneWidget);
  });

  testWidgets('tapping Apply twice sends one request', (tester) async {
    final gate = Completer<void>();
    final server = _Server()
      ..applyReply = FakeReply.ok(breakdownJson(), wait: gate.future);
    final api = await _openCheckout(tester, server);
    await tester.ensureVisible(_codeField());
    await tester.pumpAndSettle();
    await tester.enterText(_codeField(), 'EID25');
    await tester.tap(_applyButton());
    await tester.pump();
    // The button is busy: it offers no second tap.
    final busy = tester.widget<FilledButton>(
      find.ancestor(
        of: find.byType(CircularProgressIndicator),
        matching: find.byType(FilledButton),
      ),
    );
    expect(busy.onPressed, isNull);
    await tester.pump();
    gate.complete();
    await tester.pumpAndSettle();

    expect(_count(api, 'POST /storefront/checkout/apply-coupon'), 1);
  });

  testWidgets('an empty code is not sent', (tester) async {
    final api = await _openCheckout(tester, _Server());
    await tester.ensureVisible(_applyButton());
    await tester.tap(_applyButton());
    await tester.pumpAndSettle();
    expect(find.text('Enter a coupon code.'), findsOneWidget);
    expect(_count(api, 'POST /storefront/checkout/apply-coupon'), 0);
  });

  testWidgets('removing asks the server and brings back the code box', (
    tester,
  ) async {
    final server = _Server()..code = 'EID25';
    final api = await _openCheckout(tester, server);
    expect(find.byKey(const Key('applied-coupon-code')), findsOneWidget);
    final summariesBefore = _count(api, 'POST /checkout/summary');

    await tester.ensureVisible(find.text('Remove'));
    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();

    final delete = api.requests.firstWhere(
      (r) => r.method == 'DELETE' && r.path == '/storefront/checkout/coupon',
    );
    expect(delete.queryParameters, {'ShippingAddressId': 1});
    expect(find.text('Coupon removed.'), findsOneWidget);
    expect(_codeField(), findsOneWidget);
    expect(find.byKey(const Key('applied-coupon-code')), findsNothing);
    expect(_count(api, 'POST /checkout/summary'), greaterThan(summariesBefore));
  });

  testWidgets('a coupon that stopped working is flagged until removed', (
    tester,
  ) async {
    final server = _Server()
      ..code = 'EID25'
      ..appliedReply = FakeReply.ok(
        breakdownJson(
          applied: false,
          discount: 0,
          payable: 480,
          error: {
            'Code': 'COUPON_MINIMUM_ORDER_NOT_MET',
            'Message': 'Add tk 100.00 more to reach the minimum',
          },
        ),
      );
    await _openCheckout(tester, server);
    expect(find.byKey(const Key('applied-coupon-code')), findsOneWidget);
    expect(
      find.textContaining('Add tk 100.00 more to reach the minimum'),
      findsOneWidget,
    );
    expect(find.text('Remove'), findsOneWidget);
  });

  testWidgets('checkout explains a refused coupon and blocks the order', (
    tester,
  ) async {
    final server = _Server()
      ..code = 'EID25'
      ..summaryReply = FakeReply.error(
        422,
        ['gone'],
        message: 'This coupon has expired',
        code: 'COUPON_EXPIRED',
      );
    await _openCheckout(tester, server);
    expect(
      find.textContaining('This coupon has expired. Remove the coupon'),
      findsOneWidget,
    );
    final button = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Place order'),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('the available coupons show their terms and can be used', (
    tester,
  ) async {
    final server = _Server();
    final api = await _openCheckout(tester, server);
    await tester.ensureVisible(find.text('See available coupons'));
    await tester.tap(find.text('See available coupons'));
    await tester.pumpAndSettle();

    expect(find.text('EID25'), findsOneWidget);
    expect(find.text('25% off'), findsOneWidget);
    expect(find.text('Minimum order tk 500.00'), findsOneWidget);
    expect(find.text('Up to tk 200.00 off'), findsOneWidget);
    expect(find.textContaining('Expires'), findsWidgets);
    expect(find.text('Applies to: All products'), findsOneWidget);
    expect(find.text('Free delivery'), findsOneWidget);
    expect(find.text('Applies to: Selected categories'), findsOneWidget);
    expect(find.text('For your first order only'), findsOneWidget);

    await tester.tap(find.text('Use EID25'));
    await tester.pumpAndSettle();
    expect(
      _body(
        api.requests.firstWhere(
          (r) => r.path == '/storefront/checkout/apply-coupon',
        ),
      )['CouponCode'],
      'EID25',
    );
    expect(find.byKey(const Key('applied-coupon-code')), findsOneWidget);
  });

  testWidgets('an empty list of coupons says so', (tester) async {
    final server = _Server()..availableReply = FakeReply.ok({'Items': []});
    await _openCheckout(tester, server);
    await tester.ensureVisible(find.text('See available coupons'));
    await tester.tap(find.text('See available coupons'));
    await tester.pumpAndSettle();
    expect(find.text('No coupons right now'), findsOneWidget);
  });

  testWidgets('a failed list of coupons can be retried', (tester) async {
    final server = _Server()..availableReply = FakeReply.error(500, ['Boom']);
    await _openCheckout(tester, server);
    await tester.ensureVisible(find.text('See available coupons'));
    await tester.tap(find.text('See available coupons'));
    await tester.pumpAndSettle();
    expect(find.text('Try again'), findsOneWidget);
    server.availableReply = null;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('EID25'), findsOneWidget);
  });

  test('the coupon is checked again when the cart changes', () async {
    final server = _Server()..code = 'EID25';
    final api = storeApi(server.handle);
    final container = fakeContainer(api, store: MemoryTokenStore('jwt'));
    addTearDown(container.dispose);
    // The cart is loaded first, as it is by the time checkout opens.
    await container.read(cartControllerProvider.future);
    final sub = container.listen(appliedCouponProvider(1), (_, _) {});
    addTearDown(sub.close);
    await container.read(appliedCouponProvider(1).future);
    expect(_count(api, 'GET /storefront/checkout/coupon'), 1);

    // The same cart read again changes nothing: no second check.
    container.read(cartControllerProvider.notifier).reload();
    await container.read(cartControllerProvider.future);
    await container.read(appliedCouponProvider(1).future);
    expect(_count(api, 'GET /storefront/checkout/coupon'), 1);

    // A quantity changed: the server checks the coupon again, once.
    server.quantity = 3;
    container.read(cartControllerProvider.notifier).reload();
    await container.read(cartControllerProvider.future);
    await container.read(appliedCouponProvider(1).future);
    expect(_count(api, 'GET /storefront/checkout/coupon'), 2);

    // Another delivery address is a different key: the server checks again.
    await container.read(appliedCouponProvider(2).future);
    expect(_count(api, 'GET /storefront/checkout/coupon'), 3);
    expect(api.requests.last.queryParameters, {'ShippingAddressId': 2});
  });
}
