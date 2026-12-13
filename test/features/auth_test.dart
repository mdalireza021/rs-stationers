import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/features/auth/auth_injection.dart';
import 'package:rs_stationers/features/auth/domain/entities/customer_form.dart';
import 'package:rs_stationers/features/cart/presentation/providers/cart_providers.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/pump_app.dart';

void main() {
  test('sign in keeps the token and reloads the cart with it', () async {
    final store = MemoryTokenStore();
    final api = FakeApi(
      (route, _) => route == 'POST /customer/login'
          ? FakeReply.ok({'Token': 'jwt'})
          : FakeReply.ok(cartJson()),
    );
    final container = fakeContainer(api, store: store);
    addTearDown(container.dispose);
    container.listen(cartControllerProvider, (_, _) {});
    await container.read(cartControllerProvider.future);

    await container.read(signInProvider)(' a@b.co ', 'secret1');
    await container.read(cartControllerProvider.future);

    final body = (api.requests[1].data as Map)['Data'] as Map;
    expect(body.keys, hasLength(7));
    expect(body['Email'], 'a@b.co');
    expect(store.token, 'jwt');
    expect(api.requests.last.headers['Token'], 'jwt');
  });

  test('signing out works offline', () async {
    final store = MemoryTokenStore('jwt');
    final api = FakeApi((_, _) => FakeReply.error(503, []));
    final container = fakeContainer(api, store: store);
    addTearDown(container.dispose);

    await container.read(signOutProvider)();

    expect(store.token, isNull);
  });

  test('sends back only the documented profile properties', () {
    const form = CustomerForm({
      'FullName': 'A B',
      'AvatarUrl': 'x',
      'Surprise': true,
    });

    final body = form.toBody(password: 'secret1');

    expect(body.keys, [...CustomerForm.properties, 'Password']);
    expect(body['FullName'], 'A B');
    expect(body, isNot(contains('AvatarUrl')));
  });

  testWidgets('shows the server message for a wrong password', (tester) async {
    await pumpApp(
      tester,
      storeApi(
        (route, _) => route == 'POST /customer/login'
            ? FakeReply.error(401, ['Wrong email or password'])
            : null,
      ),
    );

    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'a@b.co',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'nope',
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
    await tester.pumpAndSettle();

    expect(find.text('Wrong email or password'), findsOneWidget);
  });
}
