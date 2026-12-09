import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'push_messaging.g.dart';

/// What the app needs from the push service.
abstract interface class PushMessaging {
  Future<void> requestPermission();

  /// Null while the phone cannot receive notifications.
  Future<String?> token();

  Stream<String> get tokenRefreshes;

  /// Messages that arrive while the app is open.
  Stream<RemoteMessage> get onMessage;

  /// Taps on a notification that brought the app from the background.
  Stream<RemoteMessage> get onMessageOpened;

  /// The message whose notification started the app, if one did.
  Future<RemoteMessage?> initialMessage();

  /// Lets iOS show a notification that arrives while the app is open.
  Future<void> allowForegroundDisplay();
}

class FirebasePushMessaging implements PushMessaging {
  const FirebasePushMessaging();

  FirebaseMessaging get _messaging => FirebaseMessaging.instance;

  @override
  Future<void> requestPermission() => _messaging.requestPermission();

  @override
  Future<String?> token() async {
    // iOS has no FCM token until Apple has given an APNs token.
    if (defaultTargetPlatform == TargetPlatform.iOS &&
        await _messaging.getAPNSToken() == null) {
      return null;
    }
    // The store's server sends to FCM tokens. The replacement, register(),
    // gives an installation id instead, so moving needs the server first.
    // ignore: deprecated_member_use
    return _messaging.getToken();
  }

  @override
  // ignore: deprecated_member_use
  Stream<String> get tokenRefreshes => _messaging.onTokenRefresh;

  @override
  Stream<RemoteMessage> get onMessage => FirebaseMessaging.onMessage;

  @override
  Stream<RemoteMessage> get onMessageOpened =>
      FirebaseMessaging.onMessageOpenedApp;

  @override
  Future<RemoteMessage?> initialMessage() => _messaging.getInitialMessage();

  @override
  Future<void> allowForegroundDisplay() =>
      _messaging.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );
}

/// Null when Firebase did not start. Replaced in tests.
@Riverpod(keepAlive: true)
PushMessaging? pushMessaging(Ref ref) =>
    Firebase.apps.isEmpty ? null : const FirebasePushMessaging();
