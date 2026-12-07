import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'core/session/device_id.dart';
import 'core/session/session.dart';
import 'core/session/token_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final session = await restoreSession(
    await SharedPreferences.getInstance(),
    const SecureTokenStore(),
  );

  runApp(
    ProviderScope(
      // Riverpod retries failed providers by default. It is turned off so errors
      // reach the UI at once, and rate limits are not hammered.
      retry: (_, _) => null,
      overrides: [
        deviceIdProvider.overrideWithValue(session.deviceId),
        initialTokenProvider.overrideWithValue(session.token),
      ],
      child: const App(),
    ),
  );
}
