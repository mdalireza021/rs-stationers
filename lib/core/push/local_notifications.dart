import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'local_notifications.g.dart';

/// Notifications the app raises itself.
abstract interface class LocalNotifications {
  /// [onTap] receives the payload of a tapped notification, including the one
  /// that started the app.
  Future<void> initialize(void Function(String payload) onTap);

  /// Asks for permission first, if it has not been given.
  Future<void> show({
    required int id,
    required String title,
    required String body,
    required String payload,
  });

  /// Shows a push message the system did not show itself. The id comes from
  /// the message, so the same message shown twice is still one notification.
  Future<void> showRemote(RemoteMessage message);

  Future<void> cancelAll();
}

/// Marks the payload of a notification made from a push message.
const remotePayloadPrefix = 'push:';

/// The title and body to show, from the notification or else the data.
({String title, String body})? remoteText(RemoteMessage message) {
  final title = message.notification?.title ?? message.data['title'];
  final body = message.notification?.body ?? message.data['body'];
  final shownTitle = title?.toString() ?? '';
  final shownBody = body?.toString() ?? '';
  if (shownTitle.isEmpty && shownBody.isEmpty) return null;
  return (title: shownTitle, body: shownBody);
}

/// The same for every delivery of one message, in every run and isolate.
int remoteNotificationId(RemoteMessage message) {
  final text = remoteText(message);
  final key =
      message.messageId ??
      '${text?.title}|${text?.body}|${message.sentTime?.millisecondsSinceEpoch}';
  var hash = 0x811c9dc5; // FNV-1a
  for (final unit in key.codeUnits) {
    hash = ((hash ^ unit) * 0x01000193) & 0x7fffffff;
  }
  return hash;
}

/// Also named in the Android manifest, for messages the system shows.
const generalChannelId = 'general';

class DeviceNotifications implements LocalNotifications {
  DeviceNotifications();

  final _plugin = FlutterLocalNotificationsPlugin();
  Future<void>? _ready;

  @override
  Future<void> initialize(void Function(String payload) onTap) =>
      _ready ??= _initialize(onTap);

  Future<void> _initialize(void Function(String payload) onTap) async {
    void tapped(NotificationResponse? response) {
      final payload = response?.payload;
      if (payload == null) return;
      if (payload.startsWith(remotePayloadPrefix)) {
        // Not an invoice. Opening a screen from it is not built yet.
        debugPrint('[push] notification tapped: $payload');
        return;
      }
      onTap(payload);
    }

    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_notification'),
        // Permission is asked when there is something to show.
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
      onDidReceiveNotificationResponse: tapped,
    );
    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(_generalChannel);
    final launch = await _plugin.getNotificationAppLaunchDetails();
    if (launch?.didNotificationLaunchApp ?? false) {
      tapped(launch?.notificationResponse);
    }
  }

  @override
  Future<void> show({
    required int id,
    required String title,
    required String body,
    required String payload,
  }) async {
    await _ready;
    try {
      await _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.requestNotificationsPermission();
      await _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >()
          ?.requestPermissions(alert: true, sound: true);
    } catch (error) {
      // For example a request is already on screen. Showing may still work.
      debugPrint('Notification permission not asked: $error');
    }
    await _plugin.show(
      id: id,
      title: title,
      body: body,
      payload: payload,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'invoices',
          'Invoices',
          channelDescription: 'Downloaded invoices',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
    );
  }

  static const _generalChannel = AndroidNotificationChannel(
    generalChannelId,
    'Notifications',
    description: 'Offers and order updates',
    importance: Importance.high,
  );

  @override
  Future<void> showRemote(RemoteMessage message) async {
    final text = remoteText(message);
    if (text == null) return;
    await _ready;
    await _plugin.show(
      id: remoteNotificationId(message),
      title: text.title,
      body: text.body,
      payload: '$remotePayloadPrefix${jsonEncode(message.data)}',
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          generalChannelId,
          'Notifications',
          channelDescription: 'Offers and order updates',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
    );
  }

  @override
  Future<void> cancelAll() async {
    await _ready;
    await _plugin.cancelAll();
  }
}

/// Replaced in tests.
@Riverpod(keepAlive: true)
LocalNotifications localNotifications(Ref ref) => DeviceNotifications();
