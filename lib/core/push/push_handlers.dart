import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'local_notifications.dart';
import 'push_log.dart';
import 'push_messaging.dart';

part 'push_handlers.g.dart';

/// Logs every push message, and shows the ones the system does not show.
///
/// One message shows at most one notification:
/// - With a `notification` block the system shows it when the app is closed or
///   in the background. While the app is open it shows it on iOS, and on
///   Android this shows it.
/// - Without one (data only) nothing shows it, so this does, in every state.
/// - With no title and no body it is silent and only logged.
class PushHandlers {
  PushHandlers({
    required this.messaging,
    required this.notifications,
    required this.isIos,
  });

  final PushMessaging messaging;
  final LocalNotifications notifications;
  final bool isIos;

  final _seen = <int>[];
  final _subscriptions = <StreamSubscription<RemoteMessage>>[];

  /// Whether the app shows [message] itself while it is open.
  static bool showsInForeground(RemoteMessage message, {required bool isIos}) {
    if (remoteText(message) == null) return false;
    return message.notification == null || !isIos;
  }

  /// Whether the app shows [message] itself while it is closed or hidden.
  static bool showsInBackground(RemoteMessage message) =>
      message.notification == null && remoteText(message) != null;

  Future<void> start() async {
    try {
      await messaging.allowForegroundDisplay();
    } catch (error) {
      debugPrint('[push] foreground display not allowed: $error');
    }
    _subscriptions
      ..add(messaging.onMessage.listen(_foreground))
      ..add(
        messaging.onMessageOpened.listen(
          (message) => PushLog.message(PushSource.opened, message),
        ),
      );
    try {
      final initial = await messaging.initialMessage();
      if (initial != null) PushLog.message(PushSource.initial, initial);
    } catch (error) {
      debugPrint('[push] initial message not read: $error');
    }
  }

  Future<void> _foreground(RemoteMessage message) async {
    PushLog.message(PushSource.foreground, message);
    if (!showsInForeground(message, isIos: isIos)) return;
    final id = remoteNotificationId(message);
    if (_seen.contains(id)) return;
    _seen
      ..add(id)
      ..removeRange(0, _seen.length > 20 ? _seen.length - 20 : 0);
    try {
      await notifications.showRemote(message);
    } catch (error) {
      debugPrint('[push] notification not shown: $error');
    }
  }

  void dispose() {
    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }
  }
}

/// Runs in its own isolate while the app is in the background or closed.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  PushLog.message(PushSource.background, message);
  if (!PushHandlers.showsInBackground(message)) return;
  final notifications = DeviceNotifications();
  await notifications.initialize((_) {});
  await notifications.showRemote(message);
}

/// Null when Firebase did not start.
@Riverpod(keepAlive: true)
PushHandlers? pushHandlers(Ref ref) {
  final messaging = ref.watch(pushMessagingProvider);
  if (messaging == null) return null;
  final handlers = PushHandlers(
    messaging: messaging,
    notifications: ref.watch(localNotificationsProvider),
    isIos: defaultTargetPlatform == TargetPlatform.iOS,
  );
  ref.onDispose(handlers.dispose);
  unawaited(handlers.start());
  return handlers;
}
