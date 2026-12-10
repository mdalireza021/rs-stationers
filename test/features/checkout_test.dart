import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/core/error/failures.dart';
import 'package:rs_stationers/features/addresses/domain/entities/address.dart';
import 'package:rs_stationers/features/checkout/checkout_injection.dart';
import 'package:rs_stationers/features/checkout/domain/entities/checkout_form.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/pump_app.dart';

void main() {
  const form = CheckoutForm(shipping: CheckoutAddress.saved(1));

  test('sends an address id or a whole address, never both', () {
    expect(form.toBody(), {
      'ShippingAddressId': 1,
      'PaymentMethod': 'Payments.CashOnDelivery',
    });
    final typed = form
        .copyWith(shipping: const CheckoutAddress.typed(Address(fullName: 'A')))
        .toBody(shippingQuote: 'q', expectedTotal: 10);
    expect(typed['ShippingQuote'], 'q');
    expect(typed.containsKey('ShippingAddressId'), isFalse);
    expect((typed['ShippingAddress'] as Map)['FullName'], 'A');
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
        place(form.copyWith(shipping: const CheckoutAddress.saved(2)).toBody()),
        throwsA(isA<Failure>()),
      );

      expect(keys.toSet(), hasLength(2));
    });

    test('is reused when only the shipping quote is newer', () async {
      keys = [];
      final api = FakeApi((_, request) {
        keys.add(request.headers['Idempotency-Key'] as String);
        return FakeReply.error(503, []);
      });
      final container = fakeContainer(api);
      addTearDown(container.dispose);
      final place = container.read(placeOrderProvider);

      for (final quote in ['a', 'b']) {
        await expectLater(
          place(form.toBody(shippingQuote: quote, expectedTotal: 10)),
          throwsA(isA<Failure>()),
        );
      }

      expect(keys.toSet(), hasLength(1));
      expect(place.isRetryPending, isTrue);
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

  Future<FakeApi> openCheckout(
    WidgetTester tester, {
    required FakeReply Function() summary,
    FakeReply Function()? confirm,
  }) async {
    final api = storeApi(
      (route, _) => switch (route) {
        'GET /shoppingcart' => FakeReply.ok(cartJson(items: [lineJson()])),
        'GET /customer/addresses' => FakeReply.ok({
          'Addresses': [addressJson()],
        }),
        'POST /checkout/summary' => summary(),
        'POST /checkout/confirm' => confirm!(),
        _ => null,
      },
    );
    await pumpApp(tester, api, store: MemoryTokenStore('jwt'));
    await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Checkout'));
    await tester.pumpAndSettle();
    return api;
  }

  for (final (status, code, title) in [
    (409, null, 'The total has changed'),
    (409, 'SHIPPING_PRICE_CHANGED', 'The delivery charge has changed'),
    (400, 'SHIPPING_QUOTE_INVALID', 'Please confirm again'),
  ]) {
    testWidgets('asks before ordering again after $status $code', (
      tester,
    ) async {
      var confirms = 0;
      final api = await openCheckout(
        tester,
        summary: () => FakeReply.ok(orderJson()),
        confirm: () => confirms++ == 0
            ? FakeReply.error(
                status,
                ['No'],
                data: orderJson(total: 3000, quote: 'quote-2'),
                code: code,
              )
            : FakeReply.ok(orderJson(total: 3000, placed: true)),
      );

      await tester.tap(find.text('Place order · tk 2960'));
      await tester.pumpAndSettle();
      expect(find.text(title), findsOneWidget);
      expect(confirms, 1);

      await tester.tap(find.widgetWithText(FilledButton, 'Place order').last);
      await tester.pumpAndSettle();

      expect(find.text('Order RS-000001'), findsOneWidget);
      final sent = [
        for (final r in api.requests)
          if (r.path == '/checkout/confirm') r,
      ];
      Map<String, dynamic> body(int i) =>
          (sent[i].data as Map)['Data'] as Map<String, dynamic>;
      expect(body(0)['ShippingQuote'], 'quote-1');
      expect(body(1)['ShippingQuote'], 'quote-2');
      expect(body(1)['ExpectedTotal'], 3000);
      expect(body(1).containsKey('ShippingMethodId'), isFalse);
      expect(
        sent.last.headers['Idempotency-Key'],
        isNot(sent.first.headers['Idempotency-Key']),
      );
      expect(
        api.requests.where((r) => r.path == '/shoppingcart/estimateshipping'),
        isEmpty,
      );
    });
  }

  testWidgets('blocks the order when delivery is not available', (
    tester,
  ) async {
    await openCheckout(
      tester,
      summary: () => FakeReply.error(
        422,
        ['No shipping method is set for this district'],
        message: 'Delivery is not available for this district',
        code: 'SHIPPING_NOT_CONFIGURED',
      ),
    );

    expect(
      find.text('Delivery is not available for this district'),
      findsOneWidget,
    );
    final button = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Place order'),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('asks a guest to sign in when guest checkout is off', (
    tester,
  ) async {
    await pumpApp(
      tester,
      storeApi(
        (route, _) => switch (route) {
          'GET /shoppingcart' => FakeReply.ok(cartJson(items: [lineJson()])),
          'GET /directory/addressform' => FakeReply.ok(addressFormJson()),
          'GET /district/getareasbydistrictid' => FakeReply.ok({
            'AvailableAreas': optionsJson({}),
          }),
          'POST /checkout/summary' => FakeReply.error(401, ['Sign in']),
          _ => null,
        },
      ),
    );
    await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Checkout'));
    await tester.pumpAndSettle();

    Future<void> type(String label, String text) async {
      final field = find.widgetWithText(TextFormField, label);
      await tester.ensureVisible(field);
      await tester.pump();
      await tester.enterText(field, text);
    }

    await type('Full name', 'Jane Doe');
    await type('Phone', '01700000000');
    await type('Street address', 'Road 1');
    // Let the scroll that follows typing finish before moving on.
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.widgetWithText(TextFormField, 'District'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextFormField, 'District'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dhaka'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Use this address'));
    await tester.pump();
    await tester.tap(find.text('Use this address'));
    await tester.pumpAndSettle();

    expect(find.text('Sign in to place your order'), findsOneWidget);
  });
}
