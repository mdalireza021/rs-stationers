import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/core/push/push_messaging.dart';
import 'package:rs_stationers/features/splash/presentation/pages/splash_page.dart';

import '../support/fake_api.dart';
import '../support/pump_app.dart';
import 'device_registration_test.dart' show FakeMessaging;

class SlowMessaging extends FakeMessaging {
  final answer = Completer<String?>();
  var wasAsked = false;

  @override
  Future<String?> token() {
    wasAsked = true;
    return answer.future;
  }
}

class BrokenMessaging extends FakeMessaging {
  @override
  Future<String?> token() async => throw StateError('no Play services');
}

void main() {
  const settings = 'GET /home/applandingsettings';

  FakeApi api({FakeReply? Function()? onSettings, FakeReply? appStart}) =>
      storeApi(
        (route, _) => switch (route) {
          settings => onSettings?.call(),
          'POST /appstart' => appStart ?? FakeReply.ok(true),
          _ => null,
        },
      );

  int registrations(FakeApi api) =>
      api.routes.where((route) => route == 'POST /appstart').length;

  Future<void> start(
    WidgetTester tester,
    FakeApi api,
    FakeMessaging messaging,
  ) => pumpApp(
    tester,
    api,
    overrides: [pushMessagingProvider.overrideWithValue(messaging)],
  );

  final splash = find.byType(SplashPage);

  testWidgets('shows the logo while it asks for both at once', (tester) async {
    final reply = Completer<void>();
    final server = api(
      onSettings: () => FakeReply.ok(<String, dynamic>{}, wait: reply.future),
    );
    final messaging = SlowMessaging();
    await start(tester, server, messaging);

    expect(find.bySemanticsLabel('Rs Stationers'), findsOneWidget);
    expect(server.routes, contains(settings));
    expect(messaging.wasAsked, isTrue);
    expect(
      server.routes,
      isNot(contains('GET /storefront/collections/featured')),
    );

    reply.complete();
    messaging.answer.complete('fcm-1');
    await tester.pumpAndSettle();

    expect(splash, findsNothing);
    expect(find.text('Featured products'), findsOneWidget);
    expect(registrations(server), 1);
  });

  testWidgets('opens Home without waiting for the registration', (
    tester,
  ) async {
    final never = Completer<void>();
    final server = api(appStart: FakeReply.ok(true, wait: never.future));
    await start(tester, server, FakeMessaging());

    expect(splash, findsNothing);
    expect(registrations(server), 1);
  });

  testWidgets('a token error is logged and nothing is registered', (
    tester,
  ) async {
    final logs = <String>[];
    final original = debugPrint;
    debugPrint = (message, {wrapWidth}) => logs.add('$message');

    final server = api();
    await start(tester, server, BrokenMessaging());
    debugPrint = original;

    expect(splash, findsNothing);
    expect(registrations(server), 0);
    expect(logs.join('\n'), contains('FCM token error: Bad state'));
  });

  testWidgets('a token that never comes does not hold up the app', (
    tester,
  ) async {
    final server = api();
    await start(tester, server, SlowMessaging());
    expect(splash, findsOneWidget);

    await tester.pump(SplashPage.tokenWait);
    await tester.pumpAndSettle();

    expect(splash, findsNothing);
    expect(registrations(server), 0);
  });

  testWidgets('stays and offers a retry when the settings fail', (
    tester,
  ) async {
    var working = false;
    final server = api(
      onSettings: () =>
          working ? null : FakeReply.error(500, ['Server is busy']),
    );
    await start(tester, server, FakeMessaging());

    expect(splash, findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
    expect(registrations(server), 0);

    working = true;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();

    expect(splash, findsNothing);
    expect(registrations(server), 1);
  });

  testWidgets('a closed store is not opened or registered', (tester) async {
    final server = api(onSettings: () => FakeReply.ok({'StoreClosed': true}));
    await start(tester, server, FakeMessaging());

    expect(find.text('We are closed for now'), findsOneWidget);
    expect(registrations(server), 0);
  });
}
