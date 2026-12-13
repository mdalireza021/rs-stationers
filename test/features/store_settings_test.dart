import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/core/utils/open_link.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/pump_app.dart';

void main() {
  final opened = <Uri>[];
  setUp(opened.clear);

  final opener = linkOpenerProvider.overrideWithValue((uri) async {
    opened.add(uri);
    return true;
  });

  test('opens web addresses only', () {
    expect(webLink('https://example.com/a'), isNotNull);
    for (final other in [
      null,
      '',
      '/relative',
      'javascript:alert(1)',
      'file:///etc/passwd',
      'tel:123',
    ]) {
      expect(webLink(other), isNull, reason: '$other');
    }
  });

  testWidgets('the update screen opens the store listing', (tester) async {
    await pumpApp(
      tester,
      storeApi(
        (route, _) => route == 'GET /home/applandingsettings'
            ? FakeReply.ok({
                'AndroidVersion': '2.0.0',
                'AndriodForceUpdate': true,
                'PlayStoreUrl': 'https://example.com/app',
              })
            : null,
      ),
      overrides: [opener],
    );

    await tester.tap(find.widgetWithText(FilledButton, 'Update'));

    expect(opened, [Uri.parse('https://example.com/app')]);
  });

  testWidgets('a slide can link to a web page', (tester) async {
    await pumpApp(
      tester,
      storeApi(
        (route, _) => route == 'GET /home/sliders'
            ? FakeReply.ok({
                'IsEnabled': true,
                'Sliders': [
                  {
                    'Id': 1,
                    'Title': 'Sale',
                    'LinkType': 'Url',
                    'Url': 'https://example.com/sale',
                  },
                ],
              })
            : null,
      ),
      overrides: [opener],
    );

    await tester.tap(find.bySemanticsLabel('Sale'));

    expect(opened, [Uri.parse('https://example.com/sale')]);
  });

  testWidgets('links in information pages open', (tester) async {
    await pumpApp(
      tester,
      storeApi(
        (route, _) => switch (route) {
          'GET /topics' => FakeReply.ok([
            {'Id': 1, 'Title': 'About us', 'SeName': 'about-us'},
          ]),
          'GET /topics/sename/about-us' => FakeReply.ok({
            'Id': 1,
            'Title': 'About us',
            'Body': '<p><a href="https://example.com/us">Our site</a></p>',
          }),
          _ => null,
        },
      ),
      overrides: [opener],
    );
    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    await tester.tap(find.text('About us'));
    await tester.pumpAndSettle();

    await tester.tapOnText(find.textRange.ofSubstring('Our site'));
    await tester.pumpAndSettle();

    expect(opened, [Uri.parse('https://example.com/us')]);
  });

  testWidgets('the header shows the store logo when it sends one', (
    tester,
  ) async {
    await pumpApp(
      tester,
      storeApi(
        (route, _) => route == 'GET /home/applandingsettings'
            ? FakeReply.ok({'LogoUrl': 'https://example.com/logo.png'})
            : null,
      ),
    );

    final logo = tester.widget<CachedNetworkImage>(
      find.byType(CachedNetworkImage).first,
    );
    expect(logo.imageUrl, 'https://example.com/logo.png');
  });

  testWidgets('the header keeps the bundled logo without a logo address', (
    tester,
  ) async {
    await pumpApp(
      tester,
      storeApi(
        (route, _) => route == 'GET /home/applandingsettings'
            ? FakeReply.ok({'LogoUrl': ''})
            : null,
      ),
    );

    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Image &&
            w.image is AssetImage &&
            (w.image as AssetImage).assetName == 'assets/images/logo.png',
      ),
      findsOneWidget,
    );
  });

  testWidgets('hides what the store has switched off', (tester) async {
    await pumpApp(
      tester,
      storeApi(
        (route, _) => switch (route) {
          'GET /home/applandingsettings' => FakeReply.ok({
            'WishlistEnabled': false,
            'ShoppingCartEnabled': false,
          }),
          'GET /storefront/products/a5-notebook' => FakeReply.ok(
            detailsJson(id: 1),
          ),
          _ => null,
        },
      ),
    );

    await tester.tap(find.text('A5 Notebook'));
    await tester.pumpAndSettle();
    expect(find.text('Add to cart'), findsNothing);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.favorite_border));
    await tester.pumpAndSettle();
    expect(find.text('The wishlist is not available'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Ordering is not available'), findsOneWidget);
  });
}
