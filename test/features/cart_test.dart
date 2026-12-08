import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/app/app.dart';
import 'package:rs_stationers/core/error/failures.dart';
import 'package:rs_stationers/core/session/session.dart';
import 'package:rs_stationers/core/widgets/quantity_stepper.dart';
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

  test('a slow reload after adding never replaces a newer change', () async {
    final reload = Completer<void>();
    var reads = 0;
    final api = FakeApi(
      (route, _) => switch (route) {
        'GET /shoppingcart' => FakeReply.ok(
          cartJson(items: [lineJson()]),
          wait: reads++ == 0 ? null : reload.future,
        ),
        'POST /shoppingcart/items' => FakeReply.ok({}, message: 'Added'),
        _ => FakeReply.ok(cartJson(items: [lineJson(quantity: 5)])),
      },
    );
    final container = fakeContainer(api);
    addTearDown(container.dispose);
    container.listen(cartControllerProvider, (_, _) {});
    await container.read(cartControllerProvider.future);
    final controller = container.read(cartControllerProvider.notifier);

    final added = controller.add(1, 1, const []);
    final changed = controller.setQuantity('a1', 5);
    await pumpEventQueue();
    reload.complete();
    await Future.wait([added, changed]);
    await pumpEventQueue();

    expect(container.read(cartCountProvider), 5);
  });

  for (final (value, button, expected) in [
    (8, 'Decrease quantity', 5),
    (1, 'Increase quantity', 3),
  ]) {
    testWidgets('$button brings $value back within the limits', (tester) async {
      int? chosen;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: QuantityStepper(
              value: value,
              min: 3,
              max: 5,
              onChanged: (next) => chosen = next,
            ),
          ),
        ),
      );

      await tester.tap(find.byTooltip(button));

      expect(chosen, expected);
    });
  }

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

  testWidgets('hides the old cart while another shopper loads', (tester) async {
    final reload = Completer<void>();
    var reads = 0;
    await pumpApp(
      tester,
      storeApi(
        (route, _) => route != 'GET /shoppingcart'
            ? null
            : reads++ == 0
            ? FakeReply.ok(cartJson(items: [lineJson()]))
            : FakeReply.ok(cartJson(), wait: reload.future),
      ),
      store: MemoryTokenStore('jwt'),
    );
    await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Canvas Sneaker'), findsOneWidget);

    final scope = ProviderScope.containerOf(tester.element(find.byType(App)));
    await scope.read(sessionProvider.notifier).signOut();
    await tester.pump();
    await tester.pump();

    expect(find.text('Canvas Sneaker'), findsNothing);
    expect(find.widgetWithText(Badge, '2'), findsNothing);
    expect(find.text('Checkout'), findsNothing);
    reload.complete();
    await tester.pumpAndSettle();
  });
}
