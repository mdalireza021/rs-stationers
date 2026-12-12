import 'dart:async';

import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/app/app.dart';
import 'package:rs_stationers/core/push/push_messaging.dart';
import 'package:rs_stationers/core/session/session.dart';

import '../support/fake_api.dart';
import '../support/pump_app.dart';

class FakeMessaging implements PushMessaging {
  FakeMessaging([this.current = 'fcm-1']);

  String? current;
  var asked = 0;
  final refreshes = StreamController<String>.broadcast();
  final messages = StreamController<RemoteMessage>.broadcast();
  final opened = StreamController<RemoteMessage>.broadcast();
  RemoteMessage? initial;

  @override
  Future<void> requestPermission() async => asked++;

  @override
  Future<String?> token() async => current;

  @override
  Stream<String> get tokenRefreshes => refreshes.stream;

  @override
  Stream<RemoteMessage> get onMessage => messages.stream;

  @override
  Stream<RemoteMessage> get onMessageOpened => opened.stream;

  @override
  Future<RemoteMessage?> initialMessage() async => initial;

  @override
  Future<void> allowForegroundDisplay() async {}
}

void main() {
  FakeApi api([FakeReply? appStart]) => storeApi(
    (route, _) =>
        route == 'POST /appstart' ? appStart ?? FakeReply.ok(true) : null,
  );

  List<RequestOptions> registrations(FakeApi api) => [
    for (final request in api.requests)
      if (request.path == '/appstart') request,
  ];

  Future<void> start(
    WidgetTester tester,
    FakeApi api,
    FakeMessaging messaging, {
    MemoryTokenStore? store,
  }) => pumpApp(
    tester,
    api,
    store: store,
    overrides: [pushMessagingProvider.overrideWithValue(messaging)],
  );

  Session session(WidgetTester tester) => ProviderScope.containerOf(
    tester.element(find.byType(App)),
  ).read(sessionProvider.notifier);

  testWidgets('registers the phone on launch, without a Data wrapper', (
    tester,
  ) async {
    final server = api();
    final messaging = FakeMessaging();
    await start(tester, server, messaging);

    final request = registrations(server).single;
    expect(request.data, {'deviceType': 5, 'subscriptionId': 'fcm-1'});
    expect(request.headers['deviceId'], 'test-device');
    expect(request.headers.containsKey('Token'), isFalse);
    expect(messaging.asked, 1);
  });

  testWidgets('registers again after sign in and sign out', (tester) async {
    final server = api();
    final messaging = FakeMessaging();
    await start(tester, server, messaging);

    await session(tester).signIn('customer-token');
    await tester.pumpAndSettle();
    await session(tester).signOut();
    await tester.pumpAndSettle();

    expect(
      [for (final r in registrations(server)) r.headers['Token']],
      [null, 'customer-token', null],
    );
    expect(messaging.asked, 1);
  });

  testWidgets('registers a replaced push token', (tester) async {
    final server = api();
    final messaging = FakeMessaging();
    await start(tester, server, messaging);

    messaging.current = 'fcm-2';
    messaging.refreshes.add('fcm-2');
    await tester.pumpAndSettle();

    expect(
      [for (final r in registrations(server)) r.data['subscriptionId']],
      ['fcm-1', 'fcm-2'],
    );
  });

  testWidgets('an expired sign in registers again as a guest', (tester) async {
    final server = storeApi(
      (route, request) => route != 'POST /appstart'
          ? null
          : request.headers.containsKey('Token')
          ? FakeReply.error(401, ['Invalid or expired token'])
          : FakeReply.ok(true),
    );
    await start(
      tester,
      server,
      FakeMessaging(),
      store: MemoryTokenStore('old-token'),
    );
    // Signing out reloads the cart behind the sign in page; let it finish.
    await tester.pumpAndSettle();

    expect(
      [for (final r in registrations(server)) r.headers['Token']],
      ['old-token', null],
    );
  });

  testWidgets('a failed registration is not shown', (tester) async {
    final server = api(FakeReply.error(404, ['Not found']));
    await start(tester, server, FakeMessaging());

    expect(registrations(server), hasLength(1));
    expect(find.text('Not found'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('without a push token nothing is sent', (tester) async {
    final server = api();
    await start(tester, server, FakeMessaging(null));

    expect(registrations(server), isEmpty);
  });
}
