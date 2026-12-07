import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/core/error/failures.dart';
import 'package:rs_stationers/features/addresses/domain/entities/address.dart';
import 'package:rs_stationers/features/checkout/checkout_injection.dart';
import 'package:rs_stationers/features/checkout/domain/entities/checkout_form.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/pump_app.dart';

void main() {
  const form = CheckoutForm(
    shipping: CheckoutAddress.saved(1),
    shippingMethodId: 1,
  );

  test('sends an address id or a whole address, never both', () {
    expect(form.toBody(), {
      'ShippingAddressId': 1,
      'ShippingMethodId': 1,
      'PaymentMethod': 'Payments.CashOnDelivery',
    });
    final typed = form
        .copyWith(
          shipping: const CheckoutAddress.typed(Address(firstName: 'A')),
        )
        .toBody(expectedTotal: 10);
    expect(typed.containsKey('ShippingAddressId'), isFalse);
    expect((typed['ShippingAddress'] as Map)['FirstName'], 'A');
    expect(typed['ExpectedTotal'], 10);
  });

  group('idempotency key', () {
    late List<String> keys;

    Future<void> run(List<Object> outcomes) async {
      keys = [];
      var attempt = 0;
      final api = FakeApi((_, request) {
        keys.add(request.headers['Idempotency-Key'] as String);
        final outcome = outcomes[attempt++];
        if (outcome == 'timeout') {
          throw DioException.receiveTimeout(
            timeout: const Duration(seconds: 1),
            requestOptions: request,
          );
        }
        return outcome == 200
            ? FakeReply.ok(orderJson(placed: true))
            : FakeReply.error(outcome as int, ['No']);
      });
      final container = fakeContainer(api);
      addTearDown(container.dispose);
      final place = container.read(placeOrderProvider);
      for (var i = 0; i < outcomes.length; i++) {
        try {
          await place(form.toBody(expectedTotal: 10));
        } on Failure {
          // Expected for the failing attempts.
        }
      }
    }

    test('is reused while the outcome is unknown', () async {
      await run(['timeout', 503, 200]);
      expect(keys.toSet(), hasLength(1));
    });

    test('is renewed after a clear refusal or a placed order', () async {
      await run([409, 200, 200]);
      expect(keys.toSet(), hasLength(3));
    });

    test('is renewed when the form changes', () async {
      keys = [];
      final api = FakeApi((_, request) {
        keys.add(request.headers['Idempotency-Key'] as String);
        return FakeReply.error(503, []);
      });
      final container = fakeContainer(api);
      addTearDown(container.dispose);
      final place = container.read(placeOrderProvider);

      await expectLater(place(form.toBody()), throwsA(isA<Failure>()));
      await expectLater(
        place(form.copyWith(shippingMethodId: 2).toBody()),
        throwsA(isA<Failure>()),
      );

      expect(keys.toSet(), hasLength(2));
    });

    test('a double tap sends one request', () async {
      final api = FakeApi((_, _) => FakeReply.ok(orderJson(placed: true)));
      final container = fakeContainer(api);
      addTearDown(container.dispose);
      final place = container.read(placeOrderProvider);

      await Future.wait([place(form.toBody()), place(form.toBody())]);

      expect(api.requests, hasLength(1));
    });
  });

  testWidgets('asks before ordering at a changed total', (tester) async {
    var confirms = 0;
    final api = storeApi(
      (route, _) => switch (route) {
        'GET /shoppingcart' => FakeReply.ok(cartJson(items: [lineJson()])),
        'GET /customer/addresses' => FakeReply.ok({
          'Addresses': [addressJson()],
        }),
        'GET /shoppingcart/estimateshipping' => FakeReply.ok({
          'ShippingOptions': [
            {
              'ShippingMethodId': 1,
              'Name': 'Standard delivery',
              'FormattedRate': 'tk 60.00',
            },
          ],
        }),
        'POST /checkout/summary' => FakeReply.ok(orderJson()),
        'POST /checkout/confirm' =>
          confirms++ == 0
              ? FakeReply.error(409, [
                  'The total changed',
                ], data: orderJson(total: 3000))
              : FakeReply.ok(orderJson(total: 3000, placed: true)),
        _ => null,
      },
    );
    await pumpApp(tester, api, store: MemoryTokenStore('jwt'));

    await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Checkout'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Place order · tk 2960'));
    await tester.pumpAndSettle();

    expect(find.text('The total has changed'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Place order').last);
    await tester.pumpAndSettle();

    expect(find.text('Order RS-000001'), findsOneWidget);
    final sent = api.requests
        .where((r) => r.path == '/checkout/confirm')
        .toList();
    expect((sent.last.data as Map)['Data']['ExpectedTotal'], 3000);
    expect(
      sent.last.headers['Idempotency-Key'],
      isNot(sent.first.headers['Idempotency-Key']),
    );
  });
}
