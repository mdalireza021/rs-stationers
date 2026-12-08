import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/core/session/session.dart';
import 'package:rs_stationers/features/account/account_injection.dart';
import 'package:rs_stationers/features/home/home_injection.dart';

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

  test('reads the store settings without the token', () async {
    final api = FakeApi((_, _) => FakeReply.ok(<String, dynamic>{}));
    final container = fakeContainer(api, store: MemoryTokenStore('expired'));
    addTearDown(container.dispose);

    await container.read(homeRepositoryProvider).getSettings();

    expect(api.requests.single.headers.containsKey('Token'), isFalse);
  });

  test('is signed in as soon as it has a token', () async {
    final write = Completer<void>();
    final container = fakeContainer(
      FakeApi((_, _) => FakeReply.ok(null)),
      store: _SlowTokenStore(write.future),
    );
    addTearDown(container.dispose);

    final done = container.read(sessionProvider.notifier).signIn('new');

    expect(container.read(sessionProvider), 'new');
    write.complete();
    await done;
  });

  testWidgets('stops asking for the password once the email is saved', (
    tester,
  ) async {
    var email = 'jane@example.com';
    await pumpApp(
      tester,
      storeApi((route, request) {
        if (route == 'POST /customer/info') email = 'new@example.com';
        return route.endsWith('/customer/info')
            ? FakeReply.ok({
                'FirstName': 'Jane',
                'LastName': 'Doe',
                'Email': email,
                'Phone': '+8801700000000',
              })
            : null;
      }),
      store: MemoryTokenStore('jwt'),
    );
    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, 'Profile'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'new@example.com',
    );
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Current password (to change email)'),
      'secret1',
    );
    await tester.ensureVisible(find.text('Save changes'));
    await tester.tap(find.text('Save changes'));
    await tester.pumpAndSettle();

    expect(find.text('Your profile was saved'), findsOneWidget);
    expect(find.text('Current password (to change email)'), findsNothing);
  });

  testWidgets('offers to retry information pages that did not load', (
    tester,
  ) async {
    var reads = 0;
    await pumpApp(
      tester,
      storeApi(
        (route, _) => route != 'GET /topics'
            ? null
            : reads++ == 0
            ? FakeReply.error(500, ['Down'])
            : FakeReply.ok([
                {'Id': 1, 'Title': 'About us', 'SeName': 'about-us'},
              ]),
      ),
    );
    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('About us'), findsOneWidget);
  });
}

class _SlowTokenStore extends MemoryTokenStore {
  _SlowTokenStore(this.done);

  final Future<void> done;

  @override
  Future<void> write(String value) async {
    await done;
    await super.write(value);
  }
}
