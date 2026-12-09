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

/// A server that remembers one product's quantity.
class Shop {
  Shop({
    this.quantity = 0,
    this.product = const {},
    this.hasOptions = false,
    this.settings = const {},
  });

  int quantity;
  final Map<String, dynamic> product;
  final bool hasOptions;
  final Map<String, dynamic> settings;

  /// Answers the next change instead of making it.
  FakeReply? refusal;
  bool offline = false;

  /// Holds back answers to changes.
  Completer<void>? slow;

  late final api = storeApi(_handle);

  List<int> get sent => [
    for (final request in api.requests)
      if (request.method == 'PUT')
        ((request.data as Map)['Data'] as Map)['Quantity'] as int,
  ];

  FakeReply? _handle(String route, RequestOptions request) {
    switch (route) {
      case 'GET /home/applandingsettings':
        return FakeReply.ok(settings);
      case 'GET /home/featuredproducts':
        return FakeReply.ok([
          {...productJson(), ...product},
        ]);
      case 'GET /shoppingcart/products':
        return FakeReply.ok({
          'Items': [
            if (quantity > 0)
              {
                'ProductId': 1,
                'Quantity': quantity,
                'RedirectToProductDetails': hasOptions,
              },
          ],
          'TotalShoppingCartProducts': quantity,
        });
      case 'GET /shoppingcart':
        return FakeReply.ok({
          ...cartJson(),
          'TotalShoppingCartProducts': quantity,
        });
      case 'PUT /shoppingcart/products/1':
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
        if (!hasOptions) {
          quantity = ((request.data as Map)['Data'] as Map)['Quantity'] as int;
        }
        return FakeReply.ok({
          'ProductId': 1,
          'Quantity': quantity,
          'RedirectToProductDetails': hasOptions,
          'TotalShoppingCartProducts': quantity,
        }, wait: slow?.future);
      case 'GET /product/1':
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

  testWidgets('starts at the minimum and stops at the maximum', (tester) async {
    final shop = Shop(
      product: {'OrderMinimumQuantity': 2, 'OrderMaximumQuantity': 3},
    );
    await pumpApp(tester, shop.api);

    await tap(tester, add);
    await tap(tester, more);
    await tap(tester, more);
    expect(shown(3), findsOneWidget);
    expect(find.byType(ProductPage), findsNothing);

    await tap(tester, less);
    await tap(tester, remove);
    expect(shop.sent, [2, 3, 2, 0]);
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
    int lists() =>
        shop.api.routes.where((r) => r == 'GET /home/featuredproducts').length;
    final before = lists();

    await tap(tester, add);

    expect(find.text('Product is not available'), findsOneWidget);
    expect(lists(), before + 1);
  });

  testWidgets('required options open the product without a change', (
    tester,
  ) async {
    final shop = Shop(product: {'RequiresAttributes': true});
    await pumpApp(tester, shop.api);

    await tap(tester, choose);

    expect(find.byType(ProductPage), findsOneWidget);
    expect(shop.sent, isEmpty);
  });

  testWidgets('optional options open the product when the server says so', (
    tester,
  ) async {
    final shop = Shop(hasOptions: true);
    await pumpApp(tester, shop.api);

    await tap(tester, add);

    expect(find.byType(ProductPage), findsOneWidget);
    expect(shop.sent, [1]);
    expect(shop.quantity, 0);
  });

  testWidgets('does not open the product once the shopper has moved on', (
    tester,
  ) async {
    final shop = Shop(hasOptions: true)..slow = Completer();
    await pumpApp(tester, shop.api);

    await tap(tester, add);
    await tester.tap(find.text('Cart'));
    await tester.pumpAndSettle();
    shop.slow!.complete();
    await tester.pumpAndSettle();

    expect(find.byType(ProductPage), findsNothing);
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

  for (final blocked in [
    {'InStock': false},
    {'DisableBuyButton': true},
  ]) {
    testWidgets('$blocked can only be taken out', (tester) async {
      final shop = Shop(quantity: 1, product: blocked);
      await pumpApp(tester, shop.api);

      await tester.tap(find.byTooltip(more), warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(shop.sent, isEmpty);
      expect(find.byType(ProductPage), findsNothing);

      await tap(tester, remove);
      expect(find.byTooltip(add), findsNothing);
    });
  }

  testWidgets('a store without a cart has no control', (tester) async {
    final shop = Shop(settings: {'ShoppingCartEnabled': false});
    await pumpApp(tester, shop.api);

    expect(find.byTooltip(add), findsNothing);
  });

  testWidgets('a server without the new route has no control', (tester) async {
    // The default fake answers it with 404.
    await pumpApp(tester, storeApi());

    expect(find.text('A5 Notebook'), findsOneWidget);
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

  test('a change on the cart page reaches the cards', () async {
    final shop = Shop(quantity: 2);
    final container = fakeContainer(shop.api);
    addTearDown(container.dispose);
    container.listen(quickCartControllerProvider, (_, _) {});
    await container.read(quickCartControllerProvider.future);

    shop.quantity = 7;
    await container.read(cartControllerProvider.notifier).reload();
    await pumpEventQueue();

    final cards = container.read(quickCartControllerProvider).value!;
    expect(cards.quantityOf(1), 7);
  });

  test('taps never carry over to the next shopper', () async {
    final shop = Shop()..slow = Completer();
    final container = fakeContainer(shop.api);
    addTearDown(container.dispose);
    container.listen(quickCartControllerProvider, (_, _) {});
    await container.read(quickCartControllerProvider.future);
    final cards = container.read(quickCartControllerProvider.notifier);

    final first = cards.setQuantity(1, 1);
    await pumpEventQueue();
    cards.setQuantity(1, 5);
    await container.read(sessionProvider.notifier).signIn('token');
    shop.slow!.complete();
    await first;
    await pumpEventQueue();

    expect(shop.sent, [1]);
    expect(container.read(quickCartControllerProvider).value!.targets, isEmpty);
  });
}
