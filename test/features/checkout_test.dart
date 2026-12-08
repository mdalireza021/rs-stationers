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
        .copyWith(shipping: const CheckoutAddress.typed(Address(fullName: 'A')))
        .toBody(expectedTotal: 10);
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
    final estimate = api.requests.firstWhere(
      (r) => r.path == '/shoppingcart/estimateshipping',
    );
    expect(estimate.queryParameters, {'DistrictId': 14, 'AreaId': 6});
    final sent = api.requests
        .where((r) => r.path == '/checkout/confirm')
        .toList();
    expect((sent.last.data as Map)['Data']['ExpectedTotal'], 3000);
    expect(
      sent.last.headers['Idempotency-Key'],
      isNot(sent.first.headers['Idempotency-Key']),
    );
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
          'GET /shoppingcart/estimateshipping' => FakeReply.ok({
            'ShippingOptions': [
              {'ShippingMethodId': 1, 'Name': 'Standard delivery'},
            ],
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
    await tester.ensureVisible(find.widgetWithText(TextFormField, 'District'));
    await tester.pump();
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
