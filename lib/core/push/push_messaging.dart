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
    return _messaging.getToken();
  }

  @override
  Stream<String> get tokenRefreshes => _messaging.onTokenRefresh;
}

/// Null when Firebase did not start. Replaced in tests.
@Riverpod(keepAlive: true)
PushMessaging? pushMessaging(Ref ref) =>
    Firebase.apps.isEmpty ? null : const FirebasePushMessaging();
