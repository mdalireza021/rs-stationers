import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/app/app.dart';
import 'package:rs_stationers/app/router/session_expired.dart';
import 'package:rs_stationers/core/error/failures.dart';
import 'package:rs_stationers/core/network/dio_provider.dart';
import 'package:rs_stationers/core/session/session.dart';
import 'package:rs_stationers/features/auth/presentation/pages/login_page.dart';
import 'package:rs_stationers/features/home/presentation/pages/home_page.dart';

import '../support/fake_api.dart';
import '../support/pump_app.dart';

ProviderContainer _container(WidgetTester tester) =>
    ProviderScope.containerOf(tester.element(find.byType(App)));

Future<void> _call(WidgetTester tester, String path) async {
  await tester.runAsync(() async {
    try {
      await _container(tester).read(apiClientProvider).get(path);
    } on Failure {
      // The caller sees the failure as before.
    }
  });
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('a rejected token signs out and opens the sign in page', (
    tester,
  ) async {
    final store = MemoryTokenStore('old');
    await pumpApp(
      tester,
      storeApi(
        (route, _) =>
            route == 'GET /expired' ? FakeReply.error(401, ['Expired']) : null,
      ),
      store: store,
    );
    expect(find.byType(HomePage), findsOneWidget);

    await _call(tester, '/expired');

    expect(store.token, isNull);
    expect(_container(tester).read(sessionProvider), isNull);
    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.text(sessionExpiredMessage), findsOneWidget);
  });

  testWidgets('signing in again returns to Home', (tester) async {
    await pumpApp(
      tester,
      storeApi(
        (route, _) => switch (route) {
          'GET /expired' => FakeReply.error(401, ['Expired']),
          'POST /customer/login' => FakeReply.ok({'Token': 'new'}),
          _ => null,
        },
      ),
      store: MemoryTokenStore('old'),
    );
    await _call(tester, '/expired');

    await tester.enterText(find.byType(TextFormField).at(0), 'a@b.co');
    await tester.enterText(find.byType(TextFormField).at(1), 'secret1');
    await tester.tap(find.text('Sign in').last);
    await tester.pumpAndSettle();

    expect(find.byType(LoginPage), findsNothing);
    expect(find.byType(HomePage), findsOneWidget);
    expect(_container(tester).read(sessionProvider), 'new');
  });

  testWidgets('several rejections open the sign in page once', (tester) async {
    final api = storeApi(
      (route, _) => route.endsWith(' /expired')
          ? FakeReply.error(401, ['Expired'])
          : null,
    );
    await pumpApp(tester, api, store: MemoryTokenStore('old'));

    final client = _container(tester).read(apiClientProvider);
    await tester.runAsync(
      () => Future.wait([
        for (var i = 0; i < 3; i++)
          client.get('/expired').then((_) {}, onError: (_) {}),
      ]),
    );
    await tester.pumpAndSettle();

    expect(_container(tester).read(sessionExpiryProvider), 1);
    expect(find.byType(LoginPage), findsOneWidget);
  });

  testWidgets('a guest is not sent to sign in by a 401', (tester) async {
    await pumpApp(
      tester,
      storeApi(
        (route, _) =>
            route == 'GET /expired' ? FakeReply.error(401, ['Sign in']) : null,
      ),
    );

    await _call(tester, '/expired');

    expect(find.byType(LoginPage), findsNothing);
    expect(find.text(sessionExpiredMessage), findsNothing);
  });

  testWidgets('a refused sign out does not count as an expiry', (tester) async {
    final store = MemoryTokenStore('old');
    await pumpApp(
      tester,
      storeApi(
        (route, _) => route == 'GET /customer/logout'
            ? FakeReply.error(401, ['Expired'])
            : null,
      ),
      store: store,
    );

    await _call(tester, '/customer/logout');

    expect(_container(tester).read(sessionExpiryProvider), 0);
    expect(find.byType(LoginPage), findsNothing);
  });
}
