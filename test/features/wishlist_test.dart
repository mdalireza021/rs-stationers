import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/features/product/domain/entities/attribute_selection.dart';
import 'package:rs_stationers/features/wishlist/domain/entities/wishlist.dart';

import 'package:rs_stationers/features/wishlist/presentation/providers/wishlist_providers.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/pump_app.dart';

void main() {
  test('adding finishes only once the list has been read again', () async {
    final reload = Completer<void>();
    var reads = 0;
    final api = FakeApi(
      (route, _) => FakeReply.ok({
        'Items': <Object>[],
      }, wait: route == 'GET /wishlist' && reads++ > 0 ? reload.future : null),
    );
    final container = fakeContainer(api);
    addTearDown(container.dispose);
    container.listen(wishlistControllerProvider, (_, _) {});
    await container.read(wishlistControllerProvider.future);

    var done = false;
    final added = container
        .read(wishlistControllerProvider.notifier)
        .add(1, 1, const [])
        .then((_) => done = true);
    await pumpEventQueue();
    expect(done, isFalse);

    reload.complete();
    await added;
  });

  test('adding succeeds even if reading the list again fails', () async {
    var reads = 0;
    final api = FakeApi(
      (route, _) => route == 'GET /wishlist' && reads++ > 0
          ? FakeReply.error(500, ['Down'])
          : FakeReply.ok({'Items': <Object>[]}),
    );
    final container = fakeContainer(api);
    addTearDown(container.dispose);
    container.listen(wishlistControllerProvider, (_, _) {});
    await container.read(wishlistControllerProvider.future);

    await expectLater(
      container.read(wishlistControllerProvider.notifier).add(1, 1, const []),
      completes,
    );
  });

  test('finds a line only for the same options', () {
    final wishlist = Wishlist.fromJson({
      'Items': [lineJson()],
    });

    expect(
      wishlist.find(1001, const [
        AttributeSelection(attributeId: 1, valueIds: [11]),
      ]),
      isNotNull,
    );
    expect(
      wishlist.find(1001, const [
        AttributeSelection(attributeId: 1, valueIds: [13]),
      ]),
      isNull,
    );
  });

  testWidgets('moves a line to the cart', (tester) async {
    final api = storeApi(
      (route, _) => switch (route) {
        'GET /wishlist' => FakeReply.ok({
          'Items': [lineJson()],
        }),
        'POST /wishlist/items/a1/movetocart' => FakeReply.ok({
          'Items': <Object>[],
        }),
        _ => null,
      },
    );
    await pumpApp(tester, api);

    await tester.tap(find.byIcon(Icons.favorite_border));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Move to cart'));
    await tester.pumpAndSettle();

    expect(find.text('Your wishlist is empty'), findsOneWidget);
    expect(api.routes.where((r) => r == 'GET /shoppingcart'), hasLength(2));
  });
}
