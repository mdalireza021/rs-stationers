import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/core/session/session.dart';
import 'package:rs_stationers/features/account/account_injection.dart';

import '../support/fake_api.dart';
import '../support/pump_app.dart';

void main() {
  test('a password change keeps the new token', () async {
    final store = MemoryTokenStore('old');
    final api = FakeApi((_, _) => FakeReply.ok({'Token': 'new'}));
    final container = fakeContainer(api, store: store);
    addTearDown(container.dispose);

    await container.read(changePasswordProvider)('secret1', 'secret2');

    expect(store.token, 'new');
    expect(container.read(sessionProvider), 'new');
  });

  testWidgets('asks for the password only when the email changes', (
    tester,
  ) async {
    await pumpApp(tester, storeApi(), store: MemoryTokenStore('jwt'));

    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    expect(find.text('jane@example.com'), findsOneWidget);
    await tester.tap(find.widgetWithText(ListTile, 'Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Current password (to change email)'), findsNothing);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'new@example.com',
    );
    await tester.pumpAndSettle();

    expect(find.text('Current password (to change email)'), findsOneWidget);
  });

  testWidgets('screens fit with very large text', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await pumpApp(tester, storeApi(), store: MemoryTokenStore('jwt'));
    for (final icon in [
      Icons.grid_view_outlined,
      Icons.shopping_cart_outlined,
      Icons.favorite_border,
      Icons.person_outline,
    ]) {
      await tester.tap(find.byIcon(icon));
      await tester.pumpAndSettle();
    }

    expect(tester.takeException(), isNull);
  });
}
