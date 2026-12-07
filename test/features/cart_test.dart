import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/core/error/failures.dart';
import 'package:rs_stationers/features/cart/presentation/providers/cart_providers.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/pump_app.dart';

void main() {
  test('replaces the cart with each answer and reloads on failure', () async {
    var refuse = false;
    final api = FakeApi((route, _) {
      if (route == 'GET /shoppingcart') {
        return FakeReply.ok(cartJson(items: [lineJson()]));
      }
      return refuse
          ? FakeReply.error(400, ['Only 1 left in stock'])
          : FakeReply.ok(cartJson(items: [lineJson(quantity: 3)]));
    });
    final container = fakeContainer(api);
    addTearDown(container.dispose);
    container.listen(cartControllerProvider, (_, _) {});
    await container.read(cartControllerProvider.future);
    final controller = container.read(cartControllerProvider.notifier);

    await controller.setQuantity('a1', 3);
    expect(container.read(cartCountProvider), 3);

    refuse = true;
    await expectLater(
      controller.setQuantity('a1', 9),
      throwsA(isA<ValidationFailure>()),
    );
    await container.read(cartControllerProvider.future);

    expect(container.read(cartCountProvider), 2);
    expect(api.routes.last, 'GET /shoppingcart');
  });

  testWidgets('shows the lines, the badge and gates checkout', (tester) async {
    await pumpApp(
      tester,
      storeApi(
        (route, _) => route == 'GET /shoppingcart'
            ? FakeReply.ok(cartJson(items: [lineJson()], allowed: false))
            : null,
      ),
    );

    await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Canvas Sneaker'), findsOneWidget);
    expect(find.widgetWithText(Badge, '2'), findsOneWidget);
    final checkout = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Checkout'),
    );
    expect(checkout.onPressed, isNull);
  });

  testWidgets('adds the selected product from its page', (tester) async {
    final api = storeApi(
      (route, _) => switch (route) {
        'GET /product/1' => FakeReply.ok(detailsJson(id: 1)),
        'POST /shoppingcart/items' => FakeReply.ok({}, message: 'Added'),
        _ => null,
      },
    );
    await pumpApp(tester, api);

    await tester.tap(find.text('A5 Notebook'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add to cart'));
    await tester.pumpAndSettle();

    final add = api.requests.singleWhere(
      (r) => r.path == '/shoppingcart/items',
    );
    expect((add.data as Map)['Data'], {
      'ProductId': 1,
      'Quantity': 1,
      'Attributes': [
        {
          'AttributeId': 1,
          'ValueIds': [11],
        },
      ],
    });
    expect(find.text('View cart'), findsOneWidget);
  });
}
