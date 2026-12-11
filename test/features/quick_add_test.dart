import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rs_stationers/core/session/session.dart';
import 'package:rs_stationers/features/cart/presentation/providers/cart_providers.dart';
import 'package:rs_stationers/features/cart/presentation/providers/quick_cart_providers.dart';
import 'package:rs_stationers/features/cart/presentation/widgets/card_cart_control.dart';
import 'package:rs_stationers/features/product/presentation/pages/product_page.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/pump_app.dart';

const add = 'Add A5 Notebook to cart';
const more = 'Increase quantity of A5 Notebook';
const less = 'Decrease quantity of A5 Notebook';
const remove = 'Remove A5 Notebook from cart';
const choose = 'Choose options for A5 Notebook';

/// A server that remembers one variant's quantity.
class Shop {
  Shop({
    this.quantity = 0,
    this.product = const {},
    this.line = const {},
    this.hasOptions = false,
    this.settings = const {},
  });

  int quantity;
  final Map<String, dynamic> product;

  /// Overrides on the cart line, for its limits.
  final Map<String, dynamic> line;
  final bool hasOptions;
  final Map<String, dynamic> settings;

  /// Answers the next change instead of making it.
  FakeReply? refusal;
  bool offline = false;

  /// Holds back answers to changes.
  Completer<void>? slow;

  late final api = storeApi(_handle);

  /// The quantities asked for, 0 being a removal.
  List<int> get sent => [
    for (final request in api.requests)
      if (request.method != 'GET')
        request.method == 'DELETE'
            ? 0
            : ((request.data as Map)['Data'] as Map)['Quantity'] as int,
  ];

  Map<String, dynamic> _cart() => cartJson(
    items: [
      if (quantity > 0)
        {
          ...lineJson(quantity: quantity),
          'ProductId': 0,
          'VariantId': 5001,
          'CatalogProductId': 1,
          'OrderMaximumQuantity': null,
          ...line,
        },
    ],
  );

  FakeReply? _handle(String route, RequestOptions request) {
    switch (route) {
      case 'GET /home/applandingsettings':
        return FakeReply.ok(settings);
      case 'GET /storefront/collections/featured':
        return FakeReply.ok(
          pageJson([
            {...productJson(), 'HasOptions': hasOptions, ...product},
          ]),
        );
      case 'GET /shoppingcart':
        return FakeReply.ok(_cart());
      case 'POST /shoppingcart/items':
      case 'PUT /shoppingcart/items/a1':
      case 'DELETE /shoppingcart/items/a1':
        if (offline) {
          throw DioException.connectionError(
            requestOptions: request,
            reason: 'offline',
          );
        }
        final refused = refusal;
        if (refused != null) {
          refusal = null;
          return refused;
        }
        quantity = request.method == 'DELETE'
            ? 0
            : ((request.data as Map)['Data'] as Map)['Quantity'] as int;
        return FakeReply.ok(
          request.method == 'POST' ? {} : _cart(),
          wait: slow?.future,
        );
      case 'GET /storefront/products/a5-notebook':
        return FakeReply.ok(detailsJson(id: 1));
      default:
        return null;
    }
  }
}

Future<void> tap(WidgetTester tester, String tooltip) async {
  await tester.tap(find.byTooltip(tooltip));
  await tester.pumpAndSettle();
}

/// The number between − and +.
Finder shown(int quantity) => find.descendant(
  of: find.byType(CardCartControl),
  matching: find.text('$quantity'),
);

Finder badge(int count) =>
    find.descendant(of: find.byType(Badge), matching: find.text('$count'));

void main() {
  testWidgets('adds, steps and removes, with the badge following', (
    tester,
  ) async {
    final shop = Shop();
    await pumpApp(tester, shop.api);

    await tap(tester, add);
    expect(shown(1), findsOneWidget);
    expect(badge(1), findsOneWidget);

    await tap(tester, more);
    expect(shown(2), findsOneWidget);
    expect(badge(2), findsOneWidget);

    await tap(tester, less);
    await tap(tester, remove);
    expect(find.byTooltip(add), findsOneWidget);
    expect(badge(1), findsNothing);
    expect(shop.sent, [1, 2, 1, 0]);
    // The product page was never opened.
    expect(find.byType(ProductPage), findsNothing);
  });

  testWidgets('keeps within the limits of the cart line', (tester) async {
    final shop = Shop(
      quantity: 2,
      line: {'OrderMinimumQuantity': 2, 'OrderMaximumQuantity': 3},
    );
    await pumpApp(tester, shop.api);

    await tap(tester, more);
    await tap(tester, more);
    expect(shown(3), findsOneWidget);

    await tap(tester, less);
    await tap(tester, remove);
    expect(shop.sent, [3, 2, 0]);
  });

  testWidgets('fast taps send only the latest number', (tester) async {
    final shop = Shop()..slow = Completer();
    await pumpApp(tester, shop.api);

    await tap(tester, add);
    for (var i = 0; i < 4; i++) {
      await tap(tester, more);
    }
    expect(shown(5), findsOneWidget);
    expect(shop.sent, [1]);

    shop.slow!.complete();
    await tester.pumpAndSettle();
    expect(shop.sent, [1, 5]);
    expect(shown(5), findsOneWidget);
    expect(badge(5), findsOneWidget);
  });

  testWidgets('a refusal shows why and restores the number', (tester) async {
    final shop = Shop(quantity: 4)
      ..refusal = FakeReply.error(400, ['Only 4 left in stock']);
    await pumpApp(tester, shop.api);

    await tap(tester, more);

    expect(find.text('Only 4 left in stock'), findsOneWidget);
    expect(shown(4), findsOneWidget);
    expect(find.text('Retry'), findsNothing);
  });

  testWidgets('a refused decrease offers to remove the product', (
    tester,
  ) async {
    final shop = Shop(quantity: 9)
      ..refusal = FakeReply.error(400, ['Only 4 left in stock']);
    await pumpApp(tester, shop.api);

    await tap(tester, less);
    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();

    expect(shop.sent, [8, 0]);
    expect(find.byTooltip(add), findsOneWidget);
  });

  testWidgets('without a connection it restores and can retry', (tester) async {
    final shop = Shop()..offline = true;
    await pumpApp(tester, shop.api);

    await tap(tester, add);
    expect(find.byTooltip(add), findsOneWidget);

    shop.offline = false;
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(shown(1), findsOneWidget);
  });

  testWidgets('a product no longer sold refreshes the list', (tester) async {
    final shop = Shop()
      ..refusal = FakeReply.error(404, ['Product is not available']);
    await pumpApp(tester, shop.api);
    int lists() => shop.api.routes
        .where((r) => r == 'GET /storefront/collections/featured')
        .length;
    final before = lists();

    await tap(tester, add);

    expect(find.text('Product is not available'), findsOneWidget);
    expect(lists(), before + 1);
  });

  testWidgets('a product with options opens its page', (tester) async {
    final shop = Shop(hasOptions: true);
    await pumpApp(tester, shop.api);

    await tap(tester, choose);

    expect(find.byType(ProductPage), findsOneWidget);
    expect(shop.sent, isEmpty);
  });

  testWidgets('a product with options in the cart shows its count', (
    tester,
  ) async {
    final shop = Shop(quantity: 3, hasOptions: true);
    await pumpApp(tester, shop.api);

    expect(shown(3), findsOneWidget);
    expect(find.byTooltip(more), findsNothing);
    await tap(tester, choose);
    expect(find.byType(ProductPage), findsOneWidget);
  });

  testWidgets('an out of stock product can only be taken out', (tester) async {
    final shop = Shop(quantity: 1, product: {'Availability': 'OUT_OF_STOCK'});
    await pumpApp(tester, shop.api);

    await tester.tap(find.byTooltip(more), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(shop.sent, isEmpty);
    expect(find.byType(ProductPage), findsNothing);

    await tap(tester, remove);
    expect(find.byTooltip(add), findsNothing);
  });

  testWidgets('a store without a cart has no control', (tester) async {
    final shop = Shop(settings: {'ShoppingCartEnabled': false});
    await pumpApp(tester, shop.api);

    expect(find.byTooltip(add), findsNothing);
  });

  testWidgets('fits a narrow screen with large text', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    final shop = Shop(quantity: 100);
    await pumpApp(tester, shop.api);
    tester.view.physicalSize = const Size(320, 700);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  test('taps never carry over to the next shopper', () async {
    final shop = Shop()..slow = Completer();
    final container = fakeContainer(shop.api);
    addTearDown(container.dispose);
    container.listen(quickCartControllerProvider, (_, _) {});
    container.listen(cartControllerProvider, (_, _) {});
    await container.read(cartControllerProvider.future);
    final cards = container.read(quickCartControllerProvider.notifier);

    final first = cards.setQuantity(5001, 1);
    await pumpEventQueue();
    cards.setQuantity(5001, 5);
    await container.read(sessionProvider.notifier).signIn('token');
    shop.slow!.complete();
    await first;
    await pumpEventQueue();

    expect(shop.sent, [1]);
    expect(container.read(quickCartControllerProvider), isEmpty);
  });
}
