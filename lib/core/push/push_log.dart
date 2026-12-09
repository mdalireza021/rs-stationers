import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

/// Where a push message was seen.
enum PushSource { foreground, background, opened, initial }

/// Logs for push notifications, all under one `[push]` prefix.
///
/// Debug builds log everything. A released app's log is readable by anyone with
/// the phone, so there the token is shortened and message contents are left out.
class PushLog {
  const PushLog._();

  /// [reason] says why it is logged, for example `fetched` or `refreshed`.
  static void token(String? token, {required String reason, bool? verbose}) {
    if (token == null) {
      debugPrint('[push] token $reason: none');
      return;
    }
    final full = verbose ?? kDebugMode;
    debugPrint('[push] token $reason: ${full ? token : mask(token)}');
  }

  /// The first 6 and last 4 characters, enough to tell two tokens apart.
  static String mask(String token) => token.length <= 12
      ? '***'
      : '${token.substring(0, 6)}...${token.substring(token.length - 4)}';

  static void registration({
    required bool ok,
    required String deviceType,
    Object? error,
  }) => debugPrint(
    ok
        ? '[push] registered with the server (deviceType: $deviceType)'
        : '[push] registration failed (deviceType: $deviceType): $error',
  );

  static void message(
    PushSource source,
    RemoteMessage message, {
    bool? verbose,
  }) {
    final notification = message.notification;
    if (!(verbose ?? kDebugMode)) {
      debugPrint(
        '[push] message ${source.name}: id ${message.messageId ?? 'none'}',
      );
      return;
    }
    debugPrint(
      [
        '[push] message ${source.name}',
        '  id: ${message.messageId}',
        '  from: ${message.from}',
        '  sentTime: ${message.sentTime?.toIso8601String()}',
        '  title: ${notification?.title}',
        '  body: ${notification?.body}',
        '  data: ${message.data}',
        '  collapseKey: ${message.collapseKey}',
        '  ttl: ${message.ttl}',
        '  channel: ${notification?.android?.channelId}',
        '  image: ${notification?.android?.imageUrl}',
      ].join('\n'),
    );
  }
}
