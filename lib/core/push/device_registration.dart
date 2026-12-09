import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../network/dio_provider.dart';
import '../network/endpoints.dart';
import '../session/session.dart';
import 'push_log.dart';
import 'push_messaging.dart';

part 'device_registration.g.dart';

/// Asked once for each launch.
@Riverpod(keepAlive: true)
Future<void> notificationPermission(Ref ref) async {
  // iOS has no push capability yet, so asking there would promise nothing.
  if (defaultTargetPlatform != TargetPlatform.android) return;
  try {
    await ref.watch(pushMessagingProvider)?.requestPermission();
  } catch (error) {
    debugPrint('Notification permission not asked: $error');
  }
}

/// This phone's push token, or null when there is none to be had.
@Riverpod(keepAlive: true)
Future<String?> fcmToken(Ref ref) async {
  final messaging = ref.watch(pushMessagingProvider);
  if (messaging == null) {
    debugPrint('FCM token not fetched: Firebase did not start');
    return null;
  }
  try {
    final refreshes = messaging.tokenRefreshes.listen((token) {
      PushLog.token(token, reason: 'refreshed');
      ref.invalidateSelf();
    });
    ref.onDispose(refreshes.cancel);

    final token = await messaging.token();
    PushLog.token(token, reason: 'fetched');
    return token;
  } catch (error, stackTrace) {
    debugPrint('FCM token error: $error\n$stackTrace');
    return null;
  }
}

/// Whether the splash page has let the shopper in.
@Riverpod(keepAlive: true)
class Launched extends _$Launched {
  @override
  bool build() => false;

  void done() => state = true;
}

/// Tells the store where to send this phone's notifications.
///
/// Runs on launch, after sign in, sign out and a rejected token, and when the
/// push token changes. A failure is not shown: the next run tries again.
@Riverpod(keepAlive: true)
Future<void> deviceRegistration(Ref ref) async {
  ref.watch(sessionProvider);
  final dio = ref.watch(dioProvider);
  final pendingToken = ref.watch(fcmTokenProvider.future);
  if (ref.watch(pushMessagingProvider) != null) {
    // Not awaited: the token does not depend on the answer.
    ref.read(notificationPermissionProvider);
  }

  final token = await pendingToken;
  // No token, or a newer run has taken over.
  if (token == null || !ref.mounted) return;

  final deviceType = switch (defaultTargetPlatform) {
    TargetPlatform.android => 5,
    TargetPlatform.iOS => 10,
    _ => 20,
  };
  try {
    // Not through ApiClient: this body is not wrapped in `Data`.
    await dio.post<void>(
      Endpoints.appStart,
      data: {'deviceType': deviceType, 'subscriptionId': token},
    );
    PushLog.token(token, reason: 'sent as subscriptionId');
    PushLog.registration(ok: true, deviceType: '$deviceType');
  } catch (error) {
    PushLog.registration(ok: false, deviceType: '$deviceType', error: error);
  }
}
