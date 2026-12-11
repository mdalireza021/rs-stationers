import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/features/home/domain/entities/app_settings.dart';

import 'support/fake_api.dart';
import 'support/pump_app.dart';

void main() {
  testWidgets('shows the tabs and the home sections', (tester) async {
    await pumpApp(tester, storeApi());

    for (final tab in ['Home', 'Categories', 'Cart', 'Wishlist', 'Account']) {
      expect(find.widgetWithText(NavigationBar, tab), findsOneWidget);
    }
    expect(find.text('Search products'), findsOneWidget);
    expect(find.text('Stationery'), findsOneWidget);
    expect(find.text('A5 Notebook'), findsOneWidget);
    expect(find.text('tk 108.00'), findsOneWidget);
    expect(find.text('SALE'), findsOneWidget);
  });

  testWidgets('a closed store blocks the app', (tester) async {
    await pumpApp(
      tester,
      storeApi(
        (route, _) => route == 'GET /home/applandingsettings'
            ? FakeReply.ok({'StoreClosed': true})
            : null,
      ),
    );

    expect(find.text('We are closed for now'), findsOneWidget);
  });

  testWidgets('a failed home page offers a retry', (tester) async {
    var fail = true;
    await pumpApp(
      tester,
      storeApi(
        (route, _) => route == 'GET /storefront/collections/featured' && fail
            ? FakeReply.error(500, [])
            : null,
      ),
    );
    expect(find.text('Try again'), findsOneWidget);

    fail = false;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();

    expect(find.text('A5 Notebook'), findsOneWidget);
  });

  test('compares versions part by part', () {
    expect(isOlderVersion('1.0.0', '1.0.1'), isTrue);
    expect(isOlderVersion('1.10.0', '1.9.0'), isFalse);
    expect(isOlderVersion('1.0.0', '1.0'), isFalse);
  });
}
