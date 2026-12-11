import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/pump_app.dart';

void main() {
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
