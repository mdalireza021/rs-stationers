import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/core/utils/validators.dart';
import 'package:rs_stationers/features/catalog/domain/entities/listing_query.dart';
import 'package:rs_stationers/features/catalog/presentation/widgets/filter_sheet.dart';
import 'package:rs_stationers/features/product/presentation/providers/product_providers.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/pump_app.dart';

void main() {
  test('limits the password length', () {
    expect(Validators.newPassword('a' * 128), isNull);
    expect(Validators.newPassword('a' * 129), isNotNull);
  });

  test('an optional choice can be taken back', () async {
    final details = detailsJson();
    ((details['Attributes'] as List).single as Map)['IsRequired'] = false;
    final api = FakeApi(
      (route, _) => route == 'GET /product/1001'
          ? FakeReply.ok(details)
          : FakeReply.ok(offerJson()),
    );
    final container = fakeContainer(api);
    addTearDown(container.dispose);
    final provider = productControllerProvider(1001);
    container.listen(provider, (_, _) {});
    final first = await container.read(provider.future);

    await container
        .read(provider.notifier)
        .select(first.product.attributes.single, 11);

    expect(container.read(provider).value!.selected[1], isEmpty);
  });

  testWidgets('choosing the current sort closes the sheet', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showSortSheet(context, ProductSort.values.first),
            child: const Text('Sort'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Sort'));
    await tester.pumpAndSettle();

    await tester.tap(find.text(ProductSort.values.first.label));
    await tester.pumpAndSettle();

    expect(find.byType(BottomSheet), findsNothing);
  });

  testWidgets('pull to refresh waits for the new cart', (tester) async {
    final reload = Completer<void>();
    var reads = 0;
    await pumpApp(
      tester,
      storeApi(
        (route, _) => route != 'GET /shoppingcart'
            ? null
            : FakeReply.ok(
                cartJson(items: [lineJson()]),
                wait: reads++ == 0 ? null : reload.future,
              ),
      ),
    );
    await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
    await tester.pumpAndSettle();

    await tester.fling(find.text('Canvas Sneaker'), const Offset(0, 400), 1000);
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    expect(find.byType(RefreshProgressIndicator), findsOneWidget);

    reload.complete();
    await tester.pumpAndSettle();
    expect(find.byType(RefreshProgressIndicator), findsNothing);
  });

  testWidgets('says when ordering again added nothing', (tester) async {
    await pumpApp(
      tester,
      storeApi(
        (route, _) => switch (route) {
          'GET /order/history' => FakeReply.ok({
            'Orders': [
              {'OrderId': 1, 'CustomOrderNumber': 'RS-000001'},
            ],
            'PageNumber': 1,
            'TotalPages': 1,
          }),
          'GET /order/1' => FakeReply.ok(orderJson(placed: true)),
          'POST /order/1/reorder' => FakeReply.ok({'AddedProducts': 0}),
          _ => null,
        },
      ),
      store: MemoryTokenStore('jwt'),
    );
    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    await tester.tap(find.text('My orders'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('RS-000001'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Order again'));
    await tester.pumpAndSettle();

    expect(find.text('No items could be added'), findsOneWidget);
  });

  testWidgets('does not save without a city when cities did not load', (
    tester,
  ) async {
    final api = storeApi(
      (route, _) => switch (route) {
        'GET /customer/addresses' => FakeReply.ok({
          'Addresses': <Object>[],
          'MaxAddresses': 10,
        }),
        'GET /directory/districts' => FakeReply.ok([
          {'Id': 14, 'Name': 'Dhaka'},
        ]),
        'GET /directory/districts/14/cities' => FakeReply.error(500, ['Down']),
        _ => null,
      },
    );
    await pumpApp(tester, api, store: MemoryTokenStore('jwt'));
    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Addresses'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add address'));
    await tester.pumpAndSettle();

    Future<void> reveal(Finder finder) async {
      await tester.ensureVisible(finder);
      await tester.pump();
    }

    for (final (label, text) in [
      ('First name', 'Jane'),
      ('Last name', 'Doe'),
      ('Phone', '01700000000'),
      ('Street address', 'Road 1'),
    ]) {
      final field = find.widgetWithText(TextFormField, label);
      await reveal(field);
      await tester.enterText(field, text);
    }
    final district = find.widgetWithText(TextFormField, 'District');
    await reveal(district);
    await tester.tap(district);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dhaka'));
    await tester.pumpAndSettle();
    await reveal(find.text('Save address'));
    await tester.tap(find.text('Save address'));
    await tester.pumpAndSettle();

    expect(api.routes, isNot(contains('POST /customer/addresses')));
  });
}
