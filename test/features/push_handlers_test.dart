import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/core/push/local_notifications.dart';
import 'package:rs_stationers/core/push/push_handlers.dart';
import 'package:rs_stationers/core/push/push_log.dart';

import '../support/fake_invoices.dart';
import 'device_registration_test.dart' show FakeMessaging;

RemoteMessage message({
  String? id = 'm1',
  String? title,
  String? body,
  Map<String, dynamic> data = const {},
  bool notification = true,
}) => RemoteMessage(
  messageId: id,
  data: data,
  notification: notification
      ? RemoteNotification(title: title, body: body)
      : null,
);

void main() {
  late List<String> logs;
  late DebugPrintCallback original;

  setUp(() {
    logs = [];
    original = debugPrint;
    debugPrint = (text, {wrapWidth}) => logs.add(text ?? '');
  });
  tearDown(() => debugPrint = original);

  group('who shows a message', () {
    final withBlock = message(title: 'Sale', body: 'Today');
    final dataOnly = message(
      notification: false,
      data: {'title': 'Sale', 'body': 'Today'},
    );
    final silent = message(notification: false, data: {'sync': '1'});

    test('a notification block is shown by this app on Android only', () {
      expect(PushHandlers.showsInForeground(withBlock, isIos: false), isTrue);
      expect(PushHandlers.showsInForeground(withBlock, isIos: true), isFalse);
    });

    test('data only is shown by this app on both', () {
      expect(PushHandlers.showsInForeground(dataOnly, isIos: false), isTrue);
      expect(PushHandlers.showsInForeground(dataOnly, isIos: true), isTrue);
    });

    test('silent data is never shown', () {
      expect(PushHandlers.showsInForeground(silent, isIos: false), isFalse);
      expect(PushHandlers.showsInBackground(silent), isFalse);
    });

    test('in the background only data only is shown by this app', () {
      expect(PushHandlers.showsInBackground(withBlock), isFalse);
      expect(PushHandlers.showsInBackground(dataOnly), isTrue);
    });

    test('one message has one notification id', () {
      expect(
        remoteNotificationId(withBlock),
        remoteNotificationId(message(title: 'Sale', body: 'Today')),
      );
      expect(
        remoteNotificationId(withBlock),
        isNot(remoteNotificationId(message(id: 'm2', title: 'Sale'))),
      );
    });
  });

  group('PushHandlers', () {
    late FakeMessaging messaging;
    late FakeNotifications notifications;

    PushHandlers handlers({required bool isIos}) => PushHandlers(
      messaging: messaging,
      notifications: notifications,
      isIos: isIos,
    );

    setUp(() {
      messaging = FakeMessaging();
      notifications = FakeNotifications();
    });

    Future<void> settle() => Future<void>.delayed(Duration.zero);

    test('logs and shows a foreground message once on Android', () async {
      final h = handlers(isIos: false);
      await h.start();
      final sale = message(
        title: 'Sale',
        body: 'Today',
        data: {'orderId': '7'},
      );
      messaging.messages
        ..add(sale)
        ..add(sale);
      await settle();

      expect(notifications.remote, hasLength(1));
      final log = logs.join('\n');
      expect(log, contains('message foreground'));
      expect(log, contains('title: Sale'));
      expect(log, contains('body: Today'));
      expect(log, contains('orderId'));
      h.dispose();
    });

    test('logs but does not show a notification block on iOS', () async {
      final h = handlers(isIos: true);
      await h.start();
      messaging.messages.add(message(title: 'Sale', body: 'Today'));
      await settle();

      expect(notifications.remote, isEmpty);
      expect(logs.join('\n'), contains('message foreground'));
      h.dispose();
    });

    test('shows data only on iOS, and not silent data', () async {
      final h = handlers(isIos: true);
      await h.start();
      messaging.messages
        ..add(
          message(
            id: 'd1',
            notification: false,
            data: {'title': 'Hi', 'body': 'There'},
          ),
        )
        ..add(message(id: 's1', notification: false, data: {'sync': '1'}));
      await settle();

      expect(notifications.remote.map((m) => m.messageId), ['d1']);
      h.dispose();
    });

    test('taps are logged and never shown', () async {
      messaging.initial = message(id: 'i1', title: 'Opened', body: 'Cold');
      final h = handlers(isIos: false);
      await h.start();
      messaging.opened.add(message(id: 'o1', title: 'Opened', body: 'Warm'));
      await settle();

      expect(notifications.remote, isEmpty);
      final log = logs.join('\n');
      expect(log, contains('message initial'));
      expect(log, contains('message opened'));
      h.dispose();
    });
  });

  group('PushLog', () {
    test('shortens the token when not verbose', () {
      const token = 'abcdefghijklmnopqrstuvwxyz';
      PushLog.token(token, reason: 'fetched', verbose: false);
      PushLog.token(token, reason: 'fetched', verbose: true);

      expect(logs[0], '[push] token fetched: abcdef...wxyz');
      expect(logs[1], '[push] token fetched: $token');
    });

    test('leaves the contents out when not verbose', () {
      PushLog.message(
        PushSource.background,
        message(title: 'Secret', body: 'Body'),
        verbose: false,
      );

      expect(logs.single, isNot(contains('Secret')));
      expect(logs.single, contains('message background'));
    });

    test('logs the result of the registration', () {
      PushLog.registration(ok: true, deviceType: '5');
      PushLog.registration(ok: false, deviceType: '5', error: 'offline');

      expect(logs[0], contains('registered'));
      expect(logs[1], contains('failed'));
      expect(logs[1], contains('offline'));
    });
  });
}
