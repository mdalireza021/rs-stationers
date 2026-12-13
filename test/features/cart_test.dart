import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/app/app.dart';
import 'package:rs_stationers/core/error/failures.dart';
import 'package:rs_stationers/core/session/session.dart';
import 'package:rs_stationers/core/widgets/quantity_stepper.dart';
import 'package:rs_stationers/features/cart/domain/entities/cart.dart';
import 'package:rs_stationers/features/cart/presentation/providers/cart_providers.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/pump_app.dart';

void main() {
  test('odd values in a 200 answer do not hide the cart', () {
    final odd = {
      ...lineJson(id: 'odd'),
      'ProductName': null,
      'Warnings': [null, '', 'Low stock'],
      'Picture': {'Id': '7'},
    };
    final cart = Cart.fromJson(
      cartJson(
        items: [
          lineJson(),
          {...lineJson(id: 'num'), 'Id': 42},
          odd,
          {'Id': 'broken', 'Quantity': 1, 'Picture': 'not a map'},
        ],
      ),
    );

    expect(cart.items.map((i) => i.id), ['a1', '42', 'odd']);
    expect(cart.items.last.productName, '');
    expect(cart.items.last.warnings, ['Low stock']);
    expect(cart.items.last.picture?.id, 7);
  });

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
    // The tab bar listens for as long as the app runs.
    container.listen(cartCountProvider, (_, _) {});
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
    expect(api.routes.where((r) => r == 'GET /shoppingcart'), hasLength(2));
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

    final added = controller.addVariant(5001, 1);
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
        'GET /storefront/products/a5-notebook' => FakeReply.ok(
          detailsJson(id: 1),
        ),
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
    expect((add.data as Map)['Data'], {'VariantId': 5001, 'Quantity': 1});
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

  Map<String, dynamic> totals({
    num toMinimum = 0,
    num? toFree = 2000,
    bool free = false,
  }) => {
    'TotalBeforeShipping': 2800,
    'FormattedTotalBeforeShipping': 'tk 2,800.00',
    'AmountToOrderMinimum': toMinimum,
    'FormattedAmountToOrderMinimum': toMinimum > 0 ? 'tk 100.00' : null,
    'FreeShippingOverAmount': toFree == null ? null : 5000,
    'AmountToFreeShipping': toFree,
    'FormattedAmountToFreeShipping': (toFree ?? 0) > 0 ? 'tk 2,000.00' : null,
    'IsFreeShipping': free,
  };

  Future<void> openCart(WidgetTester tester, FakeApi api) async {
    await pumpApp(tester, api);
    await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
    await tester.pumpAndSettle();
  }

  FakeApi cartApi(
    Map<String, dynamic> cart, [
    FakeReply? Function(String route)? other,
  ]) => storeApi(
    (route, _) =>
        route == 'GET /shoppingcart' ? FakeReply.ok(cart) : other?.call(route),
  );

  const checkoutNote = 'Delivery charges are shown at checkout.';
  for (final (name, values, note, bar) in [
    (
      'below free delivery',
      totals(),
      'Add tk 2,000.00 more for free delivery',
      true,
    ),
    (
      'with free delivery',
      totals(toFree: 0, free: true),
      'You get free delivery',
      false,
    ),
    ('without a delivery offer', totals(toFree: null), checkoutNote, false),
  ]) {
    testWidgets('shows the total and the delivery line $name', (tester) async {
      await openCart(
        tester,
        cartApi(cartJson(items: [lineJson()], totals: values)),
      );

      await tester.scrollUntilVisible(
        find.text(note),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      // The totals card and the bottom bar.
      expect(find.text('tk 2,800.00'), findsNWidgets(2));
      expect(
        find.byType(LinearProgressIndicator),
        bar ? findsOneWidget : findsNothing,
      );
    });
  }

  testWidgets('keeps the old cart page for an older server', (tester) async {
    await openCart(tester, cartApi(cartJson(items: [lineJson()])));

    expect(find.text('Move to wishlist'), findsNothing);
    expect(find.text('Total'), findsNothing);
    expect(find.text('Subtotal'), findsWidgets);
  });

  testWidgets('says once what the minimum order still needs', (tester) async {
    await openCart(
      tester,
      cartApi({
        ...cartJson(
          items: [lineJson()],
          allowed: false,
          totals: totals(toMinimum: 100),
        ),
        'Warnings': ['Minimum order sub-total amount is tk 3,000.00'],
      }),
    );

    expect(find.text('Add tk 100.00 more to place an order'), findsOneWidget);
    expect(find.textContaining('Minimum order'), findsNothing);
  });

  testWidgets('moves a line to the wishlist and reads it again', (
    tester,
  ) async {
    final api = cartApi(
      cartJson(items: [lineJson()], totals: totals()),
      (route) => route == 'POST /shoppingcart/items/a1/movetowishlist'
          ? FakeReply.ok(cartJson(totals: totals()))
          : null,
    );
    await openCart(tester, api);

    await tester.tap(find.text('Move to wishlist'));
    await tester.pumpAndSettle();

    expect(find.text('Moved to your wishlist'), findsOneWidget);
    expect(find.text('Your cart is empty'), findsOneWidget);
    expect(api.routes.last, 'GET /wishlist');
  });

  testWidgets('keeps the line when the wishlist refuses it', (tester) async {
    await openCart(
      tester,
      cartApi(
        cartJson(items: [lineJson()], totals: totals()),
        (route) => route.endsWith('/movetowishlist')
            ? FakeReply.error(400, ['This product is no longer sold'])
            : null,
      ),
    );

    await tester.tap(find.text('Move to wishlist'));
    await tester.pumpAndSettle();

    expect(find.text('This product is no longer sold'), findsOneWidget);
    expect(find.text('Canvas Sneaker'), findsOneWidget);
  });

  testWidgets('offers no move when the wishlist is off', (tester) async {
    await openCart(
      tester,
      cartApi(
        cartJson(items: [lineJson()], totals: totals()),
        (route) => route == 'GET /home/applandingsettings'
            ? FakeReply.ok({'WishlistEnabled': false})
            : null,
      ),
    );

    expect(find.text('Canvas Sneaker'), findsOneWidget);
    expect(find.text('Move to wishlist'), findsNothing);
  });

  for (final refusal in [null, 'This product is out of stock']) {
    testWidgets('Undo adds the removed line again ($refusal)', (tester) async {
      final api = cartApi(
        cartJson(items: [lineJson()]),
        (route) => switch (route) {
          'DELETE /shoppingcart/items/a1' => FakeReply.ok(cartJson()),
          'POST /shoppingcart/items' =>
            refusal == null
                ? FakeReply.ok({}, message: 'Added')
                : FakeReply.error(400, [refusal]),
          _ => null,
        },
      );
      await openCart(tester, api);
      await tester.tap(find.text('Remove'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();

      final add = api.requests.singleWhere(
        (r) => r.method == 'POST' && r.path == '/shoppingcart/items',
      );
      final data = (add.data as Map)['Data'] as Map;
      expect(data['VariantId'], lineJson()['VariantId']);
      expect(data.containsKey('ProductId'), isFalse);
      expect(data.containsKey('Attributes'), isFalse);
      expect(data['Quantity'], 2);
      // The cart is read again.
      expect(api.routes.last, 'GET /shoppingcart');
      if (refusal != null) expect(find.text(refusal), findsOneWidget);
    });
  }
}
